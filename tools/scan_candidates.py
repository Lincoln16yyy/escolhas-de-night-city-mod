#!/usr/bin/env python3
"""Lista menus pendentes que mudam fato lido por outra questphase.

Checagens: fato exclusivo de um ramo, lido em algum *.questphase.json
(tools/.cache/fact-readers.tsv) e fala do menu exclusiva.
Saida: tools/.cache/candidatos-auto.json
"""
import collections
import csv
import re
import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import analyze_choice as A
from discarded import by_key as discarded_by_key, fingerprint, load as load_discarded, save as save_discarded

_orig_load = A.load
_grafos = {}


def _load_cache(path):
    if path not in _grafos:
        _grafos[path] = _orig_load(path)
    return _grafos[path]


A.load = _load_cache

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REDS = os.path.join(ROOT, "r6", "scripts", "EscolhasDeNightCity", "DialogueHints.reds")
# The large WKIT export and choice index are kept outside the repository.
# Set EDNC_DATA_ROOT when they are not the repository's parent directory.
WORK = os.path.abspath(os.environ.get("EDNC_DATA_ROOT", os.path.dirname(ROOT)))
CACHE = os.path.join(ROOT, "tools", ".cache")
SKIP = ("smile", "frown", "cheer", "sad", "emo", "annoy", "shout",
        "angry", "react", "default_on", "lookat")

# Descarte só em p3 e revisados: bebida, contato já visitado, romance e carinho.
# Em p1/p2 fica sem filtro: esses fatos podem abrir rota de final (q115).
FILA_BAIXA = ("3", "revisado_por_missao")
SEM_VALOR = {"drunk", "visited", "romance", "lover", "sex", "kiss",
             "relationship"}
TRIVIAL = re.compile(r"(?:^|_)(?:count|counter|visited|drunk|smile|frown|cheer|sad|emo|annoy|shout|angry|react|default_on|lookat|scene_end|scene_finished)(?:_|$)", re.I)
HIGH_IMPACT = re.compile(r"(?:^|_)(?:fail|failed|dead|killed|combat|hostile|bust|betray|escape|recruit|reward|item|route|ending)(?:_|$)", re.I)
TRIVIAL_EXACT = {"radio_on", "disable_combat_events", "disable_tutorials"}
GENERIC_READERS = {
    "cyberpunk2077_metajournal.questphase.json", "base_quest_save_position_fixing.questphase.json",
    "radio_content.questphase.json", "tutorials.questphase.json", "open_world_combat_events.questphase.json",
    "ep1_main_quests.questphase.json", "ep1_minor_quests.questphase.json",
    "ep1_quest_community.questphase.json", "ep1_persistent_content.questphase.json",
    "ep1_open_world.questphase.json", "ep1_vendors.questphase.json",
    "ep1_world_encounters.questphase.json",
}


def normalize(path):
    return str(path).replace("\\", "/").lstrip("./")


def quest_code(value):
    value = normalize(value)
    match = (re.search(r"(?:^|/)((?:mq|sq|q)\d+)(?=_|/|\.|$)", value, re.I)
             or re.search(r"(?:^|/)(sts_[a-z0-9]+_[a-z0-9]+_\d+)(?=_|/|\.|$)", value, re.I)
             or re.search(r"(?:^|/)(sa_ep1_\d+)(?=_|/|\.|$)", value, re.I))
    return match.group(1).lower() if match else None


def meaningful_readers(scene, fact, readers):
    source_quest = quest_code(scene)
    # Outro arquivo de fase (inclusive da mesma missão) já prova a rota:
    # é a fase seguinte que lê o fato, não a cena que o escreveu.
    return {phase for phase in readers[fact] if phase not in GENERIC_READERS
            and not re.search(r"(?:debug|bugfix|test)", phase, re.I)}


def score_candidate(scene, facts, readers, result):
    outside = {phase for fact in facts for phase in meaningful_readers(scene, fact, readers)}
    score = 3 if outside else 0
    if any(HIGH_IMPACT.search(fact) for fact in facts):
        score += 3
    if any(result.get(key) for key in ("items", "rewards")):
        score += 3
    if result.get("journal"):
        score += 2
    if any(TRIVIAL.search(fact) for fact in facts):
        score -= 2
    return score, sorted(outside)


def descarte_baixa(nome):
    """Fato sem efeito tangível, julgado pelo nome inteiro do fato."""
    partes = nome.lower().split("_")
    if "shop" in partes:
        # sq012_fact_river_*_sex_shop é rota da missão, não romance.
        return False
    return any(p in SEM_VALOR for p in partes)


def existing_cases():
    """Falas que já têm case no reds: uma dica nova não caberia."""
    out = set()
    for line in open(REDS, encoding="utf-8"):
        m = re.match(r'\s*case\s+("(?:\\.|[^"\\])*")\s*:', line)
        if m:
            try:
                out.add(json.loads(m.group(1)))
            except ValueError:
                pass
    return out


def fact_readers():
    out = collections.defaultdict(set)
    for line in open(os.path.join(CACHE, "fact-readers.tsv"), encoding="utf-8"):
        path, _s, fact = line.rstrip("\n").rpartition(":")
        if fact:
            out[fact].add(os.path.basename(path))
    return out


def main():
    idx = json.load(open(os.path.join(WORK, "cyberpunk_choice_groups.json")))
    groups = idx if isinstance(idx, list) else idx.get("groups")
    by_key, places = {}, collections.defaultdict(set)
    for g in groups:
        scene_key = normalize(g.get("scene_file", ""))
        by_key[(scene_key, int(g["node_id"]))] = g
        texts = {t for c in g["choice_group"] for t in c["text_en"]}
        for t in texts:
            places[t].add((scene_key, frozenset(texts)))

    def one_scene(caption, guard):
        """Guarda que fecha em uma cena: par (fala, guarda) em um único menu."""
        return len({scene for scene, texts in places.get(caption, ()) if guard in texts}) == 1
    readers = fact_readers()
    taken = existing_cases()
    # Index scene files once; recursive globbing per pending group re-walks the
    # full WKIT export hundreds of times.
    scenepath, found, seen = {}, [], set()
    scene_index = collections.defaultdict(list)
    for source in ("wkit-raw", "wkit-json"):
        # Fallback source: scenes missing from wkit-raw may exist in wkit-json
        # or flat in wkit-clampdown/verified. wkit-raw paths come first.
        for path in glob.iglob(os.path.join(WORK, source, "**", "*.scene.json"),
                               recursive=True):
            rel = normalize(os.path.relpath(path, os.path.join(WORK, source)))
            scene_index[rel].append(path)
    flat_dir = os.path.join(WORK, "wkit-clampdown", "verified")
    if os.path.isdir(flat_dir):
        for path in glob.iglob(os.path.join(flat_dir, "*.scene.json")):
            rel = normalize(os.path.basename(path))
            scene_index["scenes/" + rel].append(path)
            scene_index[rel].append(path)
    def find_scene_path(scene):
        exact = os.path.join(WORK, "wkit-raw", scene)
        if os.path.isfile(exact):
            return exact
        paths = scene_index.get(scene, [])
        return paths[0] if paths else ""
    for paths in scene_index.values():
        paths.sort(key=lambda path: ("/versions/" in path, path))
    ledger = load_discarded()
    discarded = discarded_by_key(ledger)
    stale = set()
    auto_path = os.path.join(ROOT, "automaticas.json")
    automatic = json.load(open(auto_path, encoding="utf-8")) if os.path.exists(auto_path) else []
    installed = {(a.get("tipo", "cena"), normalize(a["arquivo"]), str(a["grupo"]))
                 for a in automatic}
    rows = [{k: v for k, v in row.items() if k is not None} for row in
            csv.DictReader(open(os.path.join(ROOT, "pendentes.csv"), encoding="utf-8"))]
    pending_keys = {(r["tipo"], normalize(r["arquivo"]), str(r["grupo"])) for r in rows}
    revived = []
    for discard_key, record in discarded.items():
        if discard_key[0] != "cena":
            continue
        scene = normalize(record["arquivo"])
        exact = find_scene_path(scene)
        if not exact:
            continue
        nodes = _load_cache(exact)
        current_hash = fingerprint(nodes, int(record["grupo"]))
        if current_hash == record.get("hash_do_grafo"):
            continue
        stale.add(discard_key)
        queue_row = record.get("linha_fila")
        if queue_row and discard_key not in pending_keys:
            revived.append(queue_row)
            pending_keys.add(discard_key)
    if revived:
        rows.extend(revived)
        pending_path = os.path.join(ROOT, "pendentes.csv")
        with open(pending_path, "w", newline="", encoding="utf-8") as stream:
            writer = csv.DictWriter(stream, fieldnames=list(rows[0]), lineterminator="\n")
            writer.writeheader()
            writer.writerows(rows)
        state_path = os.path.join(ROOT, "estado.json")
        state = json.load(open(state_path, encoding="utf-8"))
        for row in revived:
            kind = row["tipo"]
            state["classes"]["REVISAR"] += 1
            state["classes"]["DESCARTADO"] -= 1
            state["por_tipo"][kind]["REVISAR"] += 1
            state["por_tipo"][kind]["DESCARTADO"] -= 1
            state["pendentes"] += 1
            priority = row["prioridade"]
            state["por_prioridade"][priority] = state["por_prioridade"].get(priority, 0) + 1
            if priority == "revisado_por_missao":
                state["revisado_por_missao"] += 1
        state["descartadas_da_fila"] = max(
            0, state.get("descartadas_da_fila", 0) - len(revived))
        json.dump(state, open(state_path, "w", encoding="utf-8"),
                  ensure_ascii=False, indent=2)
        with open(state_path, "a", encoding="utf-8") as stream:
            stream.write("\n")
        from discard_pending import update_review
        update_review(rows, [])
        docs = ["RELATORIO.md", "COBERTURA.md", "FILA-DE-COBERTURA.md", "INVENTARIO.md",
                "ISSUE-ACOMPANHAMENTO.md", "README.md"]
        import subprocess
        subprocess.run([sys.executable, "tools/render_status.py", "estado.json", *docs],
                       cwd=ROOT, check=True)
        subprocess.run([sys.executable, "tools/render_status.py", "estado.json", *docs,
                        "--check"], cwd=ROOT, check=True)
        print("grupos reabertos por mudança no grafo:", len(revived))
    only = sys.argv[1] if len(sys.argv) > 1 else ""
    if only:
        keep = set(only.split(","))
        rows = [r for r in rows if r["prioridade"] in keep]
    for row in rows:
        scene = normalize(row["arquivo"])
        base = os.path.basename(scene).replace(".scene.json", "")
        if "vendors" in scene:
            continue
        if not row["grupo"].isdigit():
            continue
        key = (scene, int(row["grupo"]))
        g = by_key.get(key)
        if not g or len(g["choice_group"]) < 2:
            continue
        if ("cena", scene, str(row["grupo"])) in installed:
            continue
        if scene not in scenepath:
            scenepath[scene] = find_scene_path(scene)
        if not scenepath[scene]:
            continue
        try:
            res = A.analyze(scenepath[scene], key[1])
        except Exception:
            continue
        if not res or len(res) < 2:
            continue
        nodes = _load_cache(scenepath[scene])
        graph_hash = fingerprint(nodes, key[1])
        discard_key = ("cena", scene, str(key[1]))
        record = discarded.get(discard_key)
        if record and record.get("hash_do_grafo") == graph_hash:
            continue
        if record:
            stale.add(discard_key)
        factsets = [set(r["facts"]) for r in res]
        opts = g["choice_group"]
        for i, facts in enumerate(factsets):
            if i >= len(opts) or not opts[i]["text_en"]:
                continue
            cap = opts[i]["text_en"][0]
            if cap in taken:
                # Já existe case no reds; a fala é uma só e não aceita outra dica.
                continue
            if (base, cap) in seen:
                # A mesma cena repete o menu em outro nó; a dica sairia duas vezes.
                break
            baixa = row["prioridade"] in FILA_BAIXA
            competing = set.union(*(factsets[j] for j in range(len(factsets)) if j != i))
            only = [n for (n, _v) in sorted(facts - competing)
                    if not any(s in n.lower() for s in SKIP)
                    and not (baixa and descarte_baixa(n))
                    and not TRIVIAL.search(n)
                    and n not in TRIVIAL_EXACT
                    and meaningful_readers(scene, n, readers)]
            if not only:
                continue
            only.sort(key=lambda fact: (-len(meaningful_readers(scene, fact, readers)), fact))
            guards = [o for j, o in enumerate(opts) if j != i and o["text_en"]]
            guards = [o for o in guards if one_scene(cap, o["text_en"][0])]
            if not guards:
                continue
            score, other_readers = score_candidate(scene, only, readers, res[i])
            tier = "revisao_prioritaria" if score >= 7 else (
                "revisao_manual" if score >= 5 else "adiar")
            found.append({
                "arquivo": scene, "grupo": key[1], "prioridade": row["prioridade"],
                "familia": row["familia_id"],
                "opcao_en": cap,
                "opcao_pt": opts[i]["text_ptbr"][0] if opts[i]["text_ptbr"] else "",
                "guarda_en": guards[0]["text_en"][0],
                "guarda_pt": guards[0]["text_ptbr"][0] if guards[0]["text_ptbr"] else "",
                "string_opcao": opts[i]["string_id"],
                "string_guarda": guards[0]["string_id"],
                "fatos": only[:6], "numero_leitores": len(meaningful_readers(scene, only[0], readers)),
                "leitor": sorted(meaningful_readers(scene, only[0], readers))[0],
                "pontuacao": score, "leitores_externos": other_readers,
                "faixa": tier,
                "hash_do_grafo": graph_hash,
                "resumo_consequencias": {
                    "fatos_exclusivos_lidos_fora_da_missao": only[:6],
                    "itens": res[i]["items"], "recompensas": res[i]["rewards"],
                    "objetivos_diario": res[i]["journal"],
                    "sinais_nomeados": sorted({
                        label for label, pattern in (
                            ("falha/encerramento", r"(?:^|_)(?:fail|failed|bust|end)(?:_|$)"),
                            ("morte", r"(?:^|_)(?:dead|killed|kill)(?:_|$)"),
                            ("combate", r"(?:^|_)(?:combat|hostile|fight)(?:_|$)"),
                        ) if any(re.search(pattern, fact, re.I) for fact in only)
                    }),
                },
            })
            seen.add((base, cap))
            break
    found.sort(key=lambda item: (-item["pontuacao"], -item["numero_leitores"],
                                 item["arquivo"], item["grupo"]))
    if stale:
        ledger["groups"] = [r for r in ledger["groups"]
                            if (r.get("tipo", "cena"), normalize(r["arquivo"]),
                                str(r["grupo"])) not in stale]
        save_discarded(ledger)
        print("descartes invalidados por mudança no grafo:", len(stale))
    json.dump(found, open(os.path.join(CACHE, "candidatos-auto.json"), "w"),
              ensure_ascii=False, indent=1)
    print("candidatos:", len(found))
    print("por prioridade:", dict(collections.Counter(x["prioridade"] for x in found)))
    print("por faixa:", dict(collections.Counter(x["faixa"] for x in found)))
    for x in found:
        print("%2d %-40s %-5s p%-18s %-45s -> %s" % (x["numero_leitores"],
              os.path.basename(x["arquivo"])[:40], x["grupo"], x["prioridade"],
              x["opcao_en"][:45], x["leitor"]))


if __name__ == "__main__":
    main()

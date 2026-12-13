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
        base = os.path.basename(g.get("scene_file", "")).replace(".scene.json", "")
        by_key[(base, g["node_id"])] = g
        texts = {t for c in g["choice_group"] for t in c["text_en"]}
        for t in texts:
            places[t].add((base, frozenset(texts)))

    def one_scene(caption, guard):
        """Guarda que fecha em uma cena: par (fala, guarda) em um único menu."""
        return len({base for base, texts in places.get(caption, ()) if guard in texts}) == 1
    readers = fact_readers()
    taken = existing_cases()
    # Index scene files once; recursive globbing per pending group re-walks the
    # full WKIT export hundreds of times.
    scenepath, found, seen = {}, [], set()
    scene_index = collections.defaultdict(list)
    for path in glob.iglob(os.path.join(WORK, "wkit-raw", "**", "*.scene.json"),
                           recursive=True):
        base = os.path.basename(path).replace(".scene.json", "")
        scene_index[base].append(path)
    for paths in scene_index.values():
        paths.sort(key=lambda path: ("/versions/" in path, path))
    rows = list(csv.DictReader(open(os.path.join(ROOT, "pendentes.csv"), encoding="utf-8")))
    only = sys.argv[1] if len(sys.argv) > 1 else ""
    if only:
        keep = set(only.split(","))
        rows = [r for r in rows if r["prioridade"] in keep]
    for row in rows:
        scene = row["arquivo"]
        base = os.path.basename(scene).replace(".scene.json", "")
        if "vendors" in scene:
            continue
        if not row["grupo"].isdigit():
            continue
        key = (base, int(row["grupo"]))
        g = by_key.get(key)
        if not g or len(g["choice_group"]) < 2:
            continue
        if base not in scenepath:
            scenepath[base] = scene_index[base][0] if scene_index[base] else ""
        if not scenepath[base]:
            continue
        try:
            res = A.analyze(scenepath[base], key[1])
        except Exception:
            continue
        if not res or len(res) < 2:
            continue
        factsets = [set(r["facts"]) for r in res]
        common = set.intersection(*factsets)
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
            only = [n for (n, _v) in sorted(facts - common)
                    if not any(s in n.lower() for s in SKIP)
                    and not (baixa and descarte_baixa(n))
                    and n in readers]
            if not only:
                continue
            only.sort(key=lambda fact: (-len(readers[fact]), fact))
            guards = [o for j, o in enumerate(opts) if j != i and o["text_en"]]
            guards = [o for o in guards if one_scene(cap, o["text_en"][0])]
            if not guards:
                continue
            found.append({
                "arquivo": scene, "grupo": key[1], "prioridade": row["prioridade"],
                "familia": row["familia_id"],
                "opcao_en": cap,
                "opcao_pt": opts[i]["text_ptbr"][0] if opts[i]["text_ptbr"] else "",
                "guarda_en": guards[0]["text_en"][0],
                "guarda_pt": guards[0]["text_ptbr"][0] if guards[0]["text_ptbr"] else "",
                "string_opcao": opts[i]["string_id"],
                "string_guarda": guards[0]["string_id"],
                "fatos": only[:6], "numero_leitores": len(readers[only[0]]),
                "leitor": sorted(readers[only[0]])[0],
            })
            seen.add((base, cap))
            break
    json.dump(found, open(os.path.join(CACHE, "candidatos-auto.json"), "w"),
              ensure_ascii=False, indent=1)
    print("candidatos:", len(found))
    print("por prioridade:", dict(collections.Counter(x["prioridade"] for x in found)))
    for x in found:
        print("%2d %-40s %-5s p%-18s %-45s -> %s" % (x["numero_leitores"],
              os.path.basename(x["arquivo"])[:40], x["grupo"], x["prioridade"],
              x["opcao_en"][:45], x["leitor"]))


if __name__ == "__main__":
    main()

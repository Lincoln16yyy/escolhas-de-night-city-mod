#!/usr/bin/env python3
"""Classify exported quest choices by their static reachable actions."""
import argparse
import csv
import json
import re
from collections import Counter, defaultdict
from itertools import groupby
from pathlib import Path

from audit_phone_phases import reply_paths
from index_choices import objects
from trace_choices import destinations
from discarded import by_key as discarded_by_key, fingerprint, load as load_discarded, save as save_discarded

try:
    from orjson import loads as load_json
except ImportError:
    from json import loads as load_json

KINDS = {
    "questRewardManagerNodeDefinition": "recompensa",
    "questItemManagerNodeDefinition": "item",
    "questFactsDBManagerNodeDefinition": "fato",
    "questJournalNodeDefinition": "diario",
}
BOUNDS = {
    "questPhaseNodeDefinition", "questSceneManagerNodeDefinition",
    "questOutputNodeDefinition", "questCharacterManagerNodeDefinition",
    "questCombatNodeDefinition", "questSystemNodeDefinition",
}
INTERNAL = re.compile(r"/(?:versions|test|tests|debug|cut_content)/|chicken_?test|_quest_setup\.scene|/e3_20")
CLASSES = ("LIVRE", "COSMÉTICO", "DESCARTADO", "REVISAR")
PHONE_CLASSES = {
    "gameJournalPhoneMessage", "gameJournalPhoneChoiceGroup",
    "gameJournalPhoneChoiceEntry", "gameJournalPhoneConversation",
}


def root(data):
    return load_json(data)["Data"]["RootChunk"]


FACT_FIELD = rb'"(?:factName[12]?|fact|factToCheck)"\s*:\s*("(?:[^"\\]|\\.)*")'
FACT_REFERENCE = re.compile(FACT_FIELD)
FACT_WRITE = re.compile(rb'"\$type"\s*:\s*"questSetVar_NodeType"\s*,\s*' + FACT_FIELD)


def raw_references(data, reads):
    all_names = Counter(FACT_REFERENCE.findall(data))
    writes = Counter(FACT_WRITE.findall(data))
    reads.update(load_json(name) for name in all_names - writes)


def lines(path):
    with path.open(encoding="utf-8") as stream:
        yield from map(json.loads, stream)


def unwrap(value):
    return (value or {}).get("Data") or {}


def canonical(value):
    if isinstance(value, dict):
        if "$value" in value:
            return value["$value"]
        return {key: canonical(child) for key, child in value.items()
                if key != "HandleId"}
    if isinstance(value, list):
        return [canonical(child) for child in value]
    return value


def consequence_signals(row, reads):
    """Per-option consequences, ignoring phone message routing."""
    signals = []
    for option in row["opcoes"]:
        found = set()
        for effect in option.get("acoes", []):
            kind = effect["tipo"]
            data = unwrap(effect["dados"])
            if kind in ("recompensa", "item"):
                found.add((kind, json.dumps(canonical(data), sort_keys=True,
                                            ensure_ascii=False)))
            elif kind == "fato":
                name = data.get("factName")
                if isinstance(name, str) and name and name != "None":
                    found.add(("fato", name, name in reads))
            elif kind == "diario":
                path = unwrap(data.get("path"))
                if path.get("className") not in PHONE_CLASSES:
                    found.add(("diario", path.get("className", ""),
                               path.get("realPath", ""), data.get("state", "")))
        signals.append(found)
    return signals


def risk_priority(row, reads, phase_reads):
    """Classify pending groups by the consequence that still needs review."""
    signals = consequence_signals(row, reads)
    union = set.union(*signals)
    delta = union - set.intersection(*signals)
    rewards = sorted({kind for kind, *_ in delta if kind in ("recompensa", "item")})
    facts = sorted({item[1] for item in delta
                    if item[0] == "fato" and item[1] in phase_reads})
    journals = sorted({kind for kind, *_ in delta if kind == "diario"})
    if rewards or facts:
        parts = []
        if rewards:
            parts.append("/".join(rewards))
        if facts:
            shown = ", ".join(facts[:3])
            if len(facts) > 3:
                shown += f" (+{len(facts) - 3})"
            parts.append("fato lido: " + shown)
        return 1, "; ".join(parts)
    if journals:
        return 2, "diário: " + ", ".join(journals)
    return 3, "continuação ou evidência incompleta"


def action(node):
    kind = KINDS.get(node.get("$type"))
    if kind is None:
        return None
    payload = node.get("type")
    if not payload:
        payload = {key: value for key, value in node.items()
                   if key not in ("id", "sockets")}
    return kind, json.dumps(canonical(payload), sort_keys=True, ensure_ascii=False)


def references(tree, reads):
    for entry in objects(tree):
        # Writes alone are not evidence of a reader. Unknown references
        # are treated as reads, including conditions attached to options.
        if entry.get("$type") == "questSetVar_NodeType":
            continue
        for field in ("factName", "factName1", "factName2", "fact", "factToCheck"):
            name = canonical(entry.get(field))
            if isinstance(name, str) and name and name != "None":
                reads.add(name)


def walk(start, edges, effects, stop, boundaries):
    pending = list(start)
    seen, reached, unresolved = set(), set(), set()
    while pending:
        node = pending.pop()
        if node in seen:
            continue
        seen.add(node)
        if node in stop:
            unresolved.add(f"menu:{node}")
            continue
        if node in effects:
            reached.add(effects[node])
        if node in boundaries:
            unresolved.add(boundaries[node])
        pending.extend(edges.get(node, ()))
    return reached, unresolved


def scan_phases(exports, reads):
    phone = defaultdict(lambda: (set(), set()))
    for path in sorted({p for suffix in ("*.questphase.json", "*.quest.json")
                        for p in exports.rglob(suffix)}):
        data = path.read_bytes()
        raw_references(data, reads)
        if b"contacts/" not in data:
            continue
        tree = root(data)
        references(tree, reads)
        entries = list(objects(tree))
        handles = {entry["HandleId"]: entry["Data"] for entry in entries
                   if "HandleId" in entry and isinstance(entry.get("Data"), dict)}
        nodes = {key: node for key, node in handles.items()
                 if node.get("$type", "").endswith("NodeDefinition") and "sockets" in node}
        triggers = {key: paths for key, node in nodes.items() if (paths := reply_paths(node))}
        if not triggers:
            continue
        sockets = {sock.get("HandleId", sock.get("HandleRefId")): key
                   for key, node in nodes.items() for sock in node["sockets"]}
        edges = defaultdict(set)
        for data in handles.values():
            if data.get("$type") != "graphGraphConnectionDefinition":
                continue
            source, target = (data.get(end, {}).get("HandleId", data.get(end, {}).get("HandleRefId"))
                              for end in ("source", "destination"))
            if source not in sockets:
                continue
            if sockets[source] in triggers and handles.get(source, {}).get("name", {}).get("$value") not in (
                "Out", "True", "Succeeded",
            ):
                continue
            edges[sockets[source]].add(sockets.get(target, "unresolved_socket"))
        effects = {key: result for key, node in nodes.items() if (result := action(node))}
        boundaries = {key: f"{path.relative_to(exports)}:{node.get('id', key)}"
                      for key, node in nodes.items() if node["$type"] in BOUNDS}
        boundaries["unresolved_socket"] = "socket sem destino"
        for key, paths in triggers.items():
            results, limits = walk([key], edges, effects, triggers.keys() - {key}, boundaries)
            if not edges.get(key):
                limits.add("gatilho sem saída resolvida")
            if len(paths) > 1:
                limits.add("condição composta de respostas")
            for reply in paths:
                phone[reply][0].update(results)
                phone[reply][1].update(limits)
    return phone


def scene_records(trace, exports, reads):
    indexed = {scene: list(groups) for scene, groups in groupby(
        lines(trace), key=lambda row: row["scene_file"]
    )}
    for path in sorted(exports.rglob("*.scene.json")):
        scene = str(path.relative_to(exports))
        groups = indexed.pop(scene, ())
        data = path.read_bytes()
        raw_references(data, reads)
        if not groups:
            continue
        if INTERNAL.search(scene):
            for group in groups:
                yield record("cena", scene, group["node_id"], group["choice_group"], [])
            continue
        tree = root(data)
        references(tree, reads)
        graph = unwrap(tree.get("sceneGraph")).get("graph", [])
        nodes = {n["nodeId"]["id"]: n for entry in graph if "nodeId" in (n := unwrap(entry))}
        edges = {key: [end for sock in node.get("outputSockets", []) for end in destinations(sock)]
                 for key, node in nodes.items()}
        effects = {key: result for key, node in nodes.items()
                   if (result := action(unwrap(node.get("questNode"))))}
        stops = {key for key, node in nodes.items() if node.get("$type") == "scnChoiceNode"}
        boundaries = {key: f"cena:{key}" for key, node in nodes.items()
                      if node.get("$type") in {"scnEndNode", "scnInterruptManagerNode"} or
                      unwrap(node.get("questNode")).get("$type") in BOUNDS}
        boundaries.update({key: "nó ausente" for ends in edges.values() for key in ends if key not in nodes})
        for group in groups:
            key = group["node_id"]
            node = nodes.get(key, {})
            captions = group["choice_group"]
            options = node.get("options", [])
            sockets = node.get("outputSockets", [])
            matched = len(sockets) >= len(captions) and [
                opt["screenplayOptionId"]["id"] for opt in options
            ] == [opt["screenplay_option_id"] for opt in captions]
            outcomes = [walk(destinations(sock), edges, effects, stops, boundaries)
                        for sock in sockets[:len(captions)]] if matched else []
            row = record("cena", scene, key, captions, outcomes,
                         unreachable=matched and not any(destinations(s) for s in sockets[:len(captions)]))
            row["_hash_do_grafo"] = fingerprint(nodes, key)
            yield row
    for scene, groups in indexed.items():
        for group in groups:
            yield record("cena", scene, group["node_id"], group["choice_group"], [])


def phone_records(index, effects):
    for group in lines(index):
        path = "contacts/{contact}/{conversation}/{group}".format(**group)
        options = [dict(id=r["id"], text_en=r["captions"]["en"],
                        text_ptbr=r["captions"]["ptbr"], conditional=r.get("conditional", False))
                   for r in group["replies"]]
        outcomes = [effects.get(path + "/" + option["id"], (set(), {"gatilho não encontrado"}))
                    for option in options]
        yield record("sms", group["journal"], path, options, outcomes)


def record(kind, source, group, options, outcomes, unreachable=False):
    return dict(tipo=kind, arquivo=source, grupo=group, opcoes=options,
                outcomes=outcomes, sem_alcance=unreachable)


def classify_sms(row, reads, references=None, marked=frozenset()):
    """SMS: phone routing is not a consequence; no quest signal means LIVRE.

    A group that already carries an installed hint is never declared LIVRE:
    the hint may rest on a message flow that the static phase walk cannot see.
    """
    options = row["opcoes"]
    captions = [t for o in options for locale in ("text_en", "text_ptbr") for t in o[locale]]
    signals = consequence_signals(row, reads)
    if all(signal == signals[0] for signal in signals):
        if marked.intersection(captions):
            return "REVISAR", "regra existente: dica instalada em PhoneHints.reds"
        return "LIVRE", "sem sinal de consequência nas fases"
    if not captions:
        return "REVISAR", "texto indisponível com sinais diferentes"
    union = set.union(*signals)
    delta = union - set.intersection(*signals)
    if delta and all(item[0] == "fato" and not item[2] for item in delta):
        return "COSMÉTICO", "diferença restrita a fatos sem leitor no corpus"
    found = references(row) if references else []
    if found:
        return "REVISAR", "consequência diferente; referência em " + ", ".join(found)
    return "REVISAR", "consequência diferente sem referência externa"


def classify(row, reads, references=None, marked=frozenset()):
    options = row["opcoes"]
    captions = [t for o in options for locale in ("text_en", "text_ptbr") for t in o[locale]]
    if INTERNAL.search(row["arquivo"]) or (
        captions and all(t.startswith(("[db_db]", "[en_us][db_db]", "[pl_pl]")) for t in captions)
    ):
        return "DESCARTADO", "recurso interno ou variante arquivada"
    if len(options) < 2 or row["sem_alcance"]:
        return "DESCARTADO", "opção única ou todas as saídas vazias"
    if row["tipo"] == "sms":
        return classify_sms(row, reads, references, marked)
    if not captions or not row["outcomes"]:
        return "REVISAR", "texto ou grafo indisponível"
    results, boundaries = zip(*row["outcomes"])
    if any(bound != boundaries[0] for bound in boundaries) or any(
        "ausente" in limit or "não encontrado" in limit or "sem saída" in limit
        or "composta" in limit or "sem destino" in limit for bound in boundaries for limit in bound
    ):
        return "REVISAR", "continuações diferentes ou alcance incompleto"
    if all(result == results[0] for result in results):
        return "LIVRE", "mesmas ações e continuações alcançáveis no recorte estático"
    delta = set.union(*results) - set.intersection(*results)
    if all(kind == "fato" and (name := unwrap(json.loads(payload)).get("factName"))
           and name not in reads for kind, payload in delta):
        return "COSMÉTICO", "diferença restrita a fatos sem leitor no corpus"
    return "REVISAR", "ações diferentes entre opções"


def contact_references(paths):
    pattern = re.compile(rb"contacts/[A-Za-z0-9_./-]+")
    found = set()
    for path in paths:
        found.update(match.decode() for match in pattern.findall(path.read_bytes()))
    return found


def phase_references(exports):
    return contact_references(
        path for suffix in ("*.questphase.json", "*.quest.json")
        for path in exports.rglob(suffix))


def reference_finder(phase_refs, journal_refs):
    def find(row):
        group = row["grupo"]
        ids = [o.get("id") for o in row["opcoes"] if o.get("id")]
        needles = [group] + ids
        found = []
        if any(needle in phase_refs for needle in needles):
            found.append("fase")
        if any(needle in ref for ref in journal_refs for needle in ids
               if ref != group and not ref.startswith(group + "/")):
            found.append("diário")
        roots = [
            Path.home() / "Games/Cyberpunk2077/r6/tweaks",
            Path.home() / "Games/Cyberpunk2077/r6/scripts",
            Path("r6/tweaks"), Path("r6/scripts"),
        ]
        for root in roots:
            if not root.exists():
                continue
            for path in root.rglob("*"):
                if not path.is_file():
                    continue
                try:
                    text = path.read_text(encoding="utf-8", errors="ignore")
                except OSError:
                    continue
                if any(needle in text for needle in needles):
                    found.append("tweak/script")
                    return found
        return found
    return find


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("trace", "scenes", "phases", "phone", "journals", "output"):
        parser.add_argument(name, type=Path)
    parser.add_argument("--hints", type=Path,
                        default=Path("r6/scripts/EscolhasDeNightCity/PhoneHints.reds"),
                        help="PhoneHints.reds with hints already installed")
    parser.add_argument("--discarded-ledger", type=Path,
                        default=Path(__file__).resolve().parent.parent / "descartados.json")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    marked = frozenset()
    if args.hints and args.hints.exists():
        from audit_hints import hints
        marked = frozenset(caption for _, captions, _, hint, _ in hints(args.hints)
                           if hint for caption in captions)
    reads = set()
    phone = scan_phases(args.phases, reads)
    phase_reads = set(reads)
    journals = sorted(args.journals.rglob("*.journal.json"))
    journal_types = Counter()
    for journal in journals:
        tree = root(journal.read_bytes())
        references(tree, reads)
        journal_types.update(o["$type"] for o in objects(tree) if
                             o.get("$type", "").startswith("gameJournal") and "ChoiceGroup" in o["$type"])
    rows = list(scene_records(args.trace, args.scenes, reads))
    rows.extend(phone_records(args.phone, phone))
    ledger = load_discarded(args.discarded_ledger)
    discarded = discarded_by_key(ledger)
    stale = set()
    persistent_discarded = 0
    find_references = reference_finder(phase_references(args.phases),
                                       contact_references(journals))
    counts = defaultdict(Counter)
    pending_rows = []
    with (args.output / "classificacao.jsonl").open("w", encoding="utf-8") as detail:
        for row in rows:
            options = row["opcoes"]
            for option, (effects, limits) in zip(options, row["outcomes"]):
                option["acoes"] = [{"tipo": kind, "dados": json.loads(payload)}
                                   for kind, payload in sorted(effects)]
                option["limites"] = sorted(limits)
            hash_value = row.get("_hash_do_grafo")
            key = (row["tipo"], row["arquivo"], str(row["grupo"]))
            old = discarded.get(key)
            if old and hash_value and old.get("hash_do_grafo") == hash_value:
                label, reason = "DESCARTADO", "descarte persistente: " + old["motivo"]
                persistent_discarded += 1
            else:
                if old:
                    stale.add(key)
                label, reason = classify(row, reads, find_references, marked)
            if label == "REVISAR" and reason.startswith("regra existente"):
                priority, risk = 0, "dica instalada em SMS; conferir se a resposta muda objetivo ou recompensa"
            else:
                priority, risk = (risk_priority(row, reads, phase_reads)
                                  if label == "REVISAR" else (0, ""))
            counts[row["tipo"]][label] += 1
            row.pop("outcomes")
            row.pop("_hash_do_grafo", None)
            detail.write(json.dumps(dict(row, classe=label, motivo=reason,
                                         prioridade=priority, motivo_prioridade=risk),
                                    ensure_ascii=False) + "\n")
            if label == "REVISAR":
                pending_rows.append([row["tipo"], row["arquivo"], row["grupo"], priority,
                                     risk or reason,
                                     json.dumps([o.get("id", o.get("string_id")) for o in options])])
    pending_rows.sort(key=lambda entry: (entry[3], entry[0], entry[1], str(entry[2])))
    with (args.output / "pendentes.csv").open("w", newline="", encoding="utf-8") as pending:
        writer = csv.writer(pending, lineterminator="\n")
        writer.writerow(["tipo", "arquivo", "grupo", "prioridade", "motivo", "ids_das_opcoes"])
        writer.writerows(pending_rows)
    totals = Counter()
    for tally in counts.values():
        totals.update(tally)
    state = {
        "classes": {label: totals[label] for label in CLASSES},
        "por_tipo": {kind: {label: tally[label] for label in CLASSES}
                     for kind, tally in sorted(counts.items())},
        "grupos_no_diario_por_tipo": dict(sorted(journal_types.items())),
        "fatos_com_referencia": len(reads),
        "descartadas_da_fila": persistent_discarded,
    }
    if stale:
        ledger["groups"] = [item for item in ledger["groups"]
                            if (item.get("tipo", "cena"), item["arquivo"],
                                str(item["grupo"])) not in stale]
        save_discarded(ledger, args.discarded_ledger)
    (args.output / "estado.json").write_text(json.dumps(state, ensure_ascii=False, indent=2) + "\n")
    print(json.dumps(state, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()

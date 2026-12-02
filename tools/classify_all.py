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
            yield record("cena", scene, key, captions, outcomes,
                         unreachable=matched and not any(destinations(s) for s in sockets[:len(captions)]))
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


def classify(row, reads):
    options = row["opcoes"]
    captions = [t for o in options for locale in ("text_en", "text_ptbr") for t in o[locale]]
    if INTERNAL.search(row["arquivo"]) or (
        captions and all(t.startswith(("[db_db]", "[en_us][db_db]", "[pl_pl]")) for t in captions)
    ):
        return "DESCARTADO", "recurso interno ou variante arquivada"
    if len(options) < 2 or row["sem_alcance"]:
        return "DESCARTADO", "opção única ou todas as saídas vazias"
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


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("trace", "scenes", "phases", "phone", "journals", "output"):
        parser.add_argument(name, type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    reads = set()
    phone = scan_phases(args.phases, reads)
    journals = sorted(args.journals.rglob("*.journal.json"))
    journal_types = Counter()
    for journal in journals:
        tree = root(journal.read_bytes())
        references(tree, reads)
        journal_types.update(o["$type"] for o in objects(tree) if
                             o.get("$type", "").startswith("gameJournal") and "ChoiceGroup" in o["$type"])
    rows = list(scene_records(args.trace, args.scenes, reads))
    rows.extend(phone_records(args.phone, phone))
    counts = defaultdict(Counter)
    with (args.output / "classificacao.jsonl").open("w", encoding="utf-8") as detail, (
        args.output / "pendentes.csv"
    ).open("w", newline="", encoding="utf-8") as pending:
        writer = csv.writer(pending)
        writer.writerow(["tipo", "arquivo", "grupo", "motivo", "ids_das_opcoes"])
        for row in rows:
            label, reason = classify(row, reads)
            counts[row["tipo"]][label] += 1
            options = row["opcoes"]
            for option, (effects, limits) in zip(options, row.pop("outcomes")):
                option["acoes"] = [{"tipo": kind, "dados": json.loads(payload)}
                                   for kind, payload in sorted(effects)]
                option["limites"] = sorted(limits)
            detail.write(json.dumps(dict(row, classe=label, motivo=reason), ensure_ascii=False) + "\n")
            if label == "REVISAR":
                writer.writerow([row["tipo"], row["arquivo"], row["grupo"], reason,
                                 json.dumps([o.get("id", o.get("string_id")) for o in options])])
    totals = Counter()
    for tally in counts.values():
        totals.update(tally)
    state = {
        "classes": {label: totals[label] for label in CLASSES},
        "por_tipo": {kind: {label: tally[label] for label in CLASSES}
                     for kind, tally in sorted(counts.items())},
        "grupos_no_diario_por_tipo": dict(sorted(journal_types.items())),
        "fatos_com_referencia": len(reads),
    }
    (args.output / "estado.json").write_text(json.dumps(state, ensure_ascii=False, indent=2) + "\n")
    print(json.dumps(state, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()

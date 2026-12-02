#!/usr/bin/env python3
"""Trace indexed scene responses to reachable scene exits and quest nodes."""
import argparse
import json
from collections import Counter
from pathlib import Path

from index_choices import load


def destinations(socket):
    return [target["nodeId"]["id"] for target in socket["destinations"]]


def trace(start, nodes, exits):
    pending = list(start)
    visited, reached_exits, quest_nodes, missing = set(), set(), set(), set()
    while pending:
        node_id = pending.pop()
        if node_id in visited:
            continue
        visited.add(node_id)
        if node_id in exits:
            reached_exits.add(exits[node_id])
        node = nodes.get(node_id)
        if node is None:
            missing.add(node_id)
            continue
        if node["$type"] == "scnQuestNode":
            quest_nodes.add(node_id)
        for socket in node.get("outputSockets", []):
            pending.extend(destinations(socket))
    return {"exits": sorted(reached_exits), "quest_nodes": sorted(quest_nodes),
            "missing_nodes": sorted(missing)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("index", type=Path)
    parser.add_argument("exports", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()

    groups = sorted(load(args.index), key=lambda group: group["scene_file"])
    counts = Counter()
    previous_scene = None
    with args.output.open("w", encoding="utf-8") as output:
        for group in groups:
            scene = group["scene_file"]
            if scene != previous_scene:
                path = args.exports / scene
                root = load(path)["Data"]["RootChunk"] if path.is_file() else {}
                nodes = {item["Data"]["nodeId"]["id"]: item["Data"]
                         for item in root.get("sceneGraph", {}).get("Data", {}).get("graph", [])
                         if "nodeId" in item.get("Data", {})}
                exits = {item["nodeId"]["id"]: item["name"]["$value"]
                         for item in root.get("exitPoints", [])}
                previous_scene = scene

            node = nodes.get(group["node_id"], {})
            choices = group["choice_group"]
            sockets = node.get("outputSockets", [])
            option_ids = [option["screenplayOptionId"]["id"]
                          for option in node.get("options", [])]
            if len(sockets) < len(choices) or option_ids != [
                option["screenplay_option_id"] for option in choices
            ]:
                status = "sem_grafo_correspondente"
            else:
                for option, socket in zip(choices, sockets):
                    option["reachable"] = trace(destinations(socket), nodes, exits)
                profiles = {json.dumps(option["reachable"], sort_keys=True)
                            for option in choices}
                status = ("ramificacoes_distintas" if len(profiles) > 1
                          else "mesmo_perfil_estatico")
            counts[status] += 1
            output.write(json.dumps({**group, "trace_status": status}, ensure_ascii=False) + "\n")
    for status, count in sorted(counts.items()):
        print(f"{status}: {count}")


if __name__ == "__main__":
    main()

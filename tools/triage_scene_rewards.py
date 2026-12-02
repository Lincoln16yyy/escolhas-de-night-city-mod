#!/usr/bin/env python3
"""Find scene replies that reach different reward, item or journal actions."""
import argparse
import json
from collections import Counter
from pathlib import Path

from index_choices import load

EFFECT_TYPES = {
    "questRewardManagerNodeDefinition",
    "questItemManagerNodeDefinition",
    "questJournalNodeDefinition",
}


def nodes_for_scene(path):
    root = load(path)["Data"]["RootChunk"]
    effects = {}
    for item in root.get("sceneGraph", {}).get("Data", {}).get("graph", []):
        node = item.get("Data", {})
        quest = node.get("questNode", {}).get("Data", {})
        if quest.get("$type") in EFFECT_TYPES:
            data = {key: value for key, value in quest.items() if key not in {"id", "sockets"}}
            effects[node["nodeId"]["id"]] = data
    return effects


def fingerprint(value):
    if isinstance(value, dict):
        return {k: fingerprint(v) for k, v in value.items() if k not in {"HandleId"}}
    if isinstance(value, list):
        return [fingerprint(v) for v in value]
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trace", type=Path)
    parser.add_argument("exports", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()

    counts = Counter()
    previous_scene = None
    with args.trace.open(encoding="utf-8") as trace, args.output.open(
        "w", encoding="utf-8"
    ) as output:
        for line in trace:
            group = json.loads(line)
            counts["total"] += 1
            if group["trace_status"] != "ramificacoes_distintas":
                continue
            scene = group["scene_file"]
            if scene != previous_scene:
                effects = nodes_for_scene(args.exports / scene)
                keys = {node: json.dumps(fingerprint(effect), sort_keys=True)
                        for node, effect in effects.items()}
                previous_scene = scene
            choices = group["choice_group"]
            options = [{keys[node] for node in choice["reachable"]["quest_nodes"]
                        if node in keys} for choice in choices]
            different = set.union(*options) - set.intersection(*options)
            if not different:
                continue
            for choice, option in zip(choices, options):
                choice["distinct_effects"] = [json.loads(key) for key in sorted(option & different)]
            counts["candidatos"] += 1
            counts["candidatos sem variantes"] += "/versions/" not in scene
            output.write(json.dumps(group, ensure_ascii=False) + "\n")
    for kind, count in counts.items():
        print(f"{kind}: {count}")


if __name__ == "__main__":
    main()

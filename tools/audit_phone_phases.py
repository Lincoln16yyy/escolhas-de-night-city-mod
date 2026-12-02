#!/usr/bin/env python3
"""Find quest graphs that reference phone choices and list their state changes."""
import argparse
import json
from collections import defaultdict
from pathlib import Path

from index_choices import objects


def reply_paths(node):
    return {condition["path"]["Data"]["realPath"]
            for condition in objects(node.get("condition"))
            if condition.get("$type") == "questJournalEntryState_ConditionType"
            and condition.get("state") == "Succeeded"
            and not int(condition.get("inverted", 0))
            and condition.get("path", {}).get("Data", {}).get("className", {}).get("$value")
            == "gameJournalPhoneChoiceEntry"}


def reply_effects(root):
    wrappers = [item for item in objects(root) if "HandleId" in item and "Data" in item]
    nodes = {item["HandleId"]: item["Data"] for item in wrappers
             if "sockets" in item["Data"]
             and item["Data"].get("$type", "").endswith("NodeDefinition")}
    sockets = {}
    for node_id, node in nodes.items():
        for socket in node["sockets"]:
            if handle := socket.get("HandleId", socket.get("HandleRefId")):
                sockets[handle] = node_id

    edges = defaultdict(set)
    for item in wrappers:
        connection = item["Data"]
        if connection.get("$type") != "graphGraphConnectionDefinition":
            continue
        ends = [connection.get(end, {}) for end in ("source", "destination")]
        source, destination = (sockets.get(end.get("HandleId", end.get("HandleRefId")))
                               for end in ends)
        if source is not None and destination is not None:
            edges[source].add(destination)

    triggers = {node_id: paths for node_id, node in nodes.items()
                if (paths := reply_paths(node))}
    effects = defaultdict(set)
    for trigger, paths in triggers.items():
        pending = [trigger]
        visited = set()
        outcomes = set()
        while pending:
            node_id = pending.pop()
            if node_id in visited or (node_id != trigger and node_id in triggers):
                continue
            visited.add(node_id)
            node = nodes[node_id]
            kind = node["$type"]
            action = (node.get("type") or {}).get("Data", {}) if kind in {
                "questFactsDBManagerNodeDefinition", "questJournalNodeDefinition"
            } else {}
            if kind == "questFactsDBManagerNodeDefinition" and action.get("factName"):
                outcomes.add("fact:" + action["factName"])
            if kind == "questJournalNodeDefinition":
                journal = action.get("path", {}).get("Data", {}).get("realPath", "")
                if journal and not journal.startswith("contacts/"):
                    outcomes.add("journal:" + journal)
            if kind in {"questPhaseNodeDefinition", "questOutputNodeDefinition"}:
                # An output can lead to another phase in the parent quest.
                socket = node.get("socketName", {}).get("$value", "")
                outcomes.add(f"boundary:{kind}:{node_id}:{socket}")
            pending.extend(edges[node_id])
        for path in paths:
            effects[path].update(outcomes)
    return effects


def references(exports):
    by_group = defaultdict(list)
    for path in sorted(exports.rglob("*.questphase.json")):
        raw = path.read_text(encoding="utf-8")
        if "contacts/" not in raw:
            continue
        root = json.loads(raw)["Data"]["RootChunk"]
        nodes = list(objects(root))
        journal_paths = {node["realPath"] for node in nodes
                         if node.get("$type") == "gameJournalPath" and node.get("realPath")}
        groups = set()
        for node in nodes:
            if node.get("$type") != "gameJournalPath":
                continue
            if node.get("className", {}).get("$value") not in {
                "gameJournalPhoneChoiceEntry", "gameJournalPhoneChoiceGroup"
            }:
                continue
            parts = node.get("realPath", "").split("/")
            if parts[0] == "contacts" and len(parts) >= 4:
                groups.add("/".join(parts[:4]))
        if not groups:
            continue
        evidence = {
            "phase": str(path.relative_to(exports)),
            "fact_writes": sorted({node["factName"] for node in nodes
                                   if node.get("$type") == "questSetVar_NodeType"
                                   and node.get("factName")}),
            "other_journal_paths": sorted(path for path in journal_paths
                                          if not path.startswith("contacts/")),
            "node_types": sorted({node["$type"] for node in nodes
                                  if node.get("$type", "").endswith("NodeDefinition")}),
        }
        by_reply = reply_effects(root)
        for group in groups:
            prefix = group + "/"
            replies = {path[len(prefix):]: sorted(outcomes)
                       for path, outcomes in by_reply.items() if path.startswith(prefix)}
            by_group[group].append({**evidence, "reply_effects": replies})
    return by_group


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("phone_index", type=Path)
    parser.add_argument("phases", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()

    by_group = references(args.phases)
    with args.phone_index.open(encoding="utf-8") as source, args.output.open(
        "w", encoding="utf-8"
    ) as output:
        for line in source:
            group = json.loads(line)
            key = "contacts/{contact}/{conversation}/{group}".format(**group)
            group["quest_phases"] = by_group.get(key, [])
            output.write(json.dumps(group, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()

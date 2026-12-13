#!/usr/bin/env python3
"""Hash-stable ledger for reviewed choice groups with no useful hint."""
import hashlib
import json
from pathlib import Path

LEDGER = Path(__file__).resolve().parent.parent / "descartados.json"


def key(kind, scene, group):
    return str(kind), str(scene).replace("\\", "/"), str(group)


def load(path=LEDGER):
    if not path.exists():
        return {"version": 1, "groups": []}
    data = json.loads(path.read_text(encoding="utf-8"))
    if data.get("version") != 1 or not isinstance(data.get("groups"), list):
        raise ValueError(f"Formato inválido em {path}")
    return data


def save(data, path=LEDGER):
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2, sort_keys=True) + "\n",
                    encoding="utf-8")


def fingerprint(nodes, group):
    """Hash the choice plus its reachable branch until each next player choice."""
    root_id = int(group)
    root = nodes.get(root_id)
    if root is None:
        return None
    reached = {}
    next_choices = set()
    stack = []
    for socket in root.get("outputSockets", []) or []:
        for dest in socket.get("destinations", []) or []:
            node_id = (dest.get("nodeId") or {}).get("id")
            if node_id is not None:
                stack.append(int(node_id))
    while stack:
        node_id = stack.pop()
        if node_id in reached or node_id in next_choices:
            continue
        node = nodes.get(node_id)
        if node is None:
            reached[node_id] = {"missing": True}
            continue
        if node.get("$type") == "scnChoiceNode":
            next_choices.add(node_id)
            continue
        reached[node_id] = node
        for socket in node.get("outputSockets", []) or []:
            for dest in socket.get("destinations", []) or []:
                target = (dest.get("nodeId") or {}).get("id")
                if target is not None:
                    stack.append(int(target))
    payload = {"choice": root, "reachable": reached,
               "next_choices": sorted(next_choices)}
    encoded = json.dumps(payload, ensure_ascii=False, sort_keys=True,
                         separators=(",", ":")).encode("utf-8")
    return hashlib.sha256(encoded).hexdigest()


def by_key(data):
    return {key(row.get("tipo", "cena"), row["arquivo"], row["grupo"]): row
            for row in data["groups"]}

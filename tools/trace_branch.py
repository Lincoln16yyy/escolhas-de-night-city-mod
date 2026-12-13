#!/usr/bin/env python3
"""Resolve os ramos de uma condicao de questphase exportada pelo WKIT.

A exportacao guarda o destino de cada ligacao num soquete embutido. O no de
destino tem o mesmo HandleId. Esta ferramenta indexa todos os soquetes do
arquivo e segue as ligacoes, mostrando diario, item e fato de cada ramo.

Uso: trace_branch.py <arquivo.questphase.json> <fato>
"""
import json
import re
import sys

SKIP = ("questSocketDefinition",)


def load(path):
    with open(path, encoding="utf-8", errors="ignore") as fh:
        return json.load(fh)


def index_sockets(doc):
    """HandleId do soquete -> no dono do soquete."""
    out = {}

    def walk(o, owner):
        if isinstance(o, dict):
            if o.get("$type", "").startswith("quest") and "id" in o:
                owner = o
            if o.get("HandleId") and isinstance(o.get("Data"), dict):
                if o["Data"].get("$type") in SKIP:
                    out.setdefault(o["HandleId"], owner)
            for k, v in o.items():
                if k == "connections":
                    continue
                walk(v, owner)
        elif isinstance(o, list):
            for v in o:
                walk(v, owner)

    walk(doc, {})
    return out


def facts_of(node):
    txt = json.dumps(node, ensure_ascii=False)
    sets = re.findall(r'"factName":\s*"([^"]+)",\s*"value":\s*(-?\d+)', txt)
    journal = sorted(set(re.findall(r'"(quests/[^"]+)"', txt)))
    items = sorted(set(re.findall(r'"(Items\.[^"]+)"', txt)))
    return sets, journal, items


def outputs(node):
    res = []
    for sock in node.get("sockets") or []:
        data = sock.get("Data") or {}
        if data.get("type") != "Output":
            continue
        name = data.get("name", {}).get("$value")
        dest = []
        for conn in data.get("connections") or []:
            dest.append((conn["Data"]["destination"] or {}).get("HandleId"))
        res.append((name, dest))
    return res


def find_conditions(doc, fact):
    found = []

    def walk(o):
        if isinstance(o, dict):
            if '"%s"' % fact in json.dumps(o) and o.get("$type", "").startswith("quest") and "sockets" in o:
                found.append(o)
            for v in o.values():
                walk(v)
        elif isinstance(o, list):
            for v in o:
                walk(v)

    walk(doc)
    return found


def trace(handle, socks, depth=0, seen=None, limit=4):
    seen = seen or set()
    if handle in seen or depth > limit:
        return []
    seen.add(handle)
    node = socks.get(handle)
    if not node:
        return [("  " * depth + "- destino cortado (soquete %s fora do arquivo)" % handle)]
    sets, journal, items = facts_of(node)
    head = "  " * depth + "- %s #%s" % (node.get("$type"), node.get("id"))
    lines = [head]
    for name, value in sets:
        lines.append("  " * (depth + 1) + "fato: %s = %s" % (name, value))
    for j in journal:
        lines.append("  " * (depth + 1) + "diario: " + j)
    for i in items:
        lines.append("  " * (depth + 1) + "item: " + i)
    for name, dests in outputs(node):
        for d in dests:
            lines += trace(d, socks, depth + 1, seen, limit)
    return lines


def main():
    path, fact = sys.argv[1], sys.argv[2]
    doc = load(path)
    socks = index_sockets(doc)
    conds = find_conditions(doc, fact)
    print("arquivo: %s" % path.split("/")[-1])
    print("soquetes indexados: %d | nos que leem o fato: %d" % (len(socks), len(conds)))
    if not conds:
        print("nenhuma condicao le esse fato neste arquivo")
        return
    for cond in conds:
        print("\ncondicao #%s" % cond.get("id"))
        for name, dests in outputs(cond):
            print(" ramo %s:" % name)
            if not dests:
                print("  - sem ligacao")
            for d in dests:
                for line in trace(d, socks):
                    print(" " + line)


if __name__ == "__main__":
    main()

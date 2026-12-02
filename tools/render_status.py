#!/usr/bin/env python3
"""Refresh the generated coverage block in the Markdown reports."""
import argparse
import json
import re
from pathlib import Path

MARKER = re.compile(r"<!-- estado:inicio -->.*?<!-- estado:fim -->", re.S)


def render(state):
    classes = state["classes"]
    lines = [
        "<!-- estado:inicio -->",
        "| Origem | " + " | ".join(classes) + " | Total |",
        "| --- " + "| ---: " * (len(classes) + 1) + "|",
    ]
    for kind, counts in [*state["por_tipo"].items(), ("Total", classes)]:
        lines.append(f"| {kind} | " + " | ".join(str(counts[label]) for label in classes)
                     + f" | {sum(counts.values())} |")
    lines += [
        "",
        f"Grupos com nova dica automática: **{state['automaticas']}**.",
        f"Grupos com regra existente identificada: **{state['regras_existentes']}**.",
        f"Grupos em `pendentes.csv`: **{state['pendentes']}**.",
        "<!-- estado:fim -->",
    ]
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("state", type=Path)
    parser.add_argument("markdown", nargs="+", type=Path)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    block = render(json.loads(args.state.read_text(encoding="utf-8")))
    for path in args.markdown:
        previous = path.read_text(encoding="utf-8")
        updated, count = MARKER.subn(lambda _: block, previous)
        if count != 1:
            parser.error(f"{path}: esperado um bloco estado")
        if args.check:
            if updated != previous:
                parser.error(f"{path}: bloco de estado desatualizado")
        else:
            path.write_text(updated, encoding="utf-8")


if __name__ == "__main__":
    main()

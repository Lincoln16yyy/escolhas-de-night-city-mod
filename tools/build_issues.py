#!/usr/bin/env python3
"""Group the remaining pending groups by mission into issue-ready blocks."""
import argparse
import csv
from collections import Counter, defaultdict
from pathlib import Path

from review_by_mission import LABEL, batch_missions, locate, mission_codes


def bucket(row, unique, ambiguous, batches):
    """Mission of a group; open-world templates get their own bucket."""
    title, why, _ = locate(row, unique, ambiguous, batches)
    if title:
        return title, why
    parts = Path(row["arquivo"]).parts
    for marker in ("open_world", "fixers", "vendors"):
        if marker in parts:
            index = parts.index(marker)
            if index + 1 < len(parts):
                return f"fora de missão: {marker}/{parts[index + 1]}", why
    return "fora de missão: cenas sem código", why


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--missions", type=Path, default=Path("../triagem-missoes.json"))
    parser.add_argument("--batches", type=Path, default=Path("../lotes_para_julgar.json"))
    args = parser.parse_args()

    rows = [row for row in
            csv.DictReader((args.report / "pendentes.csv").open(encoding="utf-8"))
            if row["prioridade"] != LABEL]
    unique, ambiguous = mission_codes(args.missions)
    unique = {code: unique[code] for code in sorted(unique, key=len, reverse=True)}
    batches = batch_missions(args.batches)

    groups = defaultdict(list)
    reasons = Counter()
    for row in rows:
        title, why = bucket(row, unique, ambiguous, batches)
        groups[title].append(row)
        if not title:
            reasons[why.split(":")[0] if ":" in why else why] += 1

    order = sorted(groups, key=lambda name: (-len(groups[name]), name))
    lines = [
        "# Issues futuras",
        "",
        "Blocos prontos para virar issue, um por missão, com os grupos que",
        "continuam em `pendentes.csv` sem dica automática nem veredito de",
        "missão. Cada bloco traz o motivo registrado e o que precisa ser",
        "verificado antes de qualquer dica.",
        "",
    ]
    for name in order:
        items = groups[name]
        priorities = Counter(row["prioridade"] for row in items)
        motives = Counter(row["motivo"] for row in items)
        origins = Counter(row["tipo"] for row in items)
        lines += [
            f"## {name}",
            "",
            f"- **Título sugerido:** {name}: revisar {len(items)} grupos sem consequência comprovada",
            f"- **Grupos:** {len(items)} "
            f"({', '.join(f'{key} {value}' for key, value in sorted(origins.items()))})",
            f"- **Prioridades:** "
            + ", ".join(f"{key}: {value}" for key, value in sorted(priorities.items()))
            + ".",
            "- **Motivos:**",
        ]
        for motive, count in sorted(motives.items(), key=lambda item: (-item[1], item[0])):
            lines.append(f"  - {count} · {motive}")
        lines += [
            "- **O que verificar:** confirmar no dump de legendas o texto em PT-BR e",
            "  EN, achar a âncora `HasChoice` que só passa neste nó e provar uma",
            "  consequência de nível 1 ou 2 antes de propor a dica.",
            "",
        ]
    lines += [
        "## Totais",
        "",
        f"- Grupos nos blocos: **{len(rows)}**.",
        "- Grupos fora de missão identificada seguem nos blocos de template;",
        "  a ausência de código de missão não prova ausência de consequência.",
        "",
        "Motivos dos grupos sem missão única: "
        + "; ".join(f"{reason} ({count})" for reason, count in sorted(reasons.items()))
        + ".",
        "",
    ]
    args.output.write_text("\n".join(lines), encoding="utf-8")
    print(f"missões: {len(order)} | grupos: {len(rows)}")


if __name__ == "__main__":
    main()

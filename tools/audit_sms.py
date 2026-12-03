#!/usr/bin/env python3
"""Audit the SMS reclassification against installed hints and the previous run."""
import argparse
import json
from collections import Counter
from pathlib import Path

from audit_hints import hints


def caption_index(path):
    marked = set()
    for _, captions, _, hint, _ in hints(path):
        if hint:
            marked.update(captions)
    return marked


def route(row):
    return "contacts/{contact}/{conversation}/{group}".format(**row)


def load(path):
    rows = {}
    with path.open(encoding="utf-8") as stream:
        for line in stream:
            row = json.loads(line)
            rows[(row["tipo"], row["arquivo"], str(row["grupo"]))] = row
    return rows


def texts(row):
    return {text for option in row["opcoes"]
            for locale in ("text_en", "text_ptbr") for text in option[locale]}


def effect_label(effect):
    data = (effect.get("dados") or {}).get("Data") or {}
    if effect["tipo"] == "diario":
        path = (data.get("path") or {}).get("Data") or {}
        kind = path.get("className", "")
        return "roteamento de mensagem" if kind.startswith("gameJournalPhone") \
            else f"diário: {kind}"
    if effect["tipo"] == "fato":
        return f"fato: {data.get('factName', '')}"
    return effect["tipo"]


def difference(row):
    """Describe only the actions that are not shared by every option."""
    per_option = [{effect_label(effect) for effect in option.get("acoes", [])}
                  for option in row["opcoes"]]
    common = set.intersection(*per_option) if per_option else set()
    parts = []
    for index, labels in enumerate(per_option):
        unique = sorted(labels - common)
        if not unique:
            continue
        shown = "; ".join(unique[:3])
        if len(unique) > 3:
            shown += f" (+{len(unique) - 3})"
        parts.append(f"opção {index + 1}: {shown}")
    return " | ".join(parts) or "nenhuma ação exclusiva"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("before", type=Path)
    parser.add_argument("inventory", type=Path)
    parser.add_argument("--hints", type=Path,
                        default=Path("r6/scripts/EscolhasDeNightCity/PhoneHints.reds"))
    parser.add_argument("--output", type=Path, default=Path("auditoria-sms.json"))
    parser.add_argument("--sample", type=int, default=30)
    parser.add_argument("--sample-report", type=Path, default=None,
                        help="pre-fix classification used for the 30-group sample")
    args = parser.parse_args()

    current = load(args.report / "classificacao.jsonl")
    sampled = load((args.sample_report or args.report) / "classificacao.jsonl")
    before = load(args.before / "classificacao.jsonl")
    marked = caption_index(args.hints)
    inventory = [json.loads(line) for line in args.inventory.open(encoding="utf-8")]

    highlighted = []
    for row in inventory:
        path = route(row)
        key = ("sms", row["journal"], path)
        if key not in current:
            continue
        captions = {text for reply in row["replies"]
                    for locale in ("en", "ptbr") for text in reply["captions"][locale]}
        if not captions & marked:
            continue
        highlighted.append((key, current[key]))

    classes = Counter(row["classe"] for _, row in highlighted)
    livre = [(key, row) for key, row in highlighted if row["classe"] == "LIVRE"]
    sample_livre = [(key, sampled[key]) for key, _ in highlighted
                    if sampled.get(key, {}).get("classe") == "LIVRE"]
    sample_livre_all = [(key, row) for key, row in sampled.items()
                        if row["tipo"] == "sms" and row["classe"] == "LIVRE"]

    sample = []
    for key, row in sample_livre:
        old = before.get(key)
        if not old or old["classe"] != "REVISAR":
            continue
        sample.append((key, row, old))

    # Prefer the groups that already carry an installed hint, then fill the
    # sample with the remaining reclassified groups.
    sample.sort(key=lambda item: (not (texts(item[1]) & marked), item[0][2]))
    if len(sample) < args.sample:
        chosen = {key for key, _, _ in sample}
        extra = []
        for key, row in sample_livre_all:
            old = before.get(key)
            if key in chosen or not old or old["classe"] != "REVISAR":
                continue
            extra.append((key, row, old))
        extra.sort(key=lambda item: (
            0 if any(label in difference(item[1])
                     for label in ("diário", "fato", "recompensa", "item")) else 1,
            item[0][2]))
        sample.extend(extra[:args.sample - len(sample)])
    sample = sample[:args.sample]

    report = {
        "dicas_instaladas": len(highlighted),
        "classes": dict(sorted(classes.items())),
        "livre": len(livre),
        "livre_antes": sum(1 for key, _ in highlighted
                           if sampled.get(key, {}).get("classe") == "LIVRE"),
        "amostra": len(sample),
        "amostra_com_dica": sum(1 for _, row, _ in sample if texts(row) & marked),
        "amostra_correta": sum(1 for _, row, _ in sample if not texts(row) & marked),
        "grupos": [
            {
                "grupo": key[2],
                "classe_antes": old["classe"],
                "motivo_antes": old["motivo"],
                "classe_amostra": row["classe"],
                "classe_final": current.get(key, {}).get("classe", "ausente"),
                "motivo_final": current.get(key, {}).get("motivo", "ausente"),
                "dica": bool(texts(row) & marked),
                "ids_das_opcoes": [option["id"] for option in row["opcoes"]],
                "diferenca": difference(row),
                "motivo": row["motivo"],
            }
            for key, row, old in sample
        ],
    }
    args.output.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n",
                           encoding="utf-8")
    print(json.dumps({key: value for key, value in report.items() if key != "grupos"},
                     ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Build the candidate sheet for the first 100 priority-1 pending groups."""
import argparse
import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

from audit_hints import index as load_index, scene_key

LEVEL_NAMES = {1: "conteúdo ou final", 2: "item único", 3: "bônus ou dinheiro"}


def load_classification(path):
    rows = {}
    with path.open(encoding="utf-8") as stream:
        for line in stream:
            row = json.loads(line)
            rows[(row["tipo"], row["arquivo"], str(row["grupo"]))] = row
    return rows


def mission(path):
    parts = Path(path).parts
    for part in parts:
        if re.fullmatch(r"(?:mq|q|sq|sts|wst)\w*\d+", part):
            return part
    for marker in ("fixers", "vendors"):
        if marker in parts:
            index = parts.index(marker)
            if index + 1 < len(parts):
                return f"{marker}: {parts[index + 1]}"
    return Path(path).stem


def label(effect):
    data = (effect.get("dados") or {}).get("Data") or {}
    kind = effect["tipo"]
    if kind == "diario":
        path = (data.get("path") or {}).get("Data") or {}
        name = path.get("className", "").replace("gameJournal", "")
        target = path.get("realPath", "")
        return f"diário {name}: {target}" if target else f"diário {name}"
    if kind == "fato":
        return f"fato {data.get('factName', '')}"
    if kind == "item":
        return f"item {data.get('itemID')}"
    if kind == "recompensa":
        return "recompensa"
    return kind


def effects(option):
    return sorted({label(effect) for effect in option.get("acoes", [])})


def divergence(row):
    per_option = [effects(option) for option in row["opcoes"]]
    everywhere = set.intersection(*(set(items) for items in per_option)) if per_option else set()
    result = []
    for index, items in enumerate(per_option):
        unique = [item for item in items if item not in everywhere]
        if unique:
            result.append((index, unique))
    return result


def level(row):
    items = [label(effect) for option in row["opcoes"] for effect in option.get("acoes", [])]
    if any(item.startswith("item ") and item not in {"item None", "item ", "item"}
           for item in items):
        return 2, "item entregue a V; conferir se é único e perdível"
    quests = [item for item in items if item.startswith("diário Quest")]
    if quests:
        return 1, "entrada de missão no diário; conferir se abre conteúdo novo"
    if any("recompensa" in item for item in items):
        return 3, "recompensa ou pagamento; o critério exige bônus comprovado"
    if row["prioridade"] == 1:
        return 1, "fato lido por condição; consequência ainda não demonstrada"
    return 3, "continuação ou evidência incompleta"


def siblings(row, target, deterministic=True):
    """Single-caption options of the same menu, other than the target."""
    return [(number, option) for number, option in enumerate(row["opcoes"])
            if number != target
            and (not deterministic or not option.get("conditional"))
            and len(option["text_ptbr"]) == 1
            and len(option["text_en"]) == 1]


def anchor(row, target):
    """Anchor the target in one or two neighbouring options of the same node.

    The pair follows Raymond Chandler Evening, node 81: when the target has no
    single deterministic neighbour, the guard requires both neighbours, so it
    only passes in that menu. Conditional options are a last resort because the
    guard can match menus that do not share the scene.
    """
    for deterministic in (True, False):
        options = siblings(row, target, deterministic)
        if len(options) == 1:
            option = options[0][1]
            return "unica", [option]
        if len(options) >= 2:
            return "par", [option for _, option in options[:2]]
    return None, []


def option_id(option):
    return option.get("id") or option.get("string_id") or "sem ID"


def unique(anchors, row, index):
    """True when the guard only matches the candidate's own menu, in both locales."""
    by_text, menus = index
    scene = scene_key(row["arquivo"])
    node = str(row["grupo"])
    for locale, field in (("text_ptbr", "text_ptbr"), ("text_en", "text_en")):
        captions = {option[field][0] for option in anchors}
        hits = set()
        for where, place, options, offered, required, optional in menus:
            if place != locale:
                continue
            if captions <= offered:
                hits.add((where[0], str(where[1])))
        if hits != {(scene, node)}:
            return False
    return True


def hinted(level_number, changes):
    items = [item for _, group in changes for item in group]
    if level_number == 2:
        return "Preserva um item único", "Preserves a unique item"
    if level_number == 1 and any(item.startswith("diário Quest") for item in items):
        return "Confirma uma continuação", "Confirms a follow-up"
    return None, None


def status(row, level_number, anchors):
    if not row["opcoes"]:
        return "aguardando aprovação — grupo sem opções"
    if not anchors:
        return "aguardando aprovação — sem âncora HasChoice única"
    if level_number == 3:
        return "aguardando aprovação — consequência de nível 3, fora do corte automático"
    return "aguardando aprovação — consequência não comprovada por fonte ou pelo grafo"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--limit", type=int, default=100)
    parser.add_argument("--batch", type=int, default=25)
    parser.add_argument("--index", type=Path,
                        default=Path("../cyberpunk_choice_groups.json"))
    args = parser.parse_args()
    choice_index = load_index(args.index)

    with (args.report / "pendentes.csv").open(encoding="utf-8") as stream:
        pending = [row for row in csv.DictReader(stream) if row["prioridade"] == "1"]
    pending = pending[:args.limit]
    classification = load_classification(args.report / "classificacao.jsonl")

    counts = Counter()
    anchored = unanchored = 0
    sections = [
        "# Candidatas de dica",
        "",
        f"Primeiros **{len(pending)}** grupos de prioridade 1 de `pendentes.csv`, "
        "gerados a partir da classificação estática. Nenhuma candidata abaixo foi "
        "aplicada ao mod nesta rodada. As opções e âncoras aparecem por ID.",
        "",
    ]
    for start in range(0, len(pending), args.batch):
        number = start // args.batch + 1
        sections += [f"## Lote {number} ({start + 1}–{min(start + args.batch, len(pending))})", ""]
        for offset, pending_row in enumerate(pending[start:start + args.batch], start + 1):
            key = (pending_row["tipo"], pending_row["arquivo"], str(pending_row["grupo"]))
            row = classification[key]
            changes = divergence(row)
            level_number, level_reason = level(row)
            target = changes[0][0] if changes else 0
            kind, anchors = anchor(row, target)
            hint_pt, hint_en = hinted(level_number, changes)
            sections += [
                f"### {offset}. {mission(row['arquivo'])} · `{Path(row['arquivo']).name}` · nó `{row['grupo']}`",
                "",
                f"- **Missão:** {mission(row['arquivo'])}",
                f"- **Cena e nó:** `{row['arquivo']}` · `{row['grupo']}`",
                "- **IDs das opções:**",
            ]
            for index, option in enumerate(row["opcoes"]):
                mark = " **← divergente**" if any(i == index for i, _ in changes) else ""
                sections.append(f"  {index + 1}. `{option_id(option)}`{mark}")
            if changes:
                detail = "; ".join(
                    f"opção {index + 1}: " + ", ".join(items[:4])
                    + (f" (+{len(items) - 4})" if len(items) > 4 else "")
                    for index, items in changes
                )
            else:
                detail = "sem diferença de ação entre as opções"
            sections += [
                f"- **Divergência:** {detail}",
                f"- **Nível provável:** {level_number} provável "
                f"({LEVEL_NAMES[level_number]}) — {level_reason}",
            ]
            if anchors:
                tested = "única no índice" if unique(anchors, row, choice_index) \
                    else "não única no índice; não usar sem revisar a cena"
                if kind == "par":
                    tested = "par de vizinhas, " + tested
                sections += [
                    f"- **IDs das âncoras HasChoice:** {', '.join(f'`{option_id(o)}`' for o in anchors)} — {tested}.",
                ]
                if unique(anchors, row, choice_index):
                    anchored += 1
            else:
                sections.append(
                    "- **Âncora HasChoice:** sem vizinha de uma legenda por locale; "
                    "menu repetido em template ou opções condicionais")
                unanchored += 1
            if hint_pt:
                sections += [f"- **Dica sugerida (PT-BR):** {hint_pt}",
                             f"- **Dica sugerida (EN):** {hint_en}"]
            else:
                sections += ["- **Dica sugerida (PT-BR):** não propor",
                             "- **Dica sugerida (EN):** not proposed"]
            situation = status(row, level_number, anchors)
            counts[situation] += 1
            sections += [f"- **Situação:** {situation}", ""]
    sections += ["## Resumo da triagem", ""]
    sections.append(f"- **Âncoras HasChoice únicas:** {anchored} de {len(pending)}; "
                     f"sem âncora única: {unanchored}.")
    for reason, count in sorted(counts.items()):
        sections.append(f"- **{count}** · {reason}")
    sections += ["", f"**Aplicadas nesta rodada:** 0 de {len(pending)}.", ""]
    args.output.write_text("\n".join(sections).rstrip() + "\n", encoding="utf-8")
    for reason, count in counts.items():
        print(f"{count} · {reason}")


if __name__ == "__main__":
    main()

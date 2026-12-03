#!/usr/bin/env python3
"""Generate guarded hints from classified groups with direct high-impact evidence."""
import argparse
import csv
import json
from collections import defaultdict
from pathlib import Path

from audit_hints import guard_holds, hints, scene_key
from classify_all import lines, unwrap
from index_choices import objects, quest_code

# Item IDs verified as unique in the game data. A transfer must give the
# item to V. Equipping, tagging and removing an item cannot qualify.
UNIQUE_ITEMS = {
    "Items.q114_cassidy_revolver",
    "Items.mq001_scorpions_knife",
    "Items.mq001_action_figure",
}


def route_key(row):
    return row["tipo"], row["arquivo"], str(row["grupo"])


def player_ref(data):
    """True when a quest item action targets V rather than an NPC or a prop."""
    if data.get("isPlayer") == 1:
        return True
    ref = unwrap(data.get("entityRef"))
    if ref.get("refLocalPlayer") == 1 or ref.get("mainPlayerObject") == 1:
        return True
    entity = unwrap(ref.get("entityReference"))
    return entity.get("reference") == "#player"


def gains(option, current_quest):
    result = set()
    for effect in option.get("acoes", []):
        for data in objects(effect["dados"]):
            if (effect["tipo"] == "item" and data.get("nodeType") in {"Add", "AddItem"}
                    and player_ref(data) and data.get("itemID") in UNIQUE_ITEMS):
                result.add((2, data["itemID"]))
            if effect["tipo"] == "diario" and data.get("$type") in {
                "questJournalEntry_NodeType", "questJournalQuestEntry_NodeType",
            }:
                path = unwrap(data.get("path"))
                parts = path.get("realPath", "").split("/")
                if (path.get("className") == "gameJournalQuest" and "quests" in parts
                    and current_quest
                    and (new_quest := quest_code(parts[-1])) and new_quest != current_quest
                    and (data.get("state", "Active") == "Active")):
                    result.add((1, path["realPath"]))
    return result


def choose(row):
    options = row["opcoes"]
    if any(not option.get("acoes") and "limites" not in option for option in options):
        return None
    limits = [option["limites"] for option in options]
    if any(bound != limits[0] for bound in limits) or any("não encontrado" in text for text in limits[0]):
        return None
    current = quest_code(Path(row["arquivo"]).stem)
    if row["tipo"] == "sms":
        current = next((code for p in row["grupo"].split("/") if (code := quest_code(p))), None)
    benefits = [gains(o, current) for o in options]
    best_level = min((level for items in benefits for level, _ in items), default=None)
    if best_level is None:
        return None
    best = [i for i, items in enumerate(benefits) if any(level == best_level for level, _ in items)]
    if len(best) != 1:
        return None
    return best[0], best_level


def build_menu_index(rows):
    captions = defaultdict(set)
    for row in rows:
        for option in row["opcoes"]:
            for locale in ("text_en", "text_ptbr"):
                for text in option[locale]:
                    captions[(row["tipo"], locale, text)].add(
                        (scene_key(row["arquivo"]), row["grupo"]))
    return captions


def make_cases(row, target, level, captions, used):
    options = row["opcoes"]
    case_lines = []
    for locale in ("text_en", "text_ptbr"):
        texts = options[target][locale]
        if not texts or any(text in used or text.startswith("[en_us]") for text in texts):
            return None
        where = {(scene_key(row["arquivo"]), row["grupo"])}
        if row["tipo"] == "sms":
            if any(captions[("sms", locale, text)] != where for text in texts):
                return None
            hint = ("  ·  Preserves a follow-up" if level == 1 else "  ·  Preserves a unique item")
            if locale == "text_ptbr":
                hint = "  ·  Preserva uma continuação" if level == 1 else "  ·  Preserva um item único"
            body = [f"      return {json.dumps(hint, ensure_ascii=False)};"]
        else:
            anchor = next((o[locale][0] for i, o in enumerate(options)
                           if i != target and not o.get("conditional") and len(o[locale]) == 1
                           and all(captions[("cena", locale, text)] &
                                   captions[("cena", locale, o[locale][0])] == where for text in texts)), None)
            if not anchor:
                return None
            body = [f"      if HasChoice(choices, {json.dumps(anchor, ensure_ascii=False)}) {{",
                    '        return "icon";', "      }", "      break;"]
        case_lines += [f"    case {json.dumps(text, ensure_ascii=False)}:" for text in texts] + body
    used.update(text for locale in ("text_en", "text_ptbr") for text in options[target][locale])
    return "\n".join(case_lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("inventory", type=Path)
    parser.add_argument("--scripts", type=Path, default=Path("r6/scripts/EscolhasDeNightCity"))
    args = parser.parse_args()
    scene_script = args.scripts / "DialogueHints.reds"
    phone_script = args.scripts / "PhoneHints.reds"
    scripts = {"cena": scene_script, "sms": phone_script}
    generated = "\n    // BEGIN EDNC AUTO\n"
    end = "    // END EDNC AUTO\n"
    # Remove the previous generated block before matching existing rules.
    for path in scripts.values():
        data = path.read_text(encoding="utf-8")
        if generated in data:
            start = data.index(generated)
            finish = data.index(end, start) + len(end)
            path.write_text(data[:start] + data[finish:], encoding="utf-8")
    used = {kind: {caption for _, captions, _, _, _ in hints(path) for caption in captions}
            for kind, path in scripts.items()}
    with args.inventory.open(encoding="utf-8") as stream:
        covered = {(r["scene"], r["node"]) for r in csv.DictReader(stream)
                   if r["status_en"] == r["status_ptbr"] == "regra_aplicavel"}
    phone_rules = list(hints(phone_script))
    rows = list(lines(args.report / "classificacao.jsonl"))
    captions = build_menu_index(rows)
    blocks = defaultdict(list)
    automatic = []
    existing_by_key = {}
    installed_keys = set()
    pending_rows = []
    existing = 0
    for row in rows:
        kind, file, group = route_key(row)
        phone_match = kind == "sms" and all(any(
            set(cases).intersection(t for o in row["opcoes"] for t in o[locale])
            and guard_holds(guard, set()) for _, cases, guard, _, _ in phone_rules
        ) for locale in ("text_en", "text_ptbr"))
        # SMS that already carry an installed hint are existing rules, not pending
        # work: the classifier labels them so they are counted on the existing side.
        installed_sms = kind == "sms" and row.get("motivo", "").startswith("regra existente")
        has_existing = installed_sms or ((kind == "cena" and (file, group) in covered)
                                          or phone_match)
        if has_existing:
            existing_by_key[(kind, file, group)] = {"tipo": kind, "arquivo": file, "grupo": group}
        if installed_sms:
            installed_keys.add((kind, file, group))
        if row["classe"] != "REVISAR":
            continue
        if has_existing:
            existing += 1
            continue
        selected = choose(row)
        if selected and (cases := make_cases(row, *selected, captions, used[kind])):
            blocks[kind].append(cases)
            target, level = selected
            automatic.append({"tipo": kind, "arquivo": file, "grupo": group, "nivel": level,
                              "opcao": row["opcoes"][target]["text_ptbr"]})
            continue
        pending_rows.append([kind, file, group, int(row.get("prioridade", 3)),
                             row.get("motivo_prioridade") or row["motivo"],
                             json.dumps([o.get("id", o.get("string_id"))
                                         for o in row["opcoes"]])])
    pending_rows.sort(key=lambda entry: (entry[3], entry[0], entry[1], str(entry[2])))
    with (args.report / "pendentes.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(["tipo", "arquivo", "grupo", "prioridade", "motivo",
                         "ids_das_opcoes"])
        writer.writerows(pending_rows)
    existing_keys = list(existing_by_key.values())
    pending = len(pending_rows)
    (args.report / "regras_existentes.json").write_text(
        json.dumps({"total": len(existing_keys), "em_revisar": existing,
                    "grupos": existing_keys}, ensure_ascii=False,
                   indent=2) + "\n", encoding="utf-8")
    for kind, sections in blocks.items():
        path = scripts[kind]
        data = path.read_text(encoding="utf-8")
        function = "DialogueRecommendation" if kind == "cena" else "EDNC_PhoneReplyHint"
        switch = data.index("  switch text {\n", data.index(f"func {function}(")) + len("  switch text {\n")
        data = data[:switch] + generated + "\n".join(sections) + "\n" + end + data[switch:]
        path.write_text(data, encoding="utf-8")
    path = args.report / "estado.json"
    state = json.loads(path.read_text(encoding="utf-8"))
    total_existing = len(existing_keys)
    baseline = args.report / "regras-existentes-299.json"
    if baseline.exists():
        total_existing = len({route_key(item) for item in
                              json.loads(baseline.read_text(encoding="utf-8"))["grupos"]}
                             | installed_keys)
    state.update(automaticas=len(automatic), regras_existentes=existing,
                 regras_existentes_total=total_existing, pendentes=pending)
    assert state["classes"]["REVISAR"] == len(automatic) + existing + pending
    path.write_text(json.dumps(state, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    (args.report / "automaticas.json").write_text(
        json.dumps(automatic, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Automáticas: {len(automatic)} | existentes: {existing} | pendentes: {pending}")


if __name__ == "__main__":
    main()

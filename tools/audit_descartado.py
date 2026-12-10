#!/usr/bin/env python3
"""Audit discarded groups against existing rules, missions and empty choices."""
import argparse
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

CATEGORY_PAGES = {
    "Cyberpunk 2077 Main Jobs", "Cyberpunk 2077 Side Jobs",
    "Cyberpunk 2077 Gigs", "Cyberpunk 2077 Minor Jobs",
}

# The wiki infobox sometimes uses an internal resource name instead of the
# quest code that the exported scenes carry. These titles were checked against
# the scene that owns the dialogue:
#   Nocturne Op55N1  -> q115_02b_ripperdoc_roof (final choice)
#   Beat on the Brat -> mq025_03_arroyo / _06_pacifica / _05_glen
#   Small Man, Big Mouth -> mq017 (Kirk Sawyer)
#   Ezekiel Saw the Wheel -> mq022_01_diner (diner robbery)
#   The Beast In Me / The Distance -> sq024 (Claire's races)
#   Coin Operated Boy -> mq037_01_brendan_scenes (Brendan, not Sinnerman)
#   Phantom Liberty (quest) -> mq300 (LOTES-BACKLOG, lote 239)
#   Only Pain -> mq005 (comment in DialogueHints)
# The wiki has no baseid for these entries, so the resource name comes from
# COBERTURA.md (alias table) and from the chain each mission belongs to:
#   Space Oddity -> mq003
#   Over the Edge -> mq049 (Edgerunners, braindance only)
#   One Way or Another -> sts_ep1_07 (Nele Springer, Dogtown)
#   Spray Paint / I Can See Clearly Now -> mq037 (Brendan chain)
MANUAL_CODES = {
    "Space Oddity": {"mq003"},
    "Over the Edge": {"mq049"},
    "One Way or Another": {"sts_ep1_07"},
    "Spray Paint": {"mq037"},
    "I Can See Clearly Now": {"mq037"},
    "Nocturne Op55N1": {"q115"},
    "Beat on the Brat: Arroyo": {"mq025"},
    "Beat on the Brat: Pacifica": {"mq025"},
    "Beat on the Brat: Rancho Coronado": {"mq025"},
    "Small Man, Big Mouth": {"mq017"},
    "Ezekiel Saw the Wheel": {"mq022"},
    "The Beast In Me": {"sq024"},
    "The Distance": {"sq024"},
    "Coin Operated Boy": {"mq037"},
    "Phantom Liberty (quest)": {"mq300"},
    "Only Pain": {"mq005"},
}


def key(row):
    return row["tipo"], row["arquivo"], str(row["grupo"])


def aliases(baseid):
    found = {baseid}
    for pattern in (r"^(q\d+)_", r"^(mq\d+)_", r"^(sq\d+)_",
                    r"^(sts_[a-z0-9]+(?:_[a-z0-9]+)*)", r"^(sa_ep1_\d+)"):
        match = re.match(pattern, baseid)
        if match:
            found.add(match.group(1))
    return found


def sample(rows, size=30):
    by_reason = defaultdict(list)
    for row in rows:
        by_reason[row["razao"]].append(row)
    chosen = []
    for reason in sorted(by_reason):
        chosen.extend(sorted(by_reason[reason], key=key)[:10])
    if len(chosen) < size:
        seen = {key(row) for row in chosen}
        for row in sorted(rows, key=lambda item: (item["razao"], key(item))):
            if key(row) not in seen:
                chosen.append(row)
                seen.add(key(row))
            if len(chosen) == size:
                break
    return sorted(chosen, key=lambda item: (item["razao"], key(item)))[:size]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("groups", type=Path)
    parser.add_argument("missions", type=Path)
    args = parser.parse_args()

    rows = [json.loads(line) for line in
            (args.report / "classificacao.jsonl").open(encoding="utf-8")]
    by_key = {key(row): row for row in rows}
    baseline = args.report / "regras-existentes-299.json"
    if not baseline.exists():
        baseline = args.report / "regras_existentes.json"
    existing = json.loads(baseline.read_text(encoding="utf-8"))
    existing_keys = [key(item) for item in existing["grupos"]]
    discarded_existing = [item for item in existing_keys
                          if by_key.get(item, {}).get("classe") == "DESCARTADO"]
    missing_existing = [item for item in existing_keys if item not in by_key]

    group_index = {}
    scenes = [row for row in rows if row["tipo"] == "cena"]
    sms = [row for row in rows if row["tipo"] == "sms"]
    for item in json.loads(args.groups.read_text(encoding="utf-8")):
        group_index[(item["scene_file"], item["node_id"])] = item

    records = [item for item in json.loads(args.missions.read_text(encoding="utf-8"))
               if item.get("title") not in CATEGORY_PAGES]
    missions = []
    for item in records:
        infobox = item.get("infobox") or {}
        # Some infoboxes use base_id, and a few templates were not parsed into
        # the infobox dict, so the raw overview still carries the field.
        baseid = infobox.get("baseid") or infobox.get("base_id") or ""
        if not baseid:
            match = re.search(r"\bbaseid\s*=\s*([A-Za-z0-9_]+)",
                              item.get("overview") or "")
            if match:
                baseid = match.group(1)
        candidates = aliases(baseid) if baseid else set()
        candidates |= MANUAL_CODES.get(item["title"], set())
        mapped = []
        seen = set()
        if candidates:
            for row in scenes:
                group = group_index.get((row["arquivo"], row["grupo"]))
                if group and group.get("quest_id") in candidates and key(row) not in seen:
                    mapped.append(row)
                    seen.add(key(row))
            for row in sms:
                segments = set(re.split(r"[/_]", row["grupo"]))
                if (segments & candidates or (baseid and baseid in row["grupo"])) \
                        and key(row) not in seen:
                    mapped.append(row)
                    seen.add(key(row))
        if baseid:
            name = baseid + "_"
            for row in scenes:
                # Resource names such as dlc6_apart_*_interactions are not a
                # quest code, but the filename still identifies the mission.
                if row["arquivo"].rsplit("/", 1)[-1].startswith(name) \
                        and key(row) not in seen:
                    mapped.append(row)
                    seen.add(key(row))
        if not mapped:
            for row in scenes:
                group = group_index.get((row["arquivo"], row["grupo"]))
                if group and any(ref.get("title") == item["title"]
                                 for ref in group.get("wiki_references", [])):
                    mapped.append(row)
        counts = Counter(row["classe"] for row in mapped)
        missions.append({
            "titulo": item["title"],
            "baseid": baseid,
            "grupos": len(mapped),
            "classes": dict(counts),
            "todas_descartadas": bool(mapped) and counts.get("DESCARTADO", 0) == len(mapped),
        })

    empty_rows = []
    for row in rows:
        if row["classe"] != "DESCARTADO" or row["motivo"] != "opção única ou todas as saídas vazias":
            continue
        if len(row["opcoes"]) == 0:
            reason = "sem opções"
        elif len(row["opcoes"]) == 1:
            reason = "opção única"
        elif row.get("sem_alcance"):
            reason = "todas as saídas vazias"
        else:
            reason = "sem alcance"
        empty_rows.append({
            "tipo": row["tipo"],
            "arquivo": row["arquivo"],
            "grupo": row["grupo"],
            "razao": reason,
            "opcoes": len(row["opcoes"]),
            "ids": [option.get("id", option.get("string_id")) for option in row["opcoes"]],
        })

    audit = {
        "regras_existentes": {
            "total": len(existing_keys),
            "em_descartado": len(discarded_existing),
            "ausentes": len(missing_existing),
            "exemplos": [list(item) for item in discarded_existing[:5]],
        },
        "missoes": {
            "total": len(missions),
            "com_grupos": sum(1 for item in missions if item["grupos"]),
            "sem_grupos": sum(1 for item in missions if not item["grupos"]),
            "todas_descartadas": sum(1 for item in missions if item["todas_descartadas"]),
            "exemplos": [item for item in missions if item["todas_descartadas"]][:5],
            "sem_grupos_titulos": [item["titulo"] for item in missions if not item["grupos"]],
        },
        "sem_alcance": {
            "total": len(empty_rows),
            "por_razao": dict(Counter(row["razao"] for row in empty_rows)),
            "amostra": sample(empty_rows, 30),
        },
    }
    (args.report / "auditoria-descartado.json").write_text(
        json.dumps(audit, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({
        "regras_existentes": audit["regras_existentes"],
        "missoes": {k: v for k, v in audit["missoes"].items() if k != "sem_grupos_titulos"},
        "sem_alcance": {k: v for k, v in audit["sem_alcance"].items() if k != "amostra"},
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()

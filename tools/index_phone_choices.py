#!/usr/bin/env python3
"""Join cooked journal phone replies with their localized labels."""
import argparse
import json
from collections import Counter, defaultdict
from pathlib import Path

from audit_hints import hints
from index_choices import LOCALES, load


def localization(exports):
    texts = {locale: defaultdict(set) for locale in LOCALES.values()}
    for path in sorted(exports.rglob("onscreens*.json.json")):
        locale = next((LOCALES[part] for part in path.parts if part in LOCALES), None)
        if locale is None:
            continue
        for item in load(path)["Data"]["RootChunk"]["root"]["Data"]["entries"]:
            captions = {item.get("femaleVariant"), item.get("maleVariant")} - {"", None}
            for key in (item.get("secondaryKey"), f"LocKey#{item['primaryKey']}"):
                if key:
                    texts[locale][key].update(captions)
    return texts


def phone_groups(node, contact=None, conversation=None):
    if isinstance(node, list):
        for child in node:
            yield from phone_groups(child, contact, conversation)
    elif isinstance(node, dict):
        kind = node.get("$type")
        if kind == "gameJournalContact":
            contact = node["id"]
        if kind == "gameJournalPhoneConversation":
            conversation = node["id"]
        if kind == "gameJournalPhoneChoiceGroup":
            yield contact, conversation, node
            return
        for child in node.values():
            yield from phone_groups(child, contact, conversation)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("journals", type=Path)
    parser.add_argument("localization", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--hints", type=Path, default=Path(
        "r6/scripts/EscolhasDeNightCity/PhoneHints.reds"))
    args = parser.parse_args()

    texts = localization(args.localization)
    marked = {caption for function, captions, _, hint, _ in hints(args.hints)
              if function == "EDNC_PhoneReplyHint" and hint for caption in captions}
    counts = Counter()
    with args.output.open("w", encoding="utf-8") as output:
        for path in sorted(args.journals.rglob("*.journal.json")):
            for contact, conversation, group in phone_groups(load(path)["Data"]["RootChunk"]):
                replies = []
                for wrapper in group["entries"]:
                    entry = wrapper.get("Data", {})
                    if entry.get("$type") != "gameJournalPhoneChoiceEntry":
                        continue
                    key = entry["text"]["value"]
                    captions = {locale: sorted(table.get(key, ())) for locale, table in texts.items()}
                    replies.append({"id": entry["id"], "key": key,
                                    "quest_important": bool(entry.get("isQuestImportant")),
                                    "conditional": entry.get("questCondition") is not None,
                                    "captions": captions,
                                    "marked_locales": [locale for locale, labels in captions.items()
                                                       if marked.intersection(labels)]})
                counts["grupos"] += 1
                counts["respostas"] += len(replies)
                counts["grupos com sinalizador de missão"] += any(r["quest_important"] for r in replies)
                counts["grupos com destaque"] += any(r["marked_locales"] for r in replies)
                counts["respostas sem texto em pelo menos um idioma"] += sum(
                    not all(reply["captions"].values()) for reply in replies)
                output.write(json.dumps({"journal": str(path.relative_to(args.journals)),
                                         "contact": contact, "conversation": conversation,
                                         "group": group["id"], "replies": replies},
                                        ensure_ascii=False) + "\n")
    for label, count in counts.items():
        print(f"{label}: {count}")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Export every indexed scene choice, including menus without a matching rule."""
import argparse
import csv
import json
from collections import Counter, defaultdict
from pathlib import Path

from audit_hints import guard_captions, guard_holds, hints, possible_offers


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("index", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--hints", type=Path, default=Path(
        "r6/scripts/EscolhasDeNightCity/DialogueHints.reds"))
    args = parser.parse_args()

    rules = defaultdict(list)
    for function, captions, guard, hint, line in hints(args.hints):
        if hint and function in {"DialogueRecommendation", "EDNC_StoryDecision"}:
            for caption in captions:
                rules[caption].append((guard, line))

    counts = Counter()
    with args.output.open("w", encoding="utf-8", newline="") as output:
        writer = csv.writer(output)
        writer.writerow(["scene", "node", "quest", "sources", "status_en", "status_ptbr",
                         "rule_lines_en", "rule_lines_ptbr", "options"])
        for group in json.loads(args.index.read_text(encoding="utf-8")):
            statuses = []
            lines_by_locale = []
            for locale in ("text_en", "text_ptbr"):
                required = set()
                optional = []
                for option in group["choice_group"]:
                    texts = set(option[locale])
                    if option.get("conditional"):
                        optional.append(texts)
                    else:
                        required.update(texts)
                all_texts = required.union(*optional)
                lines = set()
                for caption in all_texts:
                    for guard, line in rules.get(caption, ()):
                        relevant = guard_captions(guard) | {caption}
                        if any(caption in offered and guard_holds(guard, offered)
                               for offered in possible_offers(required, optional, relevant)):
                            lines.add(line)
                if lines:
                    status = "regra_aplicavel"
                elif all_texts:
                    status = "sem_regra_identificada"
                else:
                    status = "sem_texto_no_indice"
                counts[(locale, status)] += 1
                statuses.append(status)
                lines_by_locale.append(" ".join(map(str, sorted(lines))))

            writer.writerow([
                group["scene_file"], group["node_id"], group["quest_id"],
                " ".join(ref["url"] for ref in group["wiki_references"]),
                *statuses, *lines_by_locale, json.dumps(group["choice_group"], ensure_ascii=False),
            ])

    for (locale, status), count in sorted(counts.items()):
        print(f"{locale} {status}: {count}")


if __name__ == "__main__":
    main()

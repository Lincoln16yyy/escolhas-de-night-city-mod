#!/usr/bin/env python3
"""Join WolvenKit scene choices, localized captions, and quest references."""
import argparse
import json
import re
from collections import defaultdict
from pathlib import Path

LOCALES = {"en-us": "en", "pt-br": "ptbr"}
IMPACT = re.compile(
    r"\b(?:unlock|reward|die|dies|death|kill|spare|survive|romance|ending|"
    r"fail|iconic|vehicle|marriage|betray|follow-up)\b",
    re.IGNORECASE,
)
COMMON_WORDS = frozenset(
    "about after again all also and are before been but can comes did does for "
    "from get got had has have how its just know like look more now not one only "
    "out see she some take tell than that the their them then there these they "
    "this those too very want was were what when which who will with would yeah "
    "you your".split()
)
QUEST_CODE = re.compile(r"^(?:[ms]q|q)\d{3}|^(?:sts|sa)_[a-z0-9]+(?:_[a-z0-9]+)*?_[0-9]+")


def load(path):
    return json.loads(path.read_text(encoding="utf-8"))


def objects(data):
    if isinstance(data, dict):
        yield data
        for value in data.values():
            yield from objects(value)
    elif isinstance(data, list):
        for item in data:
            yield from objects(item)


def index_captions(root):
    captions = {language: defaultdict(set) for language in LOCALES.values()}
    for path in sorted(root.rglob("*.json.json")):
        locale = next((part for part in path.parts if part in LOCALES), None)
        if locale is None:
            continue
        entries = load(path)["Data"]["RootChunk"].get("root", {}).get("Data", {})
        if entries.get("$type") != "localizationPersistenceSubtitleEntries":
            continue
        for entry in entries["entries"]:
            for key in ("femaleVariant", "maleVariant"):
                text = entry.get(key)
                if text:
                    captions[LOCALES[locale]][str(entry["stringId"])].add(text)
    return captions


def quest_code(name):
    match = QUEST_CODE.match(name.lower())
    return match.group() if match else None


def index_quests(path):
    quests = defaultdict(list)
    for entry in load(path):
        entry["evidence"] = index_evidence(entry)
        for base_id in entry.get("infobox", {}).get("baseid", "").splitlines():
            if code := quest_code(base_id.strip()):
                if entry not in quests[code]:
                    quests[code].append(entry)
    return quests


def normalize(text):
    text = re.sub(r"^\[[^\]]*\]\s*", "", text).casefold()
    return " ".join(re.findall(r"\w+", text))


def content_words(normalized):
    return {word for word in normalized.split() if len(word) > 2 and word not in COMMON_WORDS}


def index_evidence(entry):
    text = "\n".join((
        entry.get("walkthrough", ""),
        *entry.get("walkthrough_branches", []),
        *entry.get("explicit_consequences", {}).values(),
    ))
    evidence = []
    for paragraph in dict.fromkeys(text.splitlines()):
        if IMPACT.search(paragraph):
            normalized = normalize(paragraph)
            evidence.append((f" {normalized} ", content_words(normalized), paragraph))
    return evidence


def match_evidence(captions, quests):
    scores = {}
    for caption in captions:
        normalized = normalize(caption)
        if len(normalized.split()) < 4:
            continue
        words = content_words(normalized)
        for entry in quests:
            for paragraph, paragraph_words, evidence in entry["evidence"]:
                exact = f" {normalized} " in paragraph
                shared = len(words & paragraph_words)
                coverage = shared / len(words) if words else 0
                if exact or (shared >= 3 and coverage >= 0.75):
                    score = 1.0 if exact else round(coverage * 0.8, 2)
                    scores[evidence] = max(scores.get(evidence, 0), score)
    return [
        {"score": score, "evidence": text}
        for text, score in sorted(scores.items(), key=lambda item: (-item[1], item[0]))[:2]
    ]


def scene_choices(path, root, captions, quests, minimum_options=2):
    scene = load(path)["Data"]["RootChunk"]
    options = {
        item["itemId"]["id"]: str(item["locstringId"]["ruid"])
        for item in scene.get("screenplayStore", {}).get("options", [])
    }
    code = next(
        (code for part in reversed(path.relative_to(root).parts) if (code := quest_code(part))),
        None,
    )
    quest_entries = quests.get(code, [])
    references = [{"title": q["title"], "url": q["url"]} for q in quest_entries]
    for node in objects(scene["sceneGraph"]):
        if node.get("$type") != "scnChoiceNode" or len(node.get("options", [])) < minimum_options:
            continue
        choices = []
        for option in node["options"]:
            item_id = option["screenplayOptionId"]["id"]
            string_id = options.get(item_id)
            choice = {"screenplay_option_id": item_id, "string_id": string_id}
            for lang, table in captions.items():
                choice["text_" + lang] = sorted(table.get(string_id, ()))
            choice["conditional"] = any(
                option.get(key) is not None
                for key in ("questCondition", "triggerCondition", "timedCondition")
            )
            candidates = match_evidence(choice["text_en"], quest_entries)
            if candidates:
                choice["wiki_candidates"] = candidates
            choices.append(choice)
        yield {
            "scene_file": str(path.relative_to(root)),
            "node_id": node["nodeId"]["id"],
            "quest_id": code,
            "wiki_references": references,
            "choice_group": choices,
        }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("exports", type=Path)
    parser.add_argument("wiki", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--include-single-option", action="store_true",
                        help="inclui nós com uma única opção para auditar confirmações")
    args = parser.parse_args()
    minimum_options = 1 if args.include_single_option else 2
    captions = index_captions(args.exports)
    scenes = sorted(args.exports.rglob("*.scene.json"))
    if not scenes or not all(captions.values()):
        parser.error("o diretório precisa conter cenas e legendas exportadas em en-us e pt-br")
    quests = index_quests(args.wiki)
    groups = [
        group
        for path in scenes
        for group in scene_choices(path, args.exports, captions, quests, minimum_options)
    ]
    args.output.write_text(json.dumps(groups, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"{len(scenes)} cenas, {len(groups)} grupos de escolha")
    print(f"{sum(bool(g['wiki_references']) for g in groups)} grupos com referência por BaseID")


if __name__ == "__main__":
    main()

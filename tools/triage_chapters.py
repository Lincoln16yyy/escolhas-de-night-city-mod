#!/usr/bin/env python3
"""Apply the chapter keyword filter and identify indexed and zero-node quest codes."""
import argparse
import json
import re
import shlex
from collections import Counter, defaultdict
from html.parser import HTMLParser
from pathlib import Path

from index_choices import quest_code

GAIN = re.compile(
    r"\b(?:iconic|stash|eddies|eurodollars|rewards?|bonus|discount|vehicles?|"
    r"cyberware|weapons?|die|kill|spare|survive|unlock|miss|endings?|secret|"
    r"vendors?|ripperdoc|car|dies|fail|available later|free)\b", re.I,
)
SHARED = {
    "play-it-safe": ["q112"],
    "transmission": ["q110"],
    "sinnerman": ["sq023", "mq037"],
    "there-is-a-light-that-never-goes-out": ["sq023"],
    "who-wants-to-live-forever": ["q307"],
    "clampdown": ["mq062"],
}


class Chapter(HTMLParser):
    def __init__(self, source):
        super().__init__()
        self.in_main = False
        self.in_title = False
        self.in_article = False
        self.body_depth = 0
        self.title = []
        self.text = []
        self.feed(source)

    def handle_starttag(self, tag, attrs):
        if tag == "main":
            self.in_main = True
        if self.in_main and tag == "h1":
            self.in_title = True
        if self.in_main and tag == "article":
            self.in_article = True
        if self.in_article and tag in {"p", "li", "td", "blockquote"}:
            self.body_depth += 1

    def handle_endtag(self, tag):
        if tag == "main":
            self.in_main = False
        if self.in_article and tag in {"p", "li", "td", "blockquote"}:
            self.body_depth -= 1
        if tag == "article":
            self.in_article = False
        if tag == "h1":
            self.in_title = False

    def handle_data(self, data):
        if self.in_article and self.body_depth > 0:
            self.text.append(data.strip())
        if self.in_title:
            self.title.append(data.strip())


def title_key(title):
    title = title.casefold().removeprefix("gig: ").removesuffix(" (quest)")
    return re.sub(r"[^a-z0-9]", "", title)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("chapters", type=Path)
    parser.add_argument("wiki", type=Path)
    parser.add_argument("index", type=Path)
    parser.add_argument("scenes", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--zero-report", type=Path)
    parser.add_argument("--batches", type=Path)
    parser.add_argument("--missing", type=Path)
    args = parser.parse_args()

    codes_by_title = defaultdict(set)
    for entry in json.loads(args.wiki.read_text(encoding="utf-8")):
        for baseid in entry.get("infobox", {}).get("baseid", "").splitlines():
            if code := quest_code(baseid.strip()):
                codes_by_title[title_key(entry["title"])].add(code)

    count = Counter()
    groups_by_code = defaultdict(list)
    for group in json.loads(args.index.read_text(encoding="utf-8")):
        count[group["quest_id"]] += 1
        if not any("[db_db]" in caption for option in group["choice_group"]
                   for caption in option["text_en"]):
            groups_by_code[group["quest_id"]].append(group)
        for entry in group["wiki_references"]:
            if group["quest_id"]:
                codes_by_title[title_key(entry["title"])].add(group["quest_id"])

    paths = defaultdict(list)
    for scene in sorted(args.scenes.rglob("*.scene")):
        relative = scene.relative_to(args.scenes)
        for part in reversed(relative.parts):
            if code := quest_code(part):
                paths[code].append(relative.as_posix())
                break

    rows = []
    for file in sorted(args.chapters.glob("*.html")):
        chapter = Chapter(file.read_text(encoding="utf-8"))
        name = " ".join(chapter.title)
        codes = codes_by_title.get(title_key(name), set()) | set(SHARED.get(file.stem, ()))
        matches = sorted({word.lower() for word in GAIN.findall(" ".join(chapter.text))})
        rows.append({
            "chapter": file.stem,
            "title": name,
            "keywords": matches,
            "quest_codes": [{
                "id": code, "indexed_groups": count[code],
                "scene_files_if_zero": paths[code] if not count[code] else [],
            } for code in sorted(codes)],
        })
    args.output.write_text(json.dumps(rows, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"{len(rows)} capítulos, {sum(bool(r['keywords']) for r in rows)} passam pelo filtro")
    print(f"{sum(not r['quest_codes'] for r in rows)} capítulos sem vínculo de ID confirmado")
    zero = {c["id"] for r in rows for c in r["quest_codes"] if not c["indexed_groups"]}
    print(f"{len(zero)} códigos vinculados sem grupo no índice")

    if args.batches:
        eligible = []
        for row in rows:
            groups = [group for code in row["quest_codes"]
                      for group in groups_by_code[code["id"]]]
            if row["keywords"] and groups:
                eligible.append({
                    **row,
                    "chapter_file": str((args.chapters / (row["chapter"] + ".html")).resolve()),
                    "choice_groups": groups,
                })
        batches = [
            {"batch_number": i // 15 + 1,
             "missions_count": len(eligible[i:i + 15]),
             "missions": eligible[i:i + 15]}
            for i in range(0, len(eligible), 15)
        ]
        args.batches.write_text(json.dumps(batches, ensure_ascii=False, indent=2) + "\n",
                                encoding="utf-8")
        print(f"{len(eligible)} capítulos preparados em {len(batches)} lotes")
    if args.missing:
        missing = [
            {**row, "status": "zero_nodes" if row["quest_codes"] else "quest_id_unconfirmed"}
            for row in rows
            if not any(code["indexed_groups"] for code in row["quest_codes"])
        ]
        args.missing.write_text(json.dumps(missing, ensure_ascii=False, indent=2) + "\n",
                                 encoding="utf-8")

    if args.zero_report:
        report = ["# Códigos de missão sem grupos no índice", "",
                  "Um código com cenas já extraídas não precisa de nova extração.",
                  "A contagem se refere a nós com pelo menos duas opções.", ""]
        for code in sorted(zero):
            titles = ", ".join(r["title"] for r in rows
                               if any(c["id"] == code for c in r["quest_codes"]))
            report.extend((f"## {code} — {titles}", ""))
            if paths[code]:
                report.extend(f"- `{scene}`" for scene in paths[code])
            else:
                report.append("Nenhum caminho confirmado nos arquivos locais.")
            report.append("")
        report.extend(("## Capítulos sem código confirmado", ""))
        report.extend(f"- {r['title']} (`{r['chapter']}`)" for r in rows if not r["quest_codes"])
        report.extend(("", "## Comando para extrair um recurso confirmado", "",
                       "Use `--hash` com o hash do caminho exato. Os comandos abaixo são para conferir a extração já feita.", "", "```bash"))
        for code in sorted(zero):
            for scene in paths[code]:
                archive = ("ep1/ep1_2_gamedata.archive" if scene.startswith("ep1/")
                           else "content/basegame_4_gamedata.archive")
                # REDengine depot paths are hashed using lowercase backslashes.
                hashed = 14695981039346656037
                for byte in scene.lower().replace("/", chr(92)).encode():
                    hashed = ((hashed ^ byte) * 1099511628211) & 0xffffffffffffffff
                report.append(
                    'WolvenKit.CLI unbundle "$GAME/archive/pc/' + archive
                    + '" -o "$EXPORT" --hash ' + str(hashed) + ' # ' + shlex.quote(scene)
                )
        report.append("```")
        args.zero_report.write_text("\n".join(report) + "\n", encoding="utf-8")



if __name__ == "__main__":
    main()

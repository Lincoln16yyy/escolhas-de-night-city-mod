#!/usr/bin/env python3
"""Check exact dialogue rules and conflicting recommendations in extracted nodes."""
import argparse
import ast
import json
import re
import zlib
from collections import defaultdict
from functools import lru_cache
from itertools import product
from pathlib import Path

STRING = r'"(?:\\.|[^"\\])*"'
CASE = re.compile(rf'^\s*case\s+({STRING})\s*:\s*$')
RETURN = re.compile(rf'(?:if\s+(.+?)\s*\{{\s*)?return\s+({STRING});', re.DOTALL)
TOKEN = re.compile(rf'HasChoice\(choices,\s*({STRING})\)|&&|\|\||[!()]|\s+')
FUNCTION = re.compile(r'^private func (\w+)\(')
CAPTION_ID_GUARD = r"HasChoice\(choices, (\d+)ul\)"
CAPTION_ID_TERM = CAPTION_ID_GUARD.replace("(\\d+)", "(?:\\d+)")
CAPTION_ID_RULE = re.compile(
    rf'case (\d+)ul:\s+if ({CAPTION_ID_TERM}(?:\s*\|\|\s*{CAPTION_ID_TERM})*) \{{\s+'
    rf'return ({STRING});\s+\}}\s+break;'
)


@lru_cache(maxsize=None)
def parse_guard(condition):
    parts = []
    end = 0
    for match in TOKEN.finditer(condition):
        if match.start() != end:
            raise ValueError(f"Guarda não reconhecida: {condition}")
        end = match.end()
        token = match.group()
        if match[1]:
            parts.append(repr(json.loads(match[1])))
        elif not token.isspace():
            parts.append({"!": "not", "&&": "and", "||": "or"}.get(token, token))
    if end != len(condition):
        raise ValueError(f"Guarda não reconhecida: {condition}")
    return ast.parse(" ".join(parts), mode="eval").body


def guard_holds(condition, offered):
    if not condition:
        return True

    def evaluate(node):
        if isinstance(node, ast.Constant) and isinstance(node.value, str):
            return node.value in offered
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.Not):
            return not evaluate(node.operand)
        if isinstance(node, ast.BoolOp):
            values = (evaluate(value) for value in node.values)
            return all(values) if isinstance(node.op, ast.And) else any(values)
        raise ValueError(f"Guarda não reconhecida: {condition}")

    return evaluate(parse_guard(condition))


def hints(path):
    lines = path.read_text(encoding="utf-8").splitlines()
    index = 0
    function = ""
    while index < len(lines):
        if match := FUNCTION.match(lines[index]):
            function = match[1]
        if not CASE.match(lines[index]):
            index += 1
            continue
        start = index + 1
        captions = []
        while index < len(lines) and (match := CASE.match(lines[index])):
            captions.append(json.loads(match[1]))
            index += 1
        body = []
        while index < len(lines):
            line = lines[index].strip()
            if CASE.match(lines[index]) or line == "}" and lines[index].startswith("  }"):
                break
            body.append(line)
            index += 1
            if line == "break;":
                break
        for match in RETURN.finditer("\n".join(body)):
            condition = " ".join((match[1] or "").splitlines())
            yield function, captions, condition, json.loads(match[2]), start


def scene_key(path):
    return re.sub(r"/versions/[^/]+/", "/", path)


def caption_id_rules(path, captions):
    """Resolve caption IDs from the local extracts for the normal guard audit."""
    lines = path.read_text(encoding="utf-8")
    by_id = defaultdict(set)
    for caption in captions:
        raw = caption.encode("utf-8")
        by_id[zlib.crc32(raw) | ((len(raw) & 255) << 32)].add(caption)

    def resolve(caption_id):
        values = by_id[int(caption_id)]
        if len(values) != 1:
            raise ValueError(f"ID ausente ou ambíguo: {caption_id}")
        return next(iter(values))

    for name in ("EDNC_KeepUniqueItem", "EDNC_StoryDecisionById"):
        function = re.search(rf"^private func {name}\([^\n]+\n(.*?)^}}", lines,
                             re.MULTILINE | re.DOTALL)
        if not function:
            continue
        body = function[1]
        rules = list(CAPTION_ID_RULE.finditer(body))
        if not rules or len(rules) != len(re.findall(r"^\s*case\b", body, re.MULTILINE)):
            raise ValueError(f"Regra de opção por ID inválida em {name}")
        for rule in rules:
            option = resolve(rule[1])
            condition = re.sub(CAPTION_ID_GUARD,
                               lambda match: f"HasChoice(choices, {json.dumps(resolve(match[1]))})",
                               rule[2])
            line = lines.count("\n", 0, function.start(1) + rule.start()) + 1
            yield (name, [option], condition, json.loads(rule[3]), line)


@lru_cache(maxsize=None)
def guard_captions(condition):
    if not condition:
        return frozenset()
    return frozenset(node.value for node in ast.walk(parse_guard(condition))
                     if isinstance(node, ast.Constant))


def possible_offers(required, optional, relevant):
    """Enumerate only conditional options that can affect the given rules."""
    variable = [option & relevant for option in optional if option & relevant]
    for enabled in product((False, True), repeat=len(variable)):
        yield required.union(*(option for option, visible in zip(variable, enabled) if visible))


def index(path):
    """Keep each asset variant separate until after testing its guard."""
    nodes = defaultdict(list)
    menus = []
    for group in json.loads(path.read_text(encoding="utf-8")):
        where = (scene_key(group["scene_file"]), group["node_id"])
        for locale in ("text_en", "text_ptbr"):
            options = [set(option[locale]) for option in group["choice_group"]]
            offered = set().union(*options)
            required = set().union(*(texts for texts, option in zip(options, group["choice_group"])
                                     if not option.get("conditional", False)))
            optional = [texts for texts, option in zip(options, group["choice_group"])
                        if option.get("conditional", False)]
            menus.append((where, locale, options, offered, required, optional))
            for text in offered:
                nodes[text].append((where, required, optional))
    return nodes, menus


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--hints", default="r6/scripts/EscolhasDeNightCity/DialogueHints.reds")
    parser.add_argument("--index", default="cyberpunk_choice_groups.json")
    parser.add_argument("--ambiguous", type=int, default=2, help="mínimo de arquivos para listar")
    parser.add_argument("--exclusoes", default="tools/exclusoes-de-menu.json",
                        help="opções declaradas como nunca oferecidas juntas")
    args = parser.parse_args()

    by_text, menus = index(Path(args.index))
    exclusive = defaultdict(list)
    for group in json.loads(Path(args.exclusoes).read_text(encoding="utf-8"))["grupos"]:
        exclusive[(scene_key(group["scene"]), group["node"])].append(frozenset(group["opcoes"]))
    total = matched = shared = leaks = inactive = conditional = 0
    explained = set()
    report = []
    recommendations = defaultdict(list)
    hint_path = Path(args.hints)
    rules = [*hints(hint_path), *caption_id_rules(hint_path, by_text)]
    for function, captions, condition, hint, line in rules:
        if not hint:
            continue
        for caption in captions:
            total += 1
            if function in {"DialogueRecommendation", "EDNC_KeepUniqueItem"}:
                recommendations[caption].append(condition)
            places = by_text.get(caption, [])
            files = {scene for (scene, _), _, _ in places}
            if files:
                matched += 1
            relevant = guard_captions(condition) | {caption}
            hits = set()
            full_hits = set()
            for where, required, optional in places:
                if guard_holds(condition, required.union(*optional)):
                    full_hits.add(where)
                if any(caption in offered and guard_holds(condition, offered)
                       for offered in possible_offers(required, optional, relevant)):
                    hits.add(where)
            if hits and not full_hits:
                conditional += 1
                print(f"[CONDICIONAL] linha {line} {caption}")
            count = len({scene for scene, _ in hits})
            if places and not hits:
                inactive += 1
            if len(files) >= args.ambiguous:
                shared += 1
                leaks += count >= args.ambiguous
            if len(files) >= args.ambiguous or places and not hits:
                report.append((count, len(files), caption, condition, hint, line, sorted(hits)))

    for count, candidates, caption, condition, hint, line, places in sorted(report, reverse=True):
        flag = "VAZA" if count >= args.ambiguous else ("MORTA" if count == 0 else "ok")
        print(f"[{flag}] {count} cena(s) passam pela guarda de {candidates}  {caption}")
        print(f"     linha {line} -> {hint!r}")
        if condition:
            print(f"     guarda: {condition}")
        for scene, node in places[:4]:
            print(f"     {scene} #{node}")

    conflicts = set()
    for (scene, node), locale, options, all_captions, required, optional in menus:
        active_rules = {caption: recommendations[caption] for caption in all_captions
                        if caption in recommendations}
        if sum(bool(option & active_rules.keys()) for option in options) < 2:
            continue
        relevant = set(active_rules)
        relevant.update(text for conditions in active_rules.values() for condition in conditions
                        for text in guard_captions(condition))
        for offered in possible_offers(required, optional, relevant):
            marks = [
                tuple(sorted(caption for caption in option & offered if any(
                    guard_holds(condition, offered) for condition in active_rules.get(caption, ())
                )))
                for option in options
            ]
            marked_options = tuple(mark for mark in marks if mark)
            if len(marked_options) > 1:
                shown = frozenset(text for mark in marked_options for text in mark)
                declared = exclusive.get((scene, node), ())
                if any(shown <= group for group in declared):
                    explained.add((scene, node, locale, marked_options))
                    continue
                conflicts.add((scene, node, locale, marked_options))
    for scene, node, locale, options in sorted(conflicts):
        print(f"[CONFLITO POTENCIAL] {scene} #{node} {locale}: {options!r}")

    print(f"\ncaptions: {total} | achadas no índice: {matched} | ambíguas: {shared} "
          f"| vazando: {leaks} | inativas no índice: {inactive} | possíveis só com opções condicionais ocultas: {conditional} "
          f"| conflitos potenciais: {len(conflicts)} | conflitos descartados por exclusão declarada: {len(explained)}")


if __name__ == "__main__":
    main()

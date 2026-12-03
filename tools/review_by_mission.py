#!/usr/bin/env python3
"""Mark pending groups whose mission was already reviewed with a closing verdict.

The verdict is read from the mission tables in ``COBERTURA.md``. A group is
marked only when its scene or contact path points at a single mission and that
mission carries one of the closing verdicts listed in ``CRITERIO.md``:

- convergência (same reward, same payment);
- no dialogue choice with a distinct prize;
- physical action or open-world route;
- player's personal decision (story choice with no mechanical prize).

The group stays in ``pendentes.csv`` so the count in the reports keeps the
identity ``REVISAR = automáticas + existentes + pendentes``; only its priority
column becomes ``revisado_por_missao``. The cited verdict goes to the new
column ``veredito_missao``.
"""
import argparse
import csv
import json
from collections import Counter, defaultdict
from pathlib import Path

LABEL = "revisado_por_missao"

# Closing verdicts, most specific first. Each entry is (name, phrases).
CLOSURES = (
    ("convergência", (
        "convergem", "convergem na", "mesma recompensa", "mesmas recompensas",
        "recompensa documentada é a mesma", "recompensa do contrato é a mesma",
        "mesmo pagamento", "paga o mesmo", "mesmo desfecho",
        "mantêm o veículo como recompensa", "mesmo servidor e a mesma recompensa",
        "mesma recompensa documentada", "recompensa documentada é a mesma",
    )),
    ("sem escolha de diálogo", (
        "sem bifurcação de diálogo", "sem escolhas de diálogo",
        "sem escolha de diálogo", "sem nó de diálogo", "não há nó de diálogo",
        "ocorre diretamente no menu", "decorre do lifepath",
    )),
    ("ação física", (
        "ação física", "ação de rota", "ação de embarque", "ações que concluem",
        "objetivos no local", "ação de objetivo",
    )),
    ("decisão do jogador", (
        "preferência do jogador", "escolha de história",
    )),
)

TABLE_HEADERS = {"missão", "missao", "grupo", "grupos", "arquivo", "origem", "#"}


def escape(value):
    return str(value).replace("|", "\\|").replace("\n", " ")


def table_verdicts(path):
    """Collect mission titles and verdict cells from the Markdown tables."""
    verdicts = defaultdict(list)
    with path.open(encoding="utf-8") as stream:
        for line in stream:
            line = line.strip()
            if not line.startswith("|") or not line.endswith("|"):
                continue
            cells = [cell.strip() for cell in line.strip("|").split("|")]
            if len(cells) != 2:
                continue
            title, text = cells
            if not title or not text or set(title) <= set("-: "):
                continue
            if title.lower() in TABLE_HEADERS:
                continue
            if text not in verdicts[title]:
                verdicts[title].append(text)
    return verdicts


def normalize(title):
    """Ignore case, accents and apostrophe shape when matching titles."""
    text = title.replace("’", "'").replace("‘", "'")
    return text.casefold().strip()


def closing(verdicts):
    """Return the first closing verdict and its type, if any."""
    for name, phrases in CLOSURES:
        for text in verdicts:
            lowered = text.lower()
            if any(phrase in lowered for phrase in phrases):
                return name, text
    return None, None


def mission_codes(path):
    entries = json.loads(path.read_text(encoding="utf-8"))
    titles = defaultdict(set)
    for entry in entries:
        for code in entry.get("quest_codes", []):
            titles[code["id"]].add(entry["title"])
    unique = {code: next(iter(names)) for code, names in titles.items() if len(names) == 1}
    ambiguous = {code: sorted(names) for code, names in titles.items() if len(names) > 1}
    return unique, ambiguous


def batch_missions(path):
    """Exact scene/node mission from the triage batches, when unique."""
    missions = defaultdict(set)
    for batch in json.loads(path.read_text(encoding="utf-8")):
        for mission in batch.get("missions", []):
            for group in mission.get("choice_groups", []):
                key = (group["scene_file"], str(group["node_id"]))
                missions[key].add(mission["title"])
    return missions


def locate(row, unique, ambiguous, batches):
    """Find the single mission of a group, or explain why it cannot be decided."""
    key = (row["arquivo"], str(row["grupo"]))
    known = batches.get(key, set())
    if len(known) == 1:
        return next(iter(known)), "lote", 3
    blob = row["arquivo"] + " " + row["grupo"]
    hits = [(code, title) for code, title in unique.items() if code in blob]
    if hits:
        code, title = max(hits, key=lambda item: len(item[0]))
        return title, f"código {code}", 2
    if len(known) > 1:
        return None, "lote de triagem aponta mais de uma missão: " + \
            ", ".join(sorted(known)), 0
    shared = sorted({code for code in ambiguous if code in blob})
    if shared:
        return None, "código de missão ambíguo: " + ", ".join(
            f"{code} ({len(ambiguous[code])} títulos)" for code in shared), 0
    return None, "missão não identificada no caminho", 0


def inventory_totals(path):
    """Read the generated totals row of INVENTARIO.md."""
    inside = False
    with path.open(encoding="utf-8") as stream:
        for line in stream:
            if "<!-- estado:inicio -->" in line:
                inside = True
                continue
            if "<!-- estado:fim -->" in line:
                break
            if not inside or not line.startswith("| Total |"):
                continue
            cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
            return {label: int(value) for label, value in zip(INVENTARIO_HEADER, cells[1:])}
    raise SystemExit(f"{path}: tabela de estado ausente")


INVENTARIO_HEADER = ("LIVRE", "COSMÉTICO", "DESCARTADO", "REVISAR", "Total")


def aggregate_check(state, inventory):
    """Cross the aggregate reports: totals must agree before marking groups."""
    total = sum(state["classes"].values())
    assert sum(inventory[label] for label in INVENTARIO_HEADER[:-1]) == total, \
        "INVENTARIO.md e estado divergem"
    for label in INVENTARIO_HEADER[:-1]:
        assert inventory[label] == state["classes"][label], \
            f"INVENTARIO.md: {label} diverge do estado"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("--missions", type=Path, default=Path("../triagem-missoes.json"))
    parser.add_argument("--coverage", type=Path, default=Path("COBERTURA.md"))
    parser.add_argument("--inventory", type=Path, default=Path("INVENTARIO.md"))
    parser.add_argument("--batches", type=Path, default=Path("../lotes_para_julgar.json"))
    parser.add_argument("--sample", type=int, default=25)
    args = parser.parse_args()

    state_path = args.report / "estado.json"
    pending_path = args.report / "pendentes.csv"
    state = json.loads(state_path.read_text(encoding="utf-8"))
    rows = list(csv.DictReader(pending_path.open(encoding="utf-8")))
    aggregate_check(state, inventory_totals(args.inventory))

    verdicts = {normalize(title): (title, texts)
                for title, texts in table_verdicts(args.coverage).items()}
    unique, ambiguous = mission_codes(args.missions)
    order = sorted(unique, key=len, reverse=True)
    unique = {code: unique[code] for code in order}
    batches = batch_missions(args.batches)

    counts = Counter()
    sources = Counter()
    original = Counter()
    by_mission = Counter()
    skipped = Counter()
    sample = []
    for row in rows:
        # Restore the original priority so a rerun recomputes instead of stacking.
        base = row.get("prioridade_original") or row.get("prioridade") or "3"
        row["prioridade"] = base
        row["veredito_missao"] = ""
        title, why, evidence = locate(row, unique, ambiguous, batches)
        if not title:
            skipped[why.split(":")[0]] += 1
            if len(sample) < args.sample and row.get("prioridade") in ("1", "2"):
                sample.append({"motivo": why, "arquivo": row["arquivo"],
                               "grupo": row["grupo"], "prioridade": row["prioridade"]})
            continue
        found = verdicts.get(normalize(title))
        if not found:
            skipped["missão ausente das tabelas do COBERTURA.md"] += 1
            continue
        title, texts = found
        kind, text = closing(texts)
        if not kind:
            skipped["missão sem veredito de fechamento"] += 1
            continue
        original[row["prioridade"]] += 1
        row["prioridade_original"] = row["prioridade"]
        row["prioridade"] = LABEL
        row["veredito_missao"] = f"{title}: {text}"
        counts[kind] += 1
        by_mission[title] += 1
        sources[why.split(" ")[0] if why.startswith("lote") else "código"] += 1

    columns = list(rows[0]) if rows else ["tipo", "arquivo", "grupo", "prioridade",
                                         "motivo", "ids_das_opcoes"]
    for name in ("prioridade_original", "veredito_missao"):
        if name not in columns:
            columns.append(name)
    with pending_path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=columns, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)

    priorities = Counter(row["prioridade"] for row in rows)
    assert priorities.get(LABEL, 0) == sum(counts.values())
    report = {
        "marcados": sum(counts.values()),
        "por_veredito": dict(sorted(counts.items())),
        "por_evidencia": dict(sorted(sources.items())),
        "prioridade_original": dict(sorted(original.items())),
        "por_prioridade": {**{key: priorities.get(key, 0) for key in ("1", "2", "3")},
                           LABEL: priorities.get(LABEL, 0)},
        "missoes": [{"missao": title, "grupos": count}
                    for title, count in sorted(by_mission.items(),
                                               key=lambda item: (-item[1], item[0]))],
        "ignorados": dict(sorted(skipped.items())),
        "amostra_ignorados": sample,
        "grupos_totais": len(rows),
    }
    (args.report / "revisao-por-missao.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    state["revisado_por_missao"] = report["marcados"]
    state["por_prioridade"] = report["por_prioridade"]
    state_path.write_text(json.dumps(state, ensure_ascii=False, indent=2) + "\n",
                          encoding="utf-8")
    assert state["classes"]["REVISAR"] == (state["automaticas"]
                                          + state["regras_existentes"]
                                          + state["pendentes"])
    print(json.dumps({key: report[key] for key in
                      ("marcados", "por_veredito", "por_prioridade", "ignorados")},
                     ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()

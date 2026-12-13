#!/usr/bin/env python3
"""Move explicitly reviewed no-consequence groups out of the active queue.

The bulk mode only consumes explicit ``sem_consequencia`` family results or
``sem consequência`` mission verdicts. Each record is protected by a hash of
its choice and reachable branch; a changed graph returns it to review.
"""
import argparse
import csv
import json
import os
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))
import analyze_choice as A
from discarded import by_key, fingerprint, key, load, save


def get_scene(scene, work):
    path = work / "wkit-raw" / scene
    return path if path.is_file() else None


def find_scene(scene, work):
    """Find a scene file under the data root, primary source first.

    Fallback sources keep the same relative layout as wkit-raw (for example
    wkit-json/<scene>), or hold flat *.scene.json files (for example
    wkit-clampdown/verified/<basename>). None means the scene was not
    extracted anywhere.
    """
    path = get_scene(scene, work)
    if path is not None:
        return path
    for source in ("wkit-json",):
        path = work / source / scene
        if path.is_file():
            return path
    scene = str(scene).replace("\\", "/")
    name = Path(scene).name
    for source in ("wkit-clampdown/verified", "wkit-verify"):
        path = work / source / name
        if path.is_file():
            return path
        path = work / source / scene
        if path.is_file():
            return path
    return None


def review_category(verdict, keys):
    text = (verdict or "").casefold()
    matches = [item for item in keys if item.casefold() in text]
    return max(matches, key=len) if matches else None


def update_review(rows, removed):
    review_path = ROOT / "revisao-por-missao.json"
    if not review_path.exists():
        return
    report = json.loads(review_path.read_text(encoding="utf-8"))
    pending_counts = Counter(row["prioridade"] for row in rows)
    report["grupos_totais"] = len(rows)
    report["por_prioridade"] = {k: pending_counts.get(k, 0) for k in ("1", "2", "3")}
    report["por_prioridade"]["revisado_por_missao"] = pending_counts.get("revisado_por_missao", 0)
    report["marcados"] = pending_counts.get("revisado_por_missao", 0)
    report["prioridade_original"] = dict(sorted(Counter(
        row.get("prioridade_original") or row["prioridade"] for row in rows
    ).items()))
    old_categories = report.get("por_veredito", {})
    old_evidence = report.get("por_evidencia", {})
    categories = Counter()
    evidence = Counter()
    missions = Counter()
    for row in rows:
        if row["prioridade"] != "revisado_por_missao":
            continue
        verdict = row.get("veredito_missao", "")
        category = review_category(verdict, [name for name in old_categories if len(name) > 3])
        categories[category or "outro veredito"] += 1
        source = review_category(verdict, old_evidence)
        evidence[source or "outro"] += 1
        for item in report.get("missoes", []):
            if item["missao"] in verdict:
                missions[item["missao"]] += 1
                break
    report["por_veredito"] = dict(sorted(categories.items()))
    report["por_evidencia"] = dict(sorted(evidence.items()))
    report["missoes"] = [{"missao": name, "grupos": n}
                         for name, n in sorted(missions.items(), key=lambda item: (-item[1], item[0]))]
    review_path.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n",
                           encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed-explicit", action="store_true",
                        help="consume explicit no-consequence verdicts (scene groups only)")
    parser.add_argument("--review-candidates", action="store_true",
                        help="record the current scanner candidates after manual review")
    parser.add_argument("--dry-run", action="store_true",
                        help="hash and count eligible rows without changing files")
    parser.add_argument("--scene", help="single scene relative to wkit-raw (alternate extracted sources as fallback)")
    parser.add_argument("--group", help="single group ID")
    parser.add_argument("--reason", help="short evidence for a manually reviewed discard")
    parser.add_argument("--work", type=Path, default=Path(os.environ.get(
        "EDNC_DATA_ROOT", ROOT.parent / "Documents/Codex/2026-11-29/eu-p/work")))
    args = parser.parse_args()
    modes = sum((args.seed_explicit, args.review_candidates, bool(args.scene)))
    if modes != 1 or (args.scene and not (args.group and args.reason)):
        parser.error("use --seed-explicit, --review-candidates, or specify --scene, --group and --reason")

    pending_path = ROOT / "pendentes.csv"
    with pending_path.open(encoding="utf-8") as stream:
        original = [{key: value for key, value in row.items() if key is not None}
                    for row in csv.DictReader(stream)]
    reviewed = {}
    if args.review_candidates:
        cache = ROOT / "tools/.cache/candidatos-auto.json"
        reviewed = {(item["arquivo"], str(item["grupo"])): item
                    for item in json.loads(cache.read_text(encoding="utf-8"))}
    targets = [row for row in original if (
        row["tipo"] == "cena" and (
            row.get("resultado_familia") == "sem_consequencia"
            or "sem consequência" in row.get("veredito_missao", "").casefold()
            or "sem_consequencia" in row.get("veredito_missao", "").casefold()
        ) if args.seed_explicit else
        (row["tipo"] == "cena" and (row["arquivo"], row["grupo"]) in reviewed)
        if args.review_candidates else
        row["tipo"] == "cena" and row["arquivo"] == args.scene and row["grupo"] == str(args.group))]
    if not targets:
        raise SystemExit("nenhum grupo elegível encontrado na fila")

    ledger = load()
    existing = by_key(ledger)
    nodes_by_scene = {}
    additions, removed_keys = [], set()
    timestamp = datetime.now(timezone.utc).isoformat(timespec="seconds")
    for row in targets:
        scene_path = find_scene(row["arquivo"], args.work)
        if not scene_path:
            print("mantido: cena ausente", row["arquivo"], file=sys.stderr)
            continue
        if scene_path not in nodes_by_scene:
            nodes_by_scene[scene_path] = A.load(str(scene_path))
        graph_hash = fingerprint(nodes_by_scene[scene_path], int(row["grupo"]))
        if not graph_hash:
            print("mantido: grupo ausente no grafo", row["arquivo"], row["grupo"], file=sys.stderr)
            continue
        item_key = key(row["tipo"], row["arquivo"], row["grupo"])
        old = existing.get(item_key)
        candidate = reviewed.get((row["arquivo"], row["grupo"]))
        reason = (("veredito explícito resultado_familia=sem_consequencia"
                   if row.get("resultado_familia") == "sem_consequencia"
                   else "veredito explícito de missão: " + row.get("veredito_missao", "").strip())
                  if args.seed_explicit
                  else ("revisão manual do scanner: fala '" + candidate["opcao_en"]
                        + "'; efeito exclusivo registrado: " + ", ".join(candidate.get("fatos", []))
                        + "; a verificação do ramo até a próxima escolha não confirmou perda de rota, falha, combate ou recompensa única."
                        if args.review_candidates else args.reason.strip()))
        if old and old.get("hash_do_grafo") == graph_hash:
            removed_keys.add(item_key)
            continue
        additions.append({"tipo": row["tipo"], "arquivo": row["arquivo"],
                          "grupo": str(row["grupo"]), "motivo": reason,
                          "hash_do_grafo": graph_hash, "registrado_em": timestamp,
                          "linha_fila": row})
        removed_keys.add(item_key)

    removed = [row for row in original if key(row["tipo"], row["arquivo"], row["grupo"])
               in removed_keys]
    if args.dry_run:
        print(f"would discard: {len(removed)} | no graph hash: {len(targets) - len(removed)}")
        return
    if not removed:
        raise SystemExit("nenhum hash pôde ser confirmado; fila sem alterações")
    kept = [row for row in original if key(row["tipo"], row["arquivo"], row["grupo"])
            not in removed_keys]
    ledger["groups"] = [item for item in ledger["groups"]
                        if key(item.get("tipo", "cena"), item["arquivo"], item["grupo"])
                        not in removed_keys] + additions
    save(ledger)
    with pending_path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(original[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(kept)

    state_path = ROOT / "estado.json"
    state = json.loads(state_path.read_text(encoding="utf-8"))
    for row in removed:
        kind = row["tipo"]
        state["classes"]["REVISAR"] -= 1
        state["classes"]["DESCARTADO"] += 1
        state["por_tipo"][kind]["REVISAR"] -= 1
        state["por_tipo"][kind]["DESCARTADO"] += 1
        state["pendentes"] -= 1
        priority = row["prioridade"]
        state["por_prioridade"][priority] = state["por_prioridade"].get(priority, 0) - 1
        if priority == "revisado_por_missao":
            state["revisado_por_missao"] -= 1
    state["revisado_por_missao"] = sum(
        1 for row in kept if row["prioridade"] == "revisado_por_missao")
    state["descartadas_da_fila"] = state.get("descartadas_da_fila", 0) + len(removed)
    state_path.write_text(json.dumps(state, ensure_ascii=False, indent=2) + "\n",
                          encoding="utf-8")
    update_review(kept, removed)
    docs = ["RELATORIO.md", "COBERTURA.md", "FILA-DE-COBERTURA.md", "INVENTARIO.md",
            "ISSUE-ACOMPANHAMENTO.md", "README.md"]
    import subprocess
    subprocess.run([sys.executable, "tools/render_status.py", "estado.json", *docs],
                   cwd=ROOT, check=True)
    subprocess.run([sys.executable, "tools/render_status.py", "estado.json", *docs, "--check"],
                   cwd=ROOT, check=True)
    print(f"descartados confirmados: {len(removed)} | pendentes: {len(kept)}")


if __name__ == "__main__":
    main()

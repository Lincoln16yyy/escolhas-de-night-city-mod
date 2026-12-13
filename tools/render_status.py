#!/usr/bin/env python3
"""Refresh the generated coverage and audit blocks in the Markdown reports."""
import argparse
import csv
import json
import re
from pathlib import Path

MARKER = re.compile(r"<!-- estado:inicio -->.*?<!-- estado:fim -->", re.S)
PENDING = re.compile(r"<!-- pendentes:inicio -->.*?<!-- pendentes:fim -->", re.S)
AUDIT = re.compile(r"<!-- descartado:inicio -->.*?<!-- descartado:fim -->", re.S)
SMS = re.compile(r"<!-- sms:inicio -->.*?<!-- sms:fim -->", re.S)
PRIORITY = re.compile(r"<!-- prioridades:inicio -->.*?<!-- prioridades:fim -->", re.S)
README = re.compile(r"<!-- pendencia:inicio -->.*?<!-- pendencia:fim -->", re.S)


def escape(value):
    return str(value).replace("|", "\\|").replace("\n", " ")


def render(state):
    classes = state["classes"]
    lines = [
        "<!-- estado:inicio -->",
        "| Origem | " + " | ".join(classes) + " | Total |",
        "| --- " + "| ---: " * (len(classes) + 1) + "|",
    ]
    for kind, counts in [*state["por_tipo"].items(), ("Total", classes)]:
        lines.append(f"| {kind} | " + " | ".join(str(counts[label]) for label in classes)
                     + f" | {sum(counts.values())} |")
    lines += [
        "",
        f"Grupos com nova dica automática: **{state['automaticas']}**.",
        "Grupos com regra existente identificada: "
        f"**{state.get('regras_existentes_total', state['regras_existentes'])}**"
        + (f" ({state['regras_existentes']} em REVISAR)."
           if state.get('regras_existentes_total', state['regras_existentes'])
           != state['regras_existentes'] else "."),
        f"Grupos em `pendentes.csv`: **{state['pendentes']}**.",
        f"Grupos descartados persistentemente após revisão: **{state.get('descartadas_da_fila', 0)}**.",
    ]
    if "revisado_por_missao" in state:
        lines.append("Grupos com veredito de missão (sem prioridade): "
                     f"**{state['revisado_por_missao']}**.")
    if all(key in state for key in ("automaticas", "regras_existentes", "pendentes")):
        checked = state["automaticas"] + state["regras_existentes"] + state["pendentes"]
        lines.append(
            f"Conferência: **{classes['REVISAR']} = {state['automaticas']} + "
            f"{state['regras_existentes']} + {state['pendentes']}**"
            + (" (fecha)." if checked == classes["REVISAR"] else " (não fecha)."))
    lines += [
        "<!-- estado:fim -->",
    ]
    return "\n".join(lines)


def render_pending(path, size=100):
    with path.open(encoding="utf-8") as stream:
        rows = list(csv.DictReader(stream))
    lines = [
        "<!-- pendentes:inicio -->",
        f"Primeiros **{min(size, len(rows))}** de **{len(rows)}** grupos, do maior para o "
        "menor risco: primeiro recompensa, item ou fato lido; depois diário; por último "
        "continuação ou evidência incompleta.",
        "",
        "| # | Prioridade | Origem | Arquivo / grupo | Motivo |",
        "| ---: | ---: | --- | --- | --- |",
    ]
    for index, row in enumerate(rows[:size], 1):
        where = f"{Path(row['arquivo']).name} · `{row['grupo']}`"
        lines.append(f"| {index} | {row['prioridade']} | {row['tipo']} | "
                     f"{escape(where)} | {escape(row['motivo'])} |")
    lines.append("<!-- pendentes:fim -->")
    return "\n".join(lines)


def render_audit(audit):
    rules = audit["regras_existentes"]
    missions = audit["missoes"]
    empty = audit["sem_alcance"]
    lines = [
        "<!-- descartado:inicio -->",
        "### Regras existentes",
        "",
        f"- Grupos com regra existente: **{rules['total']}**.",
        f"- Grupos com regra existente em DESCARTADO: **{rules['em_descartado']}**.",
        f"- Grupos com regra existente ausentes da classificação: **{rules['ausentes']}**.",
        "",
        "### Missões do catálogo",
        "",
        f"- Missões na lista de 286 itens: **{missions['total']}**.",
        f"- Missões com pelo menos um grupo mapeado: **{missions['com_grupos']}**.",
        f"- Missões sem grupo de escolha mapeado: **{missions['sem_grupos']}**.",
        f"- Missões com todos os grupos mapeados em DESCARTADO: "
        f"**{missions['todas_descartadas']}**.",
        "",
        "### Amostra de grupos sem alcance",
        "",
        f"Total de grupos em `opção única ou todas as saídas vazias`: **{empty['total']}**. "
        "Razões: " + ", ".join(f"{reason} ({count})"
                               for reason, count in sorted(empty["por_razao"].items())) + ".",
        "",
        "| Origem | Arquivo / grupo | Razão | Opções |",
        "| --- | --- | --- | ---: |",
    ]
    for row in empty["amostra"]:
        where = f"{Path(row['arquivo']).name} · `{row['grupo']}`"
        lines.append(f"| {row['tipo']} | {escape(where)} | {escape(row['razao'])} | "
                     f"{row['opcoes']} |")
    lines.append("<!-- descartado:fim -->")
    return "\n".join(lines)


def render_sms(audit, state):
    groups = audit.get("grupos", [])
    total = state.get("regras_existentes_total", state["regras_existentes"])
    revisar = state["regras_existentes"]
    lines = [
        "<!-- sms:inicio -->",
        "### Reclassificação de SMS",
        "",
        f"- Grupos de SMS com dica instalada: **{audit['dicas_instaladas']}**.",
        f"- Em LIVRE antes do ajuste: **{audit.get('livre_antes', 0)}**; depois: "
        f"**{audit['livre']}**.",
        f"- Amostra de {audit['amostra']} grupos que eram REVISAR e viraram LIVRE: "
        f"**{audit['amostra_com_dica']}** com dica instalada (voltaram para REVISAR) e "
        f"**{audit['amostra_correta']}** sem dica (LIVRE pelo recorte estático).",
        f"- Regras existentes: **{total}**; em REVISAR: **{revisar}**. Grupos de "
        "SMS com dica instalada contam como regra existente, não como pendência.",
        "- Distribuição final dos grupos com dica: "
        + ", ".join(f"{label} **{count}**" for label, count in audit["classes"].items())
        + ".",
        "",
        "| Grupo | IDs das opções | Ação exclusiva | Motivo anterior | Dica | Classe final |",
        "| --- | --- | --- | --- | --- | --- |",
    ]
    for row in groups:
        options = " · ".join(row["ids_das_opcoes"])
        lines.append(f"| `{escape(row['grupo'])}` | {escape(options)} | "
                     f"{escape(row['diferenca'])} | {escape(row.get('motivo_antes', ''))} | "
                     f"{'sim' if row['dica'] else 'não'} | {row['classe_final']} |")
    lines.append("<!-- sms:fim -->")
    return "\n".join(lines)


def render_priorities(report):
    priorities = report["por_prioridade"]
    verdicts = report["por_veredito"]
    lines = [
        "<!-- prioridades:inicio -->",
        "### Pendências por prioridade",
        "",
        f"- Grupos marcados por veredito de missão: **{report['marcados']}** "
        f"(`revisado_por_missao`).",
        f"- Prioridade 1: **{priorities.get('1', 0)}**; 2: "
        f"**{priorities.get('2', 0)}**; 3: **{priorities.get('3', 0)}**; "
        f"revisado_por_missao: **{priorities.get('revisado_por_missao', 0)}**.",
        "",
        "| Veredito | Grupos |",
        "| --- | ---: |",
    ]
    for kind, count in sorted(verdicts.items(), key=lambda item: (-item[1], item[0])):
        lines.append(f"| {escape(kind)} | {count} |")
    lines += [
        "",
        "| Missão | Grupos marcados |",
        "| --- | ---: |",
    ]
    for row in report["missoes"]:
        lines.append(f"| {escape(row['missao'])} | {row['grupos']} |")
    lines += [
        "",
        "Grupos não marcados, por motivo: "
        + "; ".join(f"{escape(reason)} ({count})"
                     for reason, count in sorted(report["ignorados"].items()))
        + ".",
        "<!-- prioridades:fim -->",
    ]
    return "\n".join(lines)


def render_readme(state):
    open_groups = state["pendentes"] - state.get("revisado_por_missao", 0)
    return ("<!-- pendencia:inicio -->Sem marcação = sem consequência confirmada; "
            f"{open_groups} grupos têm diferenças técnicas não avaliadas "
            "(pendentes.csv).<!-- pendencia:fim -->")


def replace(text, pattern, block, path, check):
    updated, count = pattern.subn(lambda _: block, text)
    if count > 1:
        raise SystemExit(f"{path}: marcador repetido")
    if check and updated != text:
        raise SystemExit(f"{path}: bloco gerado desatualizado")
    return updated


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("state", type=Path)
    parser.add_argument("markdown", nargs="+", type=Path)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    state = json.loads(args.state.read_text(encoding="utf-8"))
    base = args.state.parent
    pending = base / "pendentes.csv"
    audit = base / "auditoria-descartado.json"
    sms = base / "auditoria-sms.json"
    for path in args.markdown:
        previous = path.read_text(encoding="utf-8")
        updated = replace(previous, MARKER, render(state), path, args.check)
        if pending.exists():
            updated = replace(updated, PENDING, render_pending(pending), path, args.check)
        if audit.exists():
            data = json.loads(audit.read_text(encoding="utf-8"))
            updated = replace(updated, AUDIT, render_audit(data), path, args.check)
        if sms.exists():
            data = json.loads(sms.read_text(encoding="utf-8"))
            updated = replace(updated, SMS, render_sms(data, state), path, args.check)
        review = base / "revisao-por-missao.json"
        if review.exists():
            data = json.loads(review.read_text(encoding="utf-8"))
            updated = replace(updated, PRIORITY, render_priorities(data), path, args.check)
        updated = replace(updated, README, render_readme(state), path, args.check)
        if not args.check:
            path.write_text(updated, encoding="utf-8")


if __name__ == "__main__":
    main()

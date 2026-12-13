#!/usr/bin/env python3
"""Aplica um lote de dica a partir de um candidato da varredura.

Uso:
  python3 tools/apply_lote.py --candidato 3 --en "  ·  texto" --pt "  ·  texto"
  python3 tools/apply_lote.py --scene <arquivo> --grupo N --opcao <id> \
      --guarda <id> --op-en "fala" --op-pt "fala" --gd-en "fala" --gd-pt "fala" \
      --en "  ·  texto" --pt "  ·  texto"
  Acrescente --familia ID --separar-familia quando a dica cobre só um grupo
  de uma família compartilhada.

Faz: bloco no DialogueHints.reds, entrada em automaticas.json, saída de
pendentes.csv, família para dica_nova, contadores, render e auditoria.
"""
import argparse
import csv
import io
import json
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REDS = os.path.join(ROOT, "r6", "scripts", "EscolhasDeNightCity", "DialogueHints.reds")
ANCHOR = "    // Sinnerman: refusing to ride with Joshua ends the job and its follow-ups."
MARK = "    // {}\n"


def read_candidate(i):
    path = os.path.join(ROOT, "tools", ".cache", "candidatos-auto.json")
    data = json.load(open(path))
    return data[i]


def apply(args):
    if args.candidato is not None:
        c = read_candidate(args.candidato)
        scene, grupo = c["arquivo"], c["grupo"]
        opcao, guarda = c["string_opcao"], c["string_guarda"]
        op_en, op_pt = c["opcao_en"], c["opcao_pt"]
        gd_en, gd_pt = c["guarda_en"], c["guarda_pt"]
        familia, nota = c["familia"], "fato lido: " + ", ".join(c["fatos"])
    else:
        scene, grupo = args.scene, args.grupo
        opcao, guarda = args.opcao, args.guarda
        op_en, op_pt = args.op_en, args.op_pt
        gd_en, gd_pt = args.gd_en, args.gd_pt
        familia, nota = args.familia or "", "fato lido (manual)"

    reds = open(REDS, encoding="utf-8").read()
    if "case %s:" % json.dumps(op_en, ensure_ascii=False) in reds:
        sys.exit("fala já tem regra no reds: " + op_en)
    if args.sem_guarda:
        block = ("    // %s\n" % nota + "    case %s:\n" % json.dumps(op_en, ensure_ascii=False)
                 + "      return %s;\n" % json.dumps(args.en, ensure_ascii=False)
                 + "    case %s:\n" % json.dumps(op_pt, ensure_ascii=False)
                 + "      return %s;\n\n" % json.dumps(args.pt, ensure_ascii=False))
    else:
        block = ("    // %s\n" % nota + "    case %s:\n" % json.dumps(op_en, ensure_ascii=False)
             + "      if HasChoice(choices, %s) {\n" % json.dumps(gd_en, ensure_ascii=False)
             + "        return %s;\n" % json.dumps(args.en, ensure_ascii=False)
             + "      }\n      break;\n"
             + "    case %s:\n" % json.dumps(op_pt, ensure_ascii=False)
             + "      if HasChoice(choices, %s) {\n" % json.dumps(gd_pt, ensure_ascii=False)
             + "        return %s;\n" % json.dumps(args.pt, ensure_ascii=False)
             + "      }\n      break;\n\n")
    if reds.count(ANCHOR) != 1:
        sys.exit("âncora interna ausente ou repetida no DialogueHints.reds")

    auto_path = os.path.join(ROOT, "automaticas.json")
    autos = json.load(open(auto_path))
    if any(a["arquivo"] == scene and a["grupo"] == grupo and a["id_opcao"] == opcao
           for a in autos):
        sys.exit("opção já está em automaticas.json: %s #%s" % (scene, grupo))
    autos.append({"tipo": "cena", "arquivo": scene, "grupo": grupo, "nivel": 1,
                  "id_opcao": opcao, "id_ancora": guarda,
                  "idiomas": ["pt-BR", "en-US"], "testado_em_jogo": False})

    pend = os.path.join(ROOT, "pendentes.csv")
    with open(pend, encoding="utf-8") as fh:
        rows = list(csv.reader(fh))
    if not rows:
        sys.exit("pendentes.csv vazio")
    # --scene pode vir só com o nome base; a fila guarda o caminho inteiro.
    keep = [r for r in rows
            if not (len(r) > 2 and r[1].endswith(scene) and r[2] == str(grupo))]
    if len(keep) == len(rows):
        # Grupo já saiu da fila: outra opção dele já recebeu dica.
        print("aviso: grupo %s já não estava em pendentes.csv" % grupo)

    families_path = os.path.join(ROOT, "familias.csv")
    family_lines = []
    family_index = None
    family_row = None
    family_col = rows[0].index("familia_id") if "familia_id" in rows[0] else None
    siblings = []
    if familia:
        family_lines = open(families_path, encoding="utf-8").readlines()
        family_matches = [i for i, line in enumerate(family_lines)
                          if line.startswith(familia + ",")]
        if len(family_matches) != 1:
            sys.exit("família não encontrada ou repetida: " + familia)
        family_index = family_matches[0]
        family_row = next(csv.reader([family_lines[family_index]]))
        siblings = ([r for r in keep[1:] if family_col is not None and
                     len(r) > family_col and r[family_col] == familia])
        if siblings and not args.separar_familia:
            sys.exit("a família ainda tem grupos pendentes; revise todos ou use --separar-familia")
        if args.separar_familia:
            if family_col is None:
                sys.exit("pendentes.csv não tem coluna familia_id")
            for row in siblings:
                row[family_col] = ""
            family_row[2] = "1"
        family_row[6] = "dica_nova"
    elif args.separar_familia:
        sys.exit("--separar-familia exige --familia")

    # Complete preflight validation before changing any tracked files.
    open(REDS, "w", encoding="utf-8").write(reds.replace(ANCHOR, block + ANCHOR))
    with open(auto_path, "w", encoding="utf-8") as fh:
        json.dump(autos, fh, ensure_ascii=False, indent=2)
        fh.write("\n")
    with open(pend, "w", encoding="utf-8", newline="") as fh:
        csv.writer(fh, lineterminator="\n").writerows(keep)

    if familia:
        buffer = io.StringIO(newline="")
        csv.writer(buffer, lineterminator="\n").writerow(family_row)
        family_lines[family_index] = buffer.getvalue()
        with open(families_path, "w", encoding="utf-8", newline="") as fh:
            fh.writelines(family_lines)

    estado = json.load(open(os.path.join(ROOT, "estado.json")))
    estado["automaticas"] = len({(a["arquivo"], a["grupo"]) for a in autos})
    estado["pendentes"] = len(keep) - 1
    estado["por_prioridade"] = dict(sorted(
        {k: sum(1 for r in keep[1:] if len(r) > 3 and r[3] == k)
         for k in {r[3] for r in keep[1:] if len(r) > 3}}.items()))
    json.dump(estado, open(os.path.join(ROOT, "estado.json"), "w"),
              ensure_ascii=False, indent=2)
    open(os.path.join(ROOT, "estado.json"), "a").write("\n")

    rev = json.load(open(os.path.join(ROOT, "revisao-por-missao.json")))
    rev["grupos_totais"] = estado["pendentes"]
    rev["por_prioridade"] = estado["por_prioridade"]
    json.dump(rev, open(os.path.join(ROOT, "revisao-por-missao.json"), "w"),
              ensure_ascii=False, indent=2)
    open(os.path.join(ROOT, "revisao-por-missao.json"), "a").write("\n")

    docs = ["RELATORIO.md", "COBERTURA.md", "FILA-DE-COBERTURA.md", "INVENTARIO.md",
            "ISSUE-ACOMPANHAMENTO.md", "README.md"]
    subprocess.run([sys.executable, "tools/render_status.py", "estado.json"] + docs,
                   cwd=ROOT, check=True)
    subprocess.run([sys.executable, "tools/render_status.py", "estado.json"] + docs
                   + ["--check"], cwd=ROOT, check=True)
    print("lote aplicado: %s #%s | auto=%d pend=%d %s" % (
        os.path.basename(scene), grupo, estado["automaticas"], estado["pendentes"],
        estado["por_prioridade"]))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--candidato", type=int)
    ap.add_argument("--scene")
    ap.add_argument("--grupo", type=int)
    ap.add_argument("--opcao")
    ap.add_argument("--guarda")
    ap.add_argument("--op-en")
    ap.add_argument("--op-pt")
    ap.add_argument("--gd-en")
    ap.add_argument("--gd-pt")
    ap.add_argument("--familia")
    ap.add_argument("--separar-familia", action="store_true",
                    help="desvincula os outros grupos pendentes desta família")
    ap.add_argument("--en", required=True)
    ap.add_argument("--sem-guarda", action="store_true",
                    help="dica para fala repetida em mais de um menu da mesma cena")
    ap.add_argument("--pt", required=True)
    args = ap.parse_args()
    if args.candidato is None:
        missing = [k for k in ("scene", "grupo", "opcao", "guarda", "op_en", "op_pt",
                               "gd_en", "gd_pt") if getattr(args, k) in (None, "")]
        if missing:
            sys.exit("faltam: " + ", ".join(missing))
    apply(args)


if __name__ == "__main__":
    main()

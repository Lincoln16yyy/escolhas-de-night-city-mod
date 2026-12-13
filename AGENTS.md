# Instruções para agentes neste repositório

## Objetivo

Expandir a cobertura de *Escolhas de Night City* com dicas PT-BR e EN-US que avisem consequências relevantes e comprováveis. Priorize falha ou encerramento de missão, perda de rota ou recompensa única, início de combate e mudanças duradouras no diário. Não transforme toda diferença técnica em dica.

## Fila e descarte persistente

- `pendentes.csv` contém apenas grupos que ainda precisam de decisão. Antes de investigar, leia `descartados.json` e rode `tools/scan_candidates.py` para atualizar a lista ranqueada.
- A identidade de um grupo é `(tipo, caminho completo do arquivo, grupo)`. Não associe cenas usando apenas o nome-base: há nomes repetidos.
- Um descarte exige motivo específico e evidência. Registre-o com `tools/discard_pending.py`; o registro inclui hash do menu e dos nós alcançáveis até a próxima escolha.
- O scanner e `tools/classify_all.py` só respeitam o descarte se o hash atual corresponder. Se mudar, o grupo volta à fila para revisão.
- `fora_do_escopo`, `estacionada` e “evidência incompleta” não significam “sem consequência”; nunca os migre automaticamente para `descartados.json`.
- A migração em lote `--seed-explicit` só aceita decisões explícitas `sem_consequencia`/`sem consequência` já registradas. Grupos sem arquivo ou hash ficam na fila; preserve a evidência histórica no backlog.

## Triagem e faixas

- O scanner já exclui regras instaladas, grupos cobertos e fatos cujo leitor esteja restrito à mesma missão; ranqueia os candidatos por leitores externos, sinais de consequência, mudanças de diário e itens/recompensas.
- `pontuacao` ordena a revisão, não aprova uma dica automaticamente. Confirme o efeito no ramo e no leitor antes de instalar texto.
- Auto-descartar apenas com regra conservadora e reproduzível; filtros de nomes como `_count` ou `_visited` não bastam se houver também diário, item, recompensa ou fato de alto impacto.
- Auto-aprovar só padrões de consequência já comprovados e com amostra de conferência; não invente texto genérico a partir de nomes de fatos.
- Dica automática deve ser bilingue, específica, concisa e limitada ao que a evidência sustenta. Se a fala já deixa o efeito claro, não repita a fala como dica.
- Verifique conflitos de falas/âncoras e famílias compartilhadas antes de aplicar. Não altere registros de família sem confirmar se há grupos irmãos pendentes.

## Ritmo de trabalho

- Faça lotes úteis, em vez de repetir a mesma triagem sem alterar estado. Registre no backlog o motivo de cada dica e cada descarte permanente.
- Delegue análise independente por missão quando isso reduzir o tempo; agentes auxiliares não devem editar os mesmos arquivos de fila, código ou relatório. O agente principal integra os vereditos e faz uma única atualização por lote.
- Acompanhe aprovados por candidatos revisados. Se a taxa cair abaixo de 1 dica útil por 100 revisões, interrompa a busca ampla e priorize a validação em jogo documentada em `TESTES-EM-JOGO.md`.
- Ao fechar um lote, informe a variação real da fila e faça uma pausa para a pessoa conferir o progresso antes de iniciar outra parte.

## Atualizações e publicação

- Para aprovar uma dica, use `tools/apply_lote.py`; depois atualize `LOTES-BACKLOG.md` e `RELATORIO.md` e confira os documentos renderizados por `tools/render_status.py`.
- Para um descarte confirmado, use `tools/discard_pending.py`; não edite manualmente contadores ou remova linhas diretamente.
- Ative os checks do repositório com `git config core.hooksPath .githooks`. O hook de pre-commit confere documentos renderizados, `git diff --cached --check` e a auditoria de legendas quando o índice está disponível. A auditoria pode listar conflitos conhecidos; identifique os novos e os já registrados.
- Faça um commit por lote revisado e publique em `origin/main` usando `tools/push_with_retry.sh`, que tenta novamente falhas transitórias sem refazer o commit.
- Declare limitações com clareza: compilação REDscript e texto visto em jogo só podem ser afirmados quando realmente executados/conferidos.

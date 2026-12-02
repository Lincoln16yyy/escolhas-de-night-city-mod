# Relatório da v1.1.1

<!-- estado:inicio -->
| Origem | LIVRE | COSMÉTICO | DESCARTADO | REVISAR | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| cena | 1559 | 37 | 7704 | 2299 | 11599 |
| sms | 119 | 0 | 179 | 495 | 793 |
| Total | 1678 | 37 | 7883 | 2794 | 12392 |

Grupos com nova dica automática: **0**.
Grupos com regra existente identificada: **299**.
Grupos em `pendentes.csv`: **2495**.
<!-- estado:fim -->

## O que mudou

A revisão manual em prosa foi substituída por um classificador estático.
Ele lê as cenas, as fases de missão, o diário e os grupos de SMS extraídos
do jogo, calcula as ações alcançáveis por opção e grava o resultado em
`classificacao.jsonl`. As contagens por classe e por origem vêm de
`estado.json`; os blocos deste relatório, do inventário e da fila são
gerados por `tools/render_status.py`.

As classes são:

- **LIVRE** — as opções alcançam as mesmas ações e as mesmas continuações.
- **COSMÉTICO** — a única diferença é um fato escrito que nenhuma cena,
  fase, condição ou diário do corpus lê.
- **DESCARTADO** — variante em `versions/`, recurso interno, teste,
  conteúdo cortado, opção única ou grupo sem alcance.
- **REVISAR** — há diferença de ação ou de continuação, ou a evidência
  estática não fecha.

## Dicas automáticas e pendências

Uma dica automática só é criada quando o grupo REVISAR tem evidência de
uma consequência de nível 1 ou 2 do [critério](CRITERIO.md) e uma âncora
segura no mesmo menu. Nesta entrega, nenhum grupo REVISAR restante reuniu
esses dois requisitos sem já estar coberto por uma regra existente.
Por isso não houve dica automática nova: os grupos com regra já aplicável
foram contabilizados como existentes e os demais foram para
[`pendentes.csv`](pendentes.csv), com o motivo e os IDs das opções.

A igualdade verificada é:

```
REVISAR = dicas automáticas + regras existentes + pendentes
```

## Auditoria e compilação

`tools/audit_hints.py` foi executado contra o índice de grupos de escolha.
O resultado não tem dica vazando para outra cena nem guarda morta no
índice; as falas restantes só aparecem com opções condicionais ocultas e
foram mantidas como estavam. Os scripts foram compilados com o
`redscript` junto dos mods complementares de romance e final secreto.

## Teste em jogo

O roteiro de [teste em jogo](TESTES-EM-JOGO.md) prioriza os maiores riscos
estáticos: guardas com `bluelineCondition`, `HasChoice` com `||`,
compatibilidade com os mods de romance e final secreto, e SMS. Ele deve
ser executado em PT-BR e inglês, com saves anteriores aos menus.

## Artefatos

- [Estado legível por máquina](estado.json)
- [Lista de pendências](pendentes.csv)
- [Dicas automáticas](automaticas.json)
- [Critério](CRITERIO.md)
- [Inventário](INVENTARIO.md)
- [Fila de cobertura](FILA-DE-COBERTURA.md)
- [Roteiro de validação em jogo](TESTES-EM-JOGO.md)

**Sem marcação = nenhuma consequência identificada.** A conclusão se
limita à evidência que a análise encontrou para a indicação em jogo.
Compilação e auditoria estática fazem parte da entrega; a exibição em
todas as combinações de mods continua dependendo do roteiro de teste.

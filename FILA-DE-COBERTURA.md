# Fila de cobertura

<!-- estado:inicio -->
| Origem | LIVRE | COSMÉTICO | DESCARTADO | REVISAR | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| cena | 1559 | 44 | 8941 | 1055 | 11599 |
| sms | 530 | 3 | 179 | 81 | 793 |
| Total | 2089 | 47 | 9120 | 1136 | 12392 |

Grupos com nova dica automática: **154**.
Grupos com regra existente identificada: **310**.
Grupos em `pendentes.csv`: **678**.
Grupos descartados persistentemente após revisão: **1233**.
Grupos com veredito de missão (sem prioridade): **277**.
Conferência: **1136 = 154 + 310 + 678** (não fecha).
<!-- estado:fim -->

A lista [pendentes.csv](pendentes.csv) contém os casos REVISAR sem
dica automática ou regra confirmada. Grupos de SMS com dica instalada em
`PhoneHints.reds` contam como regra existente.
A coluna `prioridade` ordena
por risco: recompensa, item ou fato lido; depois diário; por último
continuação ou evidência incompleta. A coluna `motivo` registra a
evidência de cada linha. O histórico dos lotes anteriores permanece
no histórico do arquivo.

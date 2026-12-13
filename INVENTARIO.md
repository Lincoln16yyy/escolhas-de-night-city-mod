# Inventário da classificação

<!-- estado:inicio -->
| Origem | LIVRE | COSMÉTICO | DESCARTADO | REVISAR | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| cena | 1559 | 44 | 8908 | 1088 | 11599 |
| sms | 530 | 3 | 179 | 81 | 793 |
| Total | 2089 | 47 | 9087 | 1169 | 12392 |

Grupos com nova dica automática: **150**.
Grupos com regra existente identificada: **310**.
Grupos em `pendentes.csv`: **714**.
Grupos descartados persistentemente após revisão: **1200**.
Grupos com veredito de missão (sem prioridade): **295**.
Conferência: **1169 = 150 + 310 + 714** (não fecha).
<!-- estado:fim -->

A unidade é um grupo no recurso exportado. O diário exportado contém
os grupos de respostas de SMS, contados uma vez na linha SMS.
As mudanças de diário são inventariadas como ações alcançáveis.

- **LIVRE**: mesmas ações e mesmas continuações no recorte estático.
- **COSMÉTICO**: a diferença encontrada é um fato sem leitor identificado no corpus.
- **DESCARTADO**: variante arquivada, recurso interno, opção única ou grupo com todos os caminhos vazios.
- **REVISAR**: ações ou continuações diferentes, ou evidência insuficiente.

[Estado legível por máquina](estado.json) · [Grupos pendentes](pendentes.csv) ·
[Roteiro em jogo](TESTES-EM-JOGO.md)

O rastreamento estático acompanha os ramos até a conversa seguinte
e sinaliza limites de análise. As condições de execução do save,
o comportamento de mods instalados e recursos ausentes podem alterar
o que aparece em jogo.

## Itens abertos de missão (veredito)

As evidências, os nós e os motivos de espera estão na [revisão por missão](missoes-abertas.md).

| # | Missão ou escopo | Veredito |
| ---: | --- | --- |
| 1 | Birds with Broken Wings | já coberta por `Takemura.reds`, `LocKey#84409` |
| 2 | Run This Town | já coberta por `DialogueRecommendation`, acordo no velório e relatório final |
| 3 | The Sun / Path of Glory | sem consequência de diálogo para a coleta de Pride |
| 4 | Sparring Partner | já coberta por `DialogueRecommendation`, abordagem e compra sem ameaçar |
| 5 | Push It to the Limit, aceite | já coberta por `Takemura.reds`, `LocKey#88425` |
| 6 | Push It to the Limit, rótulo de introdução | já coberta por `Takemura.reds`, objetivo `courier_test/Intro_talk_with_muamar` |
| 7 | Clampdown, primeiro aceite | já coberta por `DialogueRecommendation`, primeiro aceite de King |
| 8 | Clampdown, segundo aceite | já coberta por `DialogueRecommendation`, segundo aceite de King |
| 9 | Fortunate Son | já coberta por `DialogueRecommendation` no teste e `Takemura.reds` na alternativa |
| 10 | História principal, rotas finais | já coberta por `EDNC_StoryDecision` nos menus de final e pelo mod complementar na rota secreta |
| 11 | Cadeia de Joshua, jantar e gravação | já coberta por `DialogueRecommendation` nos pontos de continuidade |
| 12 | Phantom Liberty, variantes dos confrontos | fechado |
| 13 | Demais gigs por fixer | fechado |
| 14 | Capítulos fora da fila | fechado |
| 15 | Revisão de cobertura e duplicação | fechado |

Na revisão seguinte, os nós `q306_10_finale#3308/#5110` de
The Killing Moon receberam dicas de nível 1 para manter um final
adicional disponível. As variantes restantes do confronto foram
traçadas no grafo: 15 dos 20 menus convergem para as mesmas saídas e
os outros cinco usam a decisão de história já marcada. [Evidências da
revisão](missoes-abertas.md#atualização-do-confronto-em-the-killing-moon)

A confirmação final de The Killing Moon também tem dica no nó
`q306_10_finale#3370`. A guarda em inglês distingue a confirmação
dos menus `2010` e `5451`, que usam a mesma fala de aceite.

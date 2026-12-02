# Inventário da classificação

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

# Inventário da classificação

<!-- estado:inicio -->
| Origem | LIVRE | COSMÉTICO | DESCARTADO | REVISAR | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| cena | 1559 | 37 | 7704 | 2299 | 11599 |
| sms | 530 | 3 | 179 | 81 | 793 |
| Total | 2089 | 40 | 7883 | 2380 | 12392 |

Grupos com nova dica automática: **0**.
Grupos com regra existente identificada: **310**.
Grupos em `pendentes.csv`: **2070**.
Grupos com veredito de missão (sem prioridade): **42**.
Conferência: **2380 = 0 + 310 + 2070** (fecha).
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

A varredura de [missoes-abertas.md](missoes-abertas.md) fechou os itens que
ainda pediam revisão no mapa de cobertura. Nenhuma dica nova foi aplicada.

| Missão | O que faltava | Veredito |
| --- | --- | --- |
| Birds with Broken Wings | Associar a visita opcional à Alex ao nó de aceite. | já coberta |
| Run This Town | Confirmar as condições das variantes com Jago. | já coberta |
| The Sun | Confirmar a coleta de Pride no epílogo. | sem consequência |
| Sparring Partner | Confirmar as falas do vendedor e os caminhos que preservam a loja. | já coberta |
| Push It to the Limit | Localizar a escolha de aceite no índice. | já coberta |
| Push It to the Limit | Confirmar um rótulo selecionável na cena de introdução. | já coberta |
| Clampdown | Confirmar a guarda do aceite genérico em PT-BR. | já coberta |
| Clampdown | Confirmar a opção vizinha de «Nada feito.» na cena desejada. | já coberta |
| Fortunate Son | Verificar a disponibilidade na interface do teste de atributo. | já coberta |
| História principal | Revisar as rotas finais além do final secreto. | já coberta |
| Missões secundárias | Revisar as falas do jantar e da gravação de Joshua. | já coberta |
| Phantom Liberty | Revisar as variantes de Killing Moon, Shot by Both Sides e Run This Town. | já coberta |
| Contratos | Revisar os demais contratos de cada fixer. | sem consequência |
| Cobertura e capítulos fora da fila | Comprovar a revisão individual das categorias fora da fila. | já coberta |
| Revisão de cobertura | Passar pelo catálogo e verificar duplicação. | já coberta |

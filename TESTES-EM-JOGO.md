# Roteiro de teste em jogo

Use saves imediatamente anteriores aos menus. Execute em PT-BR e inglês
e registre versão do jogo, origem, atributos, mods ativos, fala exibida
e resultado. Reabra o mesmo menu ou recarregue o save para verificar que
o indicador não se duplica. Os casos priorizam guardas condicionais
(`bluelineCondition`), regras com `||`, compatibilidade com os mods de
romance e final secreto, e SMS. Este roteiro contém spoilers.

| Caso | Preparação e ação | Resultado esperado |
| --- | --- | --- |
| Woman of La Mancha | Teste o confronto com a origem Nômade e com outra origem. Alterne os menus com a opção de passado visível e ausente. | A rota pacífica disponível recebe o destaque correto. Nenhuma dica depende de uma alternativa que só existe no arquivo. |
| No Easy Way Out | Teste escolha com Buscavidas e sem essa origem. | O indicador de aposta aparece apenas na opção prevista no menu correspondente. |
| Full Disclosure | Converse com Sandra abaixo e acima do requisito de Inteligência. Compare os menus com a resposta de atributo visível e oculta. | A resposta especial só recebe destaque quando aparece. A guarda não usa uma opção invisível. |
| The Pickup | Compare as negociações com e sem o chip e as variantes de porta do resgate de Brick. | As dicas de contexto aparecem uma vez no menu correto. |
| Small Man, Big Mouth | Abra cada versão da proposta de Kirk, incluindo uma recusa e o retorno. | A regra com alternativas em OR marca a fala de aceite em cada menu previsto. |
| Sweet Dreams | Abra as duas variantes da proposta para usar o aparelho de Stefan. | A dica de reembolso aparece com cada âncora de OR. |
| Firestarter | Verifique saves com vitória e derrota na roleta e entre no menu de recordação. | O ícone acompanha o resultado gravado e aparece uma única vez. |
| Eye for an Eye | Teste as variantes da proposta de Tucker e as opções de saída. | A fala recomendada mantém o contexto correto em cada variante. |
| The Killing Moon | Compare os menus do trem com alternativas diferentes do mesmo ponto da história. | O marcador de história não é duplicado nem aparece fora da bifurcação. |
| Shot by Both Sides | Abra as variantes da negociação final com Bree. | A indicação do ramo recomendado aparece no menu correto, inclusive quando uma alternativa condicional fica oculta. |
| Spy in the Jungle | Abra os menus da oferta e da decisão de Katya. | Ouvir e aceitar têm ícone. Os primeiros menus que convergem ficam sem destaque deste mod. |
| Fortunate Son | Abra o menu do hospital (`mq021_02_hospital_meeting`, nó `33`) com a condição do `bluelineCondition` satisfeita e depois com ela não satisfeita. | A dica aparece uma única vez, apenas na variante em que a opção condicional está visível. |
| Controle negativo | Abra a conversa padrão com Dakota Smith (`dakota_smith_defaut`, nó `22`) e percorra as opções de conversa e a despedida. | Nenhum ícone ou aviso deste mod aparece; o menu permanece igual ao vanilla. |
| I’ll Fly Away | Abra o SMS inicial e permaneça na conversa no penhasco. | O SMS sinalizado e o ícone presencial funcionam. Encerrar e reabrir não duplica indicadores. |
| Black Steel in the Hour of Chaos | Abra as opções de SMS de Carol. | Cada opção prevista mostra o tipo de recompensa registrado, sem mudar o texto enviado. |
| The Beast in Me | Abra o convite da Claire, adie e retome a conversa presencial. | O telefone e as variantes seguintes mostram as dicas correspondentes. |
| Dazed and Confused | Abra a consulta por SMS e o retorno ao Brainporium. | O marcador aparece só na resposta e no contexto previstos. |
| Romance | Ative Be With You. Abra uma cena compatível de Judy ou Panam, incluindo uma resposta condicional. Repita com o complementar desativado. | O coração do complementar mantém o estilo próprio. O mod principal continua funcionando sem o complementar. |
| Final secreto | Ative Secret Ending Dialogue Highlighter. Teste a conversa de Chippin’ In e depois o terraço de Nocturne Op55N1. Repita com o complementar desativado. | Os destaques de cada mod aparecem nos respectivos menus e o marcador do final secreto permanece legível. |

## Casos novos desta rodada

Em The Killing Moon, salve antes de negociar a entrega no confronto final.
Repita em PT-BR e EN.

| Nó | Como testar | Resultado esperado |
| --- | --- | --- |
| `3308` | Abra o menu que oferece três respostas depois de aceitar negociar. Escolha o ID `3507161805862903808` e acompanhe a continuação em um save separado. | Só a resposta recomendada mostra a dica. A alternativa de entregar sem pedir nada fica sem dica. A escolha mantém disponível a rota adicional. |
| `5110` | Abra a variante de duas respostas em que V pode cobrar a cura já oferecida. Escolha o ID `3763879384920678404`. | A dica aparece na resposta indicada e uma única vez. A escolha mantém disponível a rota adicional. |
| `3370` | No menu de confirmação com duas perguntas, faça uma pergunta, volte ao menu e selecione o ID `3482809081834938372`. Repita os menus `2010` e `5451`. | A dica nova aparece só na confirmação do nó `3370`, sem duplicar ao retornar. Os outros menus mantêm as indicações anteriores. |

## Se algo falhar

1. Abra `r6/logs/redscript_rCURRENT.log` e procure o erro de compilação ou a linha do `DialogueHints.reds`/`PhoneHints.reds` citada.
2. Ache o grupo no índice pelo código da missão e pelo nó (`node_id`) em `cyberpunk_choice_groups.json`; confirme o texto no dump de legendas e em [pendentes.csv](pendentes.csv) ou [COBERTURA.md](COBERTURA.md).
3. Para desativar só uma dica, remova o `case` dela (ou o bloco entre `// BEGIN EDNC AUTO` e `// END EDNC AUTO`) no arquivo de dicas, sem tocar nas outras regras; recompile e confirme que o restante continua aparecendo.

## Modelo de registro

| caso | idioma | origem/atributo | mods ativos | apareceu o esperado? | duplicou? | observação |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |

# Missões abertas de cobertura

Varredura de [INVENTARIO.md](INVENTARIO.md), [FILA-DE-COBERTURA.md](FILA-DE-COBERTURA.md)
e [COBERTURA.md](COBERTURA.md) atrás de "a revisar", "a confirmar", "pendente",
"ainda precisa" e "falta". O inventário e a fila só têm linhas agregadas de
`pendentes.csv`; os itens por missão estão nas tabelas de `COBERTURA.md`. Ficaram
fora os avisos de SMS de ambiente, as conversas sem missão e as pendências de
índice de regras (não são escolhas de missão).

| # | Missão | O que falta | Nó ou cena | Veredito |
| ---: | --- | --- | --- | --- |
| 1 | Birds with Broken Wings | Associar a visita opcional à Alex ao nó de aceite. | `q304_01_briefing` e seguintes de `q304`. | já coberta |
| 2 | Run This Town | Confirmar as condições das variantes com Jago. | `mq304_02_hands_briefing` nó `226`. | já coberta |
| 3 | The Sun | Confirmar a coleta de Pride no epílogo. | `q201_08_cabin_day_30_takemura` e seguintes. | sem consequência |
| 4 | Sparring Partner | Confirmar as falas do vendedor e os caminhos que preservam a loja. | `sts_bls_ina_11` (cena do vendedor). | já coberta |
| 5 | Push It to the Limit | Localizar a escolha de aceite no índice. | Cena de introdução não exportada no índice. | já coberta |
| 6 | Push It to the Limit | Confirmar um rótulo selecionável na cena de introdução. | Cena de introdução exportada sem opções de roteiro. | já coberta |
| 7 | Clampdown | Confirmar a guarda do aceite genérico em PT-BR. | `mq062_10492932285078170726.scene.json` nó `168`. | já coberta |
| 8 | Clampdown | Confirmar a opção vizinha de «Nada feito.» na cena desejada. | `mq062_10492932285078170726.scene.json` nó `174`. | já coberta |
| 9 | Fortunate Son | Verificar a disponibilidade na interface do teste de atributo. | `mq021_02_hospital_meeting.scene.json` nó `33`. | já coberta |
| 10 | História principal | Revisar as rotas finais além do final secreto. | Sem nó único; decisões em `Nocturne Op55N1` e `Changes`. | já coberta |
| 11 | Missões secundárias | Revisar as falas do jantar e da gravação que mudam a confiança de Joshua. | Sem nó único; falas de `They Won't Go When I Go`. | já coberta |
| 12 | Phantom Liberty | Revisar as variantes de The Killing Moon, Shot by Both Sides e a sucessão em Run This Town. | Sem nó único; `q306 #5451` e `mq304`. | já coberta |
| 13 | Contratos | Revisar os demais contratos de cada fixer. | Sem nó único; objetivos e ações no mundo aberto. | sem consequência |
| 14 | Cobertura e capítulos fora da fila | Comprovar a revisão individual das categorias fora da fila. | Sem nó único; tabela de revisão individual fora da fila. | já coberta |
| 15 | Revisão de cobertura | Passar pelo catálogo e verificar duplicação antes de implementar. | Sem nó único; processo de auditoria. | já coberta |

## Evidência dos vereditos

- **Birds with Broken Wings:** `COBERTURA.md` já registra o lembrete da visita a
  Alex no rastreador; a associação era ajuste de posição do lembrete, não uma
  escolha nova.
- **Run This Town:** os destaques existentes favorecem o acordo no velório e as
  rotas convergem na mesma recompensa; Jago muda a cena, não o resultado.
- **The Sun:** a coleta de Pride é item de objetivo no epílogo, sem escolha
  divergente entre falas.
- **Sparring Partner:** o rastreador já avisa que a compra é opcional; as falas do
  vendedor não alteram item nem pagamento.
- **Push It to the Limit:** o objetivo de falar com El Capitan já avisa que
  terminar a conversa libera as entregas; a cena de introdução não tem opção
  selecionável no índice.
- **Clampdown:** as regras existentes já cobrem o aceite e o par do menu; a
  variante PT-BR é o mesmo aceite e a recusa usa o par confirmado.
- **Fortunate Son:** o rastreador já indica a alternativa quando o teste de
  atributo está bloqueado; a verificação de interface é teste em jogo.
- **Rotas finais:** `Nocturne Op55N1`, `Changes` e `Who Wants to Live Forever`
  têm regras; o final secreto tem o Highlighter externo.
- **Joshua:** as falas do jantar e da gravação já estão nas regras existentes de
  `They Won't Go When I Go`.
- **Phantom Liberty:** as variantes de Killing Moon, Shot by Both Sides e Run This
  Town já têm regras; a auditoria não acusa VAZA nem MORTA.
- **Contratos:** os gigs restantes operam por objetivos e ações no mundo aberto;
  não há nó de diálogo adicional a marcar.
- **Cobertura e capítulos fora da fila:** a tabela de revisão individual já
  registra o veredito de cada categoria; não há escolha pendente sem nó.
- **Revisão de cobertura:** o inventário, a fila e esta varredura fecham o
  processo; duplicação foi conferida na auditoria.

**Dicas novas aplicáveis:** nenhuma. As 15 pendências fecharam em 13 "já coberta"
e 2 "sem consequência"; nenhuma cumpriu ao mesmo tempo consequência de nível 1
ou 2 comprovada, texto confirmado, âncora única e auditoria limpa.

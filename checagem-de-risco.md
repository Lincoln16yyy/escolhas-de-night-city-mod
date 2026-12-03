# Checagem das 10 candidatas de maior risco

Cada linha segue o corte do [CRITERIO.md](CRITERIO.md): dica nova só entra com
consequência de nível 1 ou 2 comprovada, texto PT-BR e EN confirmados no dump de
legendas, âncora `HasChoice` única no índice e auditoria sem VAZA nem MORTA.
Nenhuma das dez passou por todos os requisitos, então nenhuma dica nova foi
aplicada e `automaticas.json` continua vazio.

## Reggie (mq043)

- **Grupo:** `reggie_default`, nó `61`.
- **Veredito:** sem consequência.
- **Evidência:** a opção divergente só acrescenta o objetivo de `mq043` e a
  recompensa do mesmo gig (`02_talk_regina`, `03_take_reward`, `recompensa`);
  encerrar a conversa não perde missão, item nem NPC.
- **O que falta:** provar que a recompensa é exclusiva da fala, o que o critério
  exclui por ser nível 3.

## Padre (sts_hey_spr_01)

- **Grupos:** `padre_default` nó `9`, `sts_hey_spr_01_padre_fixer_conversation`
  nós `234` e `255`, `sq018_03c_padre` nó `14`.
- **Veredito:** sem consequência.
- **Evidência:** a divergência é o objetivo `find_out` do próprio gig, uma
  holochamada (`holo_v_calls_padre_end_activate`) ou uma recompensa de nível 3
  (`sq018_03c_padre_asked`). No nó `234` a única vizinha é condicional,
  então a âncora não fica única.
- **O que falta:** consequência de nível 1 ou 2 fora do objetivo atual do gig.

## Yoko (q305)

- **Grupo:** `q305_02e_sandra` nó `43`, entre outros de `q305`.
- **Veredito:** já coberta por regra.
- **Evidência:** `DialogueHints.reds` linha 765 já marca o aceite
  do pedido. As mensagens de Yoko estão em `PhoneHints.reds`.
- **O que falta:** nada para a decisão de aceitar o trojan.

## Arma assombrada (q305)

- **Grupo:** `contacts/unknown/q305_haunted_weapon_breadcrumbs/q305_delay_v_reaction`.
- **Veredito:** já coberta por regra.
- **Evidência:** `PhoneHints.reds` linhas 213–216 já indicam
  como manter a oferta disponível quando V adia a decisão.
- **O que falta:** nada; a regra foi movida para as regras existentes.

## Judy no epílogo (q201)

- **Grupos:** `q201_05_cabin_day_7` nós `1245` e seguintes; `q201_08_cabin_day_30_takemura`
  nó `154`.
- **Veredito:** já coberta por regra.
- **Evidência:** `DialogueHints.reds` linhas 2834–2835 marcam a decisão do
  contrato como `Escolha de história`;
  o romance e o epílogo da Judy estão cobertos pelo Romance Dialogue Highlighter
  de Xairron, citado em `COBERTURA.md`.
- **O que falta:** nada; o texto do nó `154` é outra variante da mesma decisão.

## Wakako

- **Grupos:** `wakako_okada_default` nó `24`, `q112_00c_wakako` nós `110` e `453`.
- **Veredito:** sem consequência.
- **Evidência:** as opções divergentes só gravam fatos de pedido ou recompensa
  (`q112_wakako_asked`, `q001_wakako_reward_given`, `q112_wakako_reward_active`)
  e objetivos de `q112`; a conversa não perde item nem missão.
- **O que falta:** provar que a recompensa depende só da fala, o que o critério
  exclui por ser nível 3.

## Marianne (mq058)

- **Grupo:** `contacts/marianne/mq058_00_hook/04a_v1`.
- **Veredito:** sem consequência.
- **Evidência:** as duas respostas só gravam `mq058_hook_test1` e
  `mq058_hook_test2`, sem item, recompensa ou missão; as demais mensagens de
  Marianne já estão em `PhoneHints.reds`.
- **O que falta:** consequência de nível 1 ou 2 fora do roteamento de mensagens.

## Muamar (mq059)

- **Grupos:** `muamar_reyes_default` nó `10`,
  `sa_ep1_introduction_scene_muamar` nó `731`.
- **Veredito:** sem consequência.
- **Evidência:** encerrar a conversa só dispara a holochamada
  (`holo_v_calls_muamar_end_activate`); os dois lados do nó `731` dão o mesmo
  `Quest`, `QuestObjective` e `QuestPhase` do sandbox de roubo de carros. As
  mensagens de `mq059` já estão em `PhoneHints.reds`.
- **O que falta:** diferença de objetivo ou de pagamento entre as duas falas.

## Presentes da Devilery (mq055)

- **Grupos:** `contacts/devilery/mq055_gifts/02_car_model_ch`,
  `02_flowers_color_ch`, `03_car_note_ch`, `04_delivery_ch`.
- **Veredito:** sem consequência.
- **Evidência:** as opções escolhem cor do carro, cor das flores, texto do cartão
  e destinatário (`mq055_car_01`, `mq055_flowers_blue`, `mq055_note_judy`,
  `mq055_deliver_panam`), sem item nem pagamento divergente.
- **O que falta:** nada; é escolha cosmética, fora do critério.

## Táxis da Delamain (q203)

- **Grupos:** `q203_04_delamain` nós `120` e `44`, `delamain_default` nó `44`.
- **Veredito:** já coberta por rastreador.
- **Evidência:** `Takemura.reds` linhas 251–265 já listam o
  objetivo de localizar o táxi em cada região; a decisão do núcleo está em
  `DialogueHints.reds` linhas 2769–2770 e 2834–2835.
- **O que falta:** nada para a caça aos táxis; a conversa no banco traseiro é
  roteamento de holochamada, sem consequência.

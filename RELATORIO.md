# Relatório da v1.1.1

<!-- estado:inicio -->
| Origem | LIVRE | COSMÉTICO | DESCARTADO | REVISAR | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| cena | 1559 | 44 | 7704 | 2292 | 11599 |
| sms | 530 | 3 | 179 | 81 | 793 |
| Total | 2089 | 47 | 7883 | 2373 | 12392 |

Grupos com nova dica automática: **129**.
Grupos com regra existente identificada: **310**.
Grupos em `pendentes.csv`: **1934**.
Grupos com veredito de missão (sem prioridade): **1490**.
Conferência: **2373 = 129 + 310 + 1934** (fecha).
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

Nos SMS, o roteamento de mensagens do diário não conta como consequência.
Um grupo sem sinal de consequência nas fases fica **LIVRE**, exceto quando
já existe dica instalada para uma das respostas: nesse caso ele continua
em **REVISAR** até a validação em jogo. Antes de manter um grupo em
**REVISAR**, o classificador procura referências nas fases de missão, no
diário, em tweaks e em scripts.

## Dicas automáticas e pendências

Uma dica automática só é criada quando o grupo REVISAR tem evidência de
uma consequência de nível 1 ou 2 do [critério](CRITERIO.md) e uma âncora
segura no mesmo menu. Nesta entrega, nenhum grupo REVISAR restante reuniu
esses dois requisitos sem já estar coberto por uma regra existente.
A primeira rodada terminou sem dica automática nova. A revisão seguinte confirmou os nós 3308, 5110 e 3370 de The Killing Moon. A maior parte dos grupos com
regra existente continua em REVISAR. Os restantes são grupos de SMS com
dica instalada: o classificador não os declara LIVRE, porque o fluxo de
mensagens pode esconder um objetivo que a caminhada estática das fases
não vê. Eles contam como regra existente, com a dica instalada em
`PhoneHints.reds`, não como pendência nova.
Os demais grupos REVISAR também foram para a lista, com a prioridade, o
motivo e os IDs das opções.

As primeiras pendências de prioridade 1 foram triadas em
[candidatas.md](candidatas.md): cada uma traz missão, cena, nó, opções em
PT-BR e EN, divergência, nível provável, âncora e dica sugerida. Nenhuma
cumpriu ao mesmo tempo consequência comprovada, texto confirmado e âncora
segura, então todas aguardam aprovação. As candidatas que não tinham âncora
foram tentadas no par de vizinhas do mesmo nó; as que passaram na guarda em
um único nó ficam registradas no próprio bloco.

As dez candidatas de maior risco foram conferidas uma a uma em
[checagem-de-risco.md](checagem-de-risco.md); nenhuma virou dica nova. O
restante do backlog está agrupado por missão em
[issues-futuras.md](issues-futuras.md), no formato de issue.

A regra de SMS só confirma LIVRE quando nenhuma opção carrega dica
instalada. Para os grupos com dica, a linha fica em revisão com o motivo
`regra existente: dica instalada em PhoneHints.reds`. A amostra abaixo
compara a classificação anterior com a atual e mostra, por grupo, o que
muda depois de descontado o roteamento de mensagens.

<!-- sms:inicio -->
### Reclassificação de SMS

- Grupos de SMS com dica instalada: **62**.
- Em LIVRE antes do ajuste: **35**; depois: **0**.
- Amostra de 30 grupos que eram REVISAR e viraram LIVRE: **24** com dica instalada (voltaram para REVISAR) e **6** sem dica (LIVRE pelo recorte estático).
- Regras existentes: **310**; em REVISAR: **310**. Grupos de SMS com dica instalada contam como regra existente, não como pendência.
- Distribuição final dos grupos com dica: DESCARTADO **21**, REVISAR **41**.

| Grupo | IDs das opções | Ação exclusiva | Motivo anterior | Dica | Classe final |
| --- | --- | --- | --- | --- | --- |
| `contacts/alex/q304_heart_to_heart_intro/05_ch_about_visit` | 05a_sure · 05b_question · 05c_not_interested | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/alex/q304_heart_to_heart_intro/08_ch_about_visit_2` | 08a_on_my_way · 08b_not_a_good_idea | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/announcer_mq056/mq056_hook/02_response` | 01_yes · 02_no | nenhuma ação exclusiva | ações diferentes entre opções | sim | REVISAR |
| `contacts/dan_taylor/q304_car_retrieval/m1_1` | m1_a1 · m1_a2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/dan_taylor/q304_car_retrieval/message2_answer` | m2_a1 · m2_a2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/dan_taylor/q304_car_retrieval/message3_answer` | m3_a1 · m3_a2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/dan_taylor/q304_car_retrieval/message4_answer` | m4_a1 · m4_a2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/dan_taylor/q304_car_retrieval/message_purgedata_answer` | m_purgedata_1 · m_purgedata_2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/jim/hunt/00_start_ch_01` | 01_yes · 02_no | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/kirk_sawyer/mq017_holocall_hook/01_ch_v` | 01_ch1 · 01_ch2 · 01_ch3 | nenhuma ação exclusiva | ações diferentes entre opções | sim | REVISAR |
| `contacts/marianne/mq058_00_hook/02b_v1` | 02b_ch1_1 · 02b_ch2_1 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/marianne/mq058_00_hook/02b_v2` | 02b_ch3_1 · 02b_ch4_1 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/marianne/sq024_00_after_dam/01_ch_1` | 01_ch1 · 01_ch2 · 01_ch3 | nenhuma ação exclusiva | ações diferentes entre opções | sim | REVISAR |
| `contacts/muamar_el_capitan_reyes/mq059/muamar_quit_choice` | quit · notquit | nenhuma ação exclusiva | ações diferentes entre opções | sim | REVISAR |
| `contacts/muamar_el_capitan_reyes/mq059/start_mq059` | start_mq059_choice_1 · start_mq059_choice_2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/mws_cz_14_robot/mws_cz_14_item5/mws_cz_14_item5_03_vs_final_reply` | mws_cz_14_item5_03_ch_01_v_cheerful · mws_cz_14_item5_03_ch_02_v_menacing | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/reed/q305_reed_payment_and_alex/3_reed_payment_ch` | 3_v_ask_meeting · 3_v_thanks | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/reed/q306_deal_denied/02_ch_v_answers` | 02_alright · 02_fuck_off | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/reed/q306_launchpad_retreated_scenario/05_v_answer_cure_offer` | 05_v_answer_cure_offer_accept · 05_v_answer_cure_offer_refuse | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/reed/q306_launchpad_retreated_scenario/06_v_answer_cure_offer_response_refuse` | 06_v_answer_cure_offer_response_refuse_accept · 06_v_answer_cure_offer_response_refuse_reason_001 · 06_v_answer_cure_offer_response_refuse_reason_002 · 06_v_answer_cure_offer_response_refuse_reason_003 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/river_ward/sq029_rejected_holocall/sq029_02_ch_dinner` | sq029_02a_msg_yes · sq029_02b_msg_no | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/stout/q003_stout_won/q003_05_ch_sex` | q003_05a_ch_agree · q003_05b_ch_not_agree | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | sim | REVISAR |
| `contacts/unknown/q305_haunted_weapon_breadcrumbs/q305_delay_v_reaction` | q305_thoughts · q305_denial | nenhuma ação exclusiva | ações diferentes entre opções | sim | REVISAR |
| `contacts/wilson/mq011_holocall_hook/01_v_choice` | 01_ch1 · 01_ch2 | nenhuma ação exclusiva | ações diferentes entre opções | sim | REVISAR |
| `contacts/aaron/mq306/02a_ch_dive_reply` | ch_01 · ch_02 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | não | LIVRE |
| `contacts/aaron/mq306/02b_ch_fight_clean_reply` | ch_01 · ch_02 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | não | LIVRE |
| `contacts/aaron/mq306/03a_aaron_disgraced_reply` | reply1 · reply2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | não | LIVRE |
| `contacts/aaron/mq306/03b_aaron_abroad_reply` | reply1 · reply2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | não | LIVRE |
| `contacts/aaron/mq306_meeting/01_aaron_meeting_reply` | reply1 · reply2 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | não | LIVRE |
| `contacts/administration/mq000_cleaning_services/mq000_01_ch_service_start` | mq000_01_ch_service_start_01 · mq000_01_ch_service_start_02 · mq000_01_ch_service_start_03 | nenhuma ação exclusiva | continuações diferentes ou alcance incompleto | não | LIVRE |
<!-- sms:fim -->

<!-- prioridades:inicio -->
### Pendências por prioridade

- Grupos marcados por veredito de missão: **1490** (`revisado_por_missao`).
- Prioridade 1: **95**; 2: **53**; 3: **301**; revisado_por_missao: **1485**.

| Veredito | Grupos |
| --- | ---: |
| sem consequência | 1030 |
| revisado_por_missao | 195 |
| sem_consequencia | 165 |
| convergência | 21 |
| decisão do jogador | 19 |
| ação física | 16 |
| já coberta | 12 |
| coberta | 11 |
| 3 | 10 |
| descartado | 4 |
| sem escolha de diálogo | 4 |
| 1 | 3 |

| Missão | Grupos marcados |
| --- | ---: |
| Cena sem código de missão | 204 |
| I Really Want to Stay at Your House | 72 |
| Automatic Love | 59 |
| I Fought the Law | 41 |
| Lucretia My Reflection | 36 |
| Following the River | 34 |
| Tapeworm | 34 |
| Birds with Broken Wings / Dirty Second Hands / Firestarter / I've Seen That Face Before / Moving Heat / Voodoo Treasure | 26 |
| Automatic Love / Disasterpiece / Double Life / The Space in Between | 25 |
| Pyramid Song | 24 |
| Ghost Town | 23 |
| Who Wants to Live Forever | 23 |
| Practice Makes Perfect / The Corpo-Rat / The Nomad / The Streetkid | 25 |
| Both Sides, Now / Ex-Factor / Pisces / Talkin' 'bout a Revolution | 20 |
| Dream On | 20 |
| I Walk the Line / M'ap Tann Pèlen / Transmission | 19 |
| Never Fade Away (quest) | 19 |
| Play It Safe / Search and Destroy | 19 |
| Belly of the Beast / Forward to Death / We Gotta Live Together | 18 |
| I Really Want to Stay at Your House (quest) | 18 |
| The Damned / You Know My Name | 20 |
| A Like Supreme (quest) / Holdin' On / Second Conflict (quest) | 17 |
| For Whom the Bell Tolls / Knockin' on Heaven's Door | 17 |
| I Walk the Line / Transmission | 17 |
| The Heist | 17 |
| The Hunt | 16 |
| Things Done Changed / Who Wants to Live Forever | 16 |
| Birds with Broken Wings / Firestarter e missões associadas | 14 |
| Changes | 14 |
| New Dawn Fades | 14 |
| Riders on the Storm | 14 |
| Where is My Mind? | 14 |
| Down on the Street / Gimme Danger / Play It Safe / Search and Destroy | 13 |
| The Information | 14 |
| The Pickup | 13 |
| Heroes | 12 |
| Path of Glory | 12 |
| Queen of the Highway / With a Little Help from My Friends | 12 |
| I Don't Wanna Hear It / Off the Leash (quest) / Rebel! Rebel! | 11 |
| Life During Wartime / Lightning Breaks | 11 |
| Love Like Fire / Playing for Time | 11 |
| All Along the Watchtower | 10 |
| Black Steel In The Hour of Chaos / Four Score and Seven / Leave in Silence / Somewhat Damaged / This Corrosion | 10 |
| Rádio Growl | 10 |
| The Beast in Me: Badlands / The Beast in Me: City Center / The Beast in Me: Santo Domingo / The Beast in Me: The Big Race | 10 |
| Boat Drinks | 9 |
| Heaviest of Hearts | 9 |
| Sinnerman / There Is A Light That Never Goes Out / They Won't Go When I Go | 9 |
| A Cool Metal Fire / Blistering Love / Chippin' In (quest) | 8 |
| Desperate Measures | 8 |
| Epistrophy e missões da Delamain | 8 |
| Machine Gun | 8 |
| Missões de Judy entre Both Sides, Now e Pisces | 8 |
| Cadeia de Brendan | 7 |
| Prólogo e treinamento | 7 |
| Rota dos Aldecaldos | 7 |
| Sacrum Profanum | 7 |
| Shot by Both Sides | 7 |
| Beat on the Brat | 7 |
| Chippin’ In / Blistering Love | 6 |
| Clampdown | 6 |
| Interação de bar | 6 |
| Love Rollercoaster | 6 |
| Rota de Rogue | 6 |
| The Beast in Me | 6 |
| The Prophet's Song | 6 |
| The Rescue / The Ride / The Ripperdoc | 6 |
| Balls to the Wall | 5 |
| Concrete Cage Trap | 5 |
| Dazed and Confused / Get It Together | 5 |
| From Her to Eternity / The Killing Moon / Through Pain to Heaven / Unfinished Sympathy | 5 |
| Happy Together | 5 |
| Killing In The Name | 5 |
| No Easy Way Out | 5 |
| Rota de Songbird em Phantom Liberty | 5 |
| Run This Town | 5 |
| Sinnerman | 5 |
| Spellbound | 5 |
| Corpo of the Month | 4 |
| Dogtown Saints | 4 |
| Gig: Talent Academy / Talent Academy | 4 |
| Last Caress / Totalimmortal | 5 |
| Phantom Liberty (quest) | 4 |
| mq009 | 4 |
| q201 | 4 |
| A Day In The Life | 3 |
| Big in Japan | 3 |
| Breaking News / Gig: Breaking News | 3 |
| Dogtown Saints / Gig: Dogtown Saints | 3 |
| Gig: Prototype in the Scraper / Prototype in the Scraper | 3 |
| Gig: Roads to Redemption / Roads to Redemption | 3 |
| Hippocratic Oath | 3 |
| I'll Fly Away | 3 |
| KOLD MIRAGE | 3 |
| Send in the Clowns | 3 |
| Violence | 3 |
| q103 | 3 |
| Bring Me the Head of Gustavo Orta | 2 |
| Burning Desire | 2 |
| Conversa de bar | 2 |
| Don't Lose Your Mind / Epistrophy / Epistrophy: Badlands / Epistrophy: Coastview / Epistrophy: North Oak / Epistrophy: Northside / Epistrophy: Rancho Coronado / Epistrophy: The Glen / Epistrophy: Wellsprings / Human Nature / Tune Up | 2 |
| Eye for an Eye / Gig: Eye for an Eye | 2 |
| Fixer, Merc, Soldier, Spy | 2 |
| Fool on the Hill e missões associadas | 2 |
| Fortunate Son | 2 |
| Full Disclosure | 2 |
| Gig: Bloodsport | 2 |
| Gig: MIA / MIA | 2 |
| Gig: Occupational Hazard / Occupational Hazard | 2 |
| Gig: Serious Side Effects | 2 |
| Gig: Serious Side Effects / Serious Side Effects | 2 |
| Gig: Spy in the Jungle / Spy in the Jungle / The Show Must Go On | 2 |
| Gig: Talent Academy | 2 |
| Gig: The Man Who Killed Jason Foreman / The Man Who Killed Jason Foreman | 2 |
| Going-away Party | 2 |
| Lightning Breaks / Life During Wartime | 2 |
| Monster Hunt | 2 |
| On a Tight Leash | 2 |
| Raymond Chandler Evening | 2 |
| Rebel! Rebel! / I Don’t Wanna Hear It / Off the Leash | 2 |
| Shoot To Thrill | 2 |
| Sinnerman e missões seguintes | 2 |
| Sweet Dreams | 2 |
| The Ballad of Buck Ravers | 2 |
| The Highwayman | 2 |
| The Man Who Killed Jason Foreman | 2 |
| Who Wants to Live Forever / Things Done Changed | 2 |
| Woman of La Mancha | 2 |
| q004 | 2 |
| sts_wat_nid_01 | 2 |
| Backs Against the Wall | 1 |
| Bloodsport / Gig: Bloodsport | 1 |
| Cuckoo's Nest | 1 |
| Dirty Biz | 1 |
| Dog Eat Dog / Hole in the Sky / Spider and the Fly | 1 |
| Double Life | 1 |
| Every Breath You Take | 1 |
| Eye for an Eye | 1 |
| Fifth Column / Gig: Fifth Column | 1 |
| Fixer, Merc, Soldier, Spy / Gig: Fixer, Merc, Soldier, Spy | 1 |
| Gig: A Lack of Empathy | 1 |
| Gig: Dogtown Saints | 1 |
| Gig: For My Son | 1 |
| Gig: Monster Hunt / Monster Hunt | 1 |
| Gig: Nasty Hangover / Nasty Hangover | 1 |
| Gig: No Fixers / No Fixers | 1 |
| Gig: Olive Branch | 1 |
| Gig: Olive Branch / Olive Branch | 1 |
| Gig: On a Tight Leash / On a Tight Leash | 1 |
| Gig: Roads to Redemption | 1 |
| Gig: Serial Suicide / Serial Suicide | 1 |
| Gig: Spy in the Jungle | 1 |
| Gig: Tyger and Vulture / Tyger and Vulture | 1 |
| Gig: Waiting for Dodger | 1 |
| Gig: Wakako's Favorite / Wakako's Favorite | 1 |
| Gig: Woman of La Mancha | 1 |
| Goodbye, Night City | 1 |
| Imagine / Meetings Along The Edge / Poem Of The Atoms / Stairway To Heaven | 1 |
| Jeopardy | 1 |
| Life's Work | 1 |
| Play It Safe | 1 |
| Rota de Reed em Phantom Liberty | 1 |
| Stadium Love | 1 |
| The Lord Giveth and Taketh Away | 1 |
| The Pickup / Venus in Furs | 1 |
| Upgrade U | 1 |
| Waiting for Dodger | 1 |
| Wakako's Favorite | 1 |
| War Pigs | 1 |
| We Have Your Wife | 1 |
| With a Little Help from My Friends / Queen of the Highway | 1 |
| mq000 | 1 |
| mq037 | 1 |
| q005 | 1 |
| q202 | 1 |
| sts_std_rcr_104 | 1 |
| sts_wat_kab_08 | 1 |
| sts_wat_kab_103 | 1 |
| sts_wbr_jpn_09 | 1 |

Grupos não marcados, por motivo: código de missão ambíguo (12); lote de triagem aponta mais de uma missão (605); missão não identificada no caminho (915); missão sem veredito de fechamento (496).
<!-- prioridades:fim -->

A conferência dos grupos com destaque foi refeita sobre todos os grupos de
SMS que hoje têm dica instalada; nenhum ficou em LIVRE. A relação de
divergentes não está persistida no repositório, então esse conjunto
completo foi usado como superconjunto da checagem.

A igualdade verificada é:

```
REVISAR = dicas automáticas + regras existentes em REVISAR + pendentes
```

A lista é ordenada por risco: primeiro os grupos cujas opções divergem em
recompensa, item ou fato lido por condição; depois os que divergem em
entrada de diário; por último os casos de continuação ou evidência
incompleta. A coluna `prioridade` registra essa ordem e `motivo` registra
a evidência correspondente.

<!-- pendentes:inicio -->
Primeiros **100** de **1934** grupos, do maior para o menor risco: primeiro recompensa, item ou fato lido; depois diário; por último continuação ou evidência incompleta.

| # | Prioridade | Origem | Arquivo / grupo | Motivo |
| ---: | ---: | --- | --- | --- |
| 1 | revisado_por_missao | cena | dakota_smith_defaut.scene.json · `22` | fato lido: holo_v_calls_dakota_end_activate |
| 2 | revisado_por_missao | cena | dyno_default.scene.json · `9` | fato lido: holo_v_calls_dino_end_activate |
| 3 | revisado_por_missao | cena | muamar_reyes_default.scene.json · `10` | fato lido: holo_v_calls_muamar_end_activate |
| 4 | revisado_por_missao | cena | mr_hands_default.scene.json · `9` | fato lido: holo_v_calls_mr_hands_end_activate, holo_v_calls_mr_hands_end_done |
| 5 | revisado_por_missao | cena | padre_default.scene.json · `9` | fato lido: holo_v_calls_padre_end_activate |
| 6 | 1 | cena | reggie_default.scene.json · `61` | recompensa; fato lido: holo_v_calls_reggie_end_activate, mq043_done |
| 7 | 1 | cena | wakako_okada_default.scene.json · `24` | fato lido: holo_v_calls_wakako_end_activate, q001_wakako_reward_given, q112_wakako_asked (+1) |
| 8 | revisado_por_missao | cena | ue_metro_02_station_v3.scene.json · `1` | fato lido: ue_metro_track_reverse |
| 9 | revisado_por_missao | cena | ue_metro_02_station_v3.scene.json · `3` | fato lido: ue_metro_enable_line_section_ui, ue_metro_track_reverse, ue_metro_track_selected |
| 10 | revisado_por_missao | cena | ue_metro_02_stations.scene.json · `9` | fato lido: ue_metro_active_station, ue_metro_track_selected |
| 11 | revisado_por_missao | cena | ue_metro_02_stations_v2.scene.json · `16` | fato lido: ue_metro_track_reverse, ue_metro_track_selected |
| 12 | revisado_por_missao | cena | thepassenger.scene.json · `1826` | fato lido: passenger_johnnyisaway |
| 13 | revisado_por_missao | cena | aaron_mccarlson_default.scene.json · `10` | fato lido: player_drunk |
| 14 | revisado_por_missao | cena | aaron_mccarlson_default.scene.json · `12` | fato lido: player_drunk |
| 15 | 1 | cena | dan_default.scene.json · `6` | fato lido: hil_06_car |
| 16 | revisado_por_missao | cena | tiny_mike_default.scene.json · `4` | fato lido: player_drunk |
| 17 | revisado_por_missao | cena | sts_bls_ina_06_01_hostage.scene.json · `21` | fato lido: #ina_06_objective_to_pick_up |
| 18 | revisado_por_missao | cena | sts_cct_dtn_03_main_scene.scene.json · `8` | item |
| 19 | 1 | cena | sts_cct_dtn_04_target_elimination.scene.json · `27` | fato lido: sts_cct_dtn_04_koch_run_away, sts_cct_dtn_04_koch_run_off |
| 20 | revisado_por_missao | cena | sts_hey_gle_01_tucker.scene.json · `4` | fato lido: gle_01_tucker_offer_refused |
| 21 | revisado_por_missao | cena | sts_hey_gle_04_bouncer.scene.json · `6` | fato lido: gle_04_authorized, gle_04_drink_with_bouncer |
| 22 | revisado_por_missao | cena | sts_hey_rey_01_03_gustavo.scene.json · `122` | fato lido: rey_01_start_combat |
| 23 | revisado_por_missao | cena | sts_hey_rey_06_receptionist.scene.json · `203` | fato lido: rey_06_go_to_the_morgue |
| 24 | 1 | cena | sts_hey_spr_01_padre_fixer_conversation.scene.json · `234` | fato lido: holo_v_calls_padre_end_activate |
| 25 | revisado_por_missao | cena | sts_pac_wwd_05_bouncer.scene.json · `6` | fato lido: wwd_05_logan_located |
| 26 | revisado_por_missao | cena | sts_std_arr_01_cleaner_new.scene.json · `6` | fato lido: arr_01_techie_fixer_room_talk |
| 27 | revisado_por_missao | cena | sts_std_arr_01_recepctionist_new.scene.json · `19` | fato lido: arr_01_talk_room |
| 28 | revisado_por_missao | cena | sts_std_arr_05_fox_talk.scene.json · `478` | fato lido: arr_05_tracking_device |
| 29 | revisado_por_missao | cena | sts_std_arr_05_fox_talk.scene.json · `73` | fato lido: arr_05_tracking_device |
| 30 | revisado_por_missao | cena | sts_std_arr_05_fox_talk.scene.json · `81` | fato lido: arr_05_tracking_device |
| 31 | revisado_por_missao | cena | sts_std_arr_12_pedro.scene.json · `313` | fato lido: arr_12_pickup_shard |
| 32 | revisado_por_missao | cena | sts_std_arr_12_pedro.scene.json · `318` | fato lido: arr_12_pickup_shard |
| 33 | revisado_por_missao | cena | sts_std_arr_12_pedro.scene.json · `323` | fato lido: arr_12_pickup_shard |
| 34 | revisado_por_missao | cena | sts_std_rcr_03_meeting_hayashi.scene.json · `240` | fato lido: #rcr_03_to_car |
| 35 | 1 | cena | sts_wat_kab_01_dirtboys.scene.json · `21` | fato lido: kab_01_entry_hinted |
| 36 | revisado_por_missao | cena | sts_wat_kab_01_tiny_mike.scene.json · `307` | fato lido: kab_01_fixer_ride_arrived, kab_01_tiny_mike_follow, sts_wat_kab_01_tiny_interrupted_by_combat |
| 37 | revisado_por_missao | cena | sts_wat_kab_01_tiny_mike_ground_floor.scene.json · `431` | fato lido: kab_01_mike_escort, kab_01_mike_follows_v |
| 38 | revisado_por_missao | cena | sts_wat_kab_02_scene.scene.json · `867` | fato lido: sts_wat_kab_02_patient_dead |
| 39 | revisado_por_missao | cena | sts_wat_kab_03_scene.scene.json · `727` | fato lido: kab_03_johnny, kab_03_peace |
| 40 | revisado_por_missao | cena | sts_wat_kab_04_give_the_shard.scene.json · `22` | fato lido: holo_v_calls_reggie_end_activate |
| 41 | revisado_por_missao | cena | sts_wat_kab_08_food_courier.scene.json · `10` | fato lido: sts_wat_kab_08_npc_persuaded |
| 42 | revisado_por_missao | cena | sts_wat_kab_08_food_courier.scene.json · `48` | fato lido: sts_wat_kab_08_npc_persuaded |
| 43 | revisado_por_missao | cena | sts_wat_lch_03_ricky_wu.scene.json · `15` | fato lido: lch_03_ricky_follow |
| 44 | revisado_por_missao | cena | sts_wat_nid_01_hal.scene.json · `15` | fato lido: nid_01_lie |
| 45 | revisado_por_missao | cena | sts_wat_nid_01_hal.scene.json · `67` | fato lido: nid_01_hal_rescued |
| 46 | revisado_por_missao | cena | sts_wat_nid_01_lizzie.scene.json · `110` | fato lido: nid_01_weak |
| 47 | revisado_por_missao | cena | sts_wbr_hil_07.scene.json · `178` | fato lido: hil_07_paid |
| 48 | revisado_por_missao | cena | sts_wbr_jpn_01_alex.scene.json · `22` | fato lido: jpn_01_know_alex, jpn_01_trunk_open |
| 49 | revisado_por_missao | cena | sts_wbr_jpn_01_meeting_sergei.scene.json · `8` | fato lido: jpn_01_garage_open, jpn_01_sergei_moves |
| 50 | revisado_por_missao | cena | sts_wbr_jpn_05_ren_cheng.scene.json · `212` | fato lido: jpn_05_nam_endings |
| 51 | revisado_por_missao | cena | sts_wbr_jpn_09_netrunner.scene.json · `152` | fato lido: jpn_09_leave_car |
| 52 | revisado_por_missao | cena | sts_wbr_jpn_09_netrunner.scene.json · `82` | fato lido: jpn_09_situation_known |
| 53 | 1 | cena | sts_wbr_jpn_09_netrunner.scene.json · `89` | fato lido: jpn_09_procedure_started, jpn_09_redirection_implemented |
| 54 | 1 | cena | cct_dtn_food_02.scene.json · `51` | fato lido: dtn_02_find |
| 55 | revisado_por_missao | cena | elcoyote_barman_default.scene.json · `7` | fato lido: holo_v_calls_pepe_end_activate |
| 56 | 1 | cena | wat_kab_foodshop_02.scene.json · `21` | fato lido: q004_meet_evelyn_scene |
| 57 | revisado_por_missao | cena | wat_kab_foodshop_02.scene.json · `76` | recompensa |
| 58 | revisado_por_missao | cena | wat_kab_foodshop_04.scene.json · `20` | fato lido: wat_kab_04_drinking_active |
| 59 | revisado_por_missao | cena | wat_kab_foodshop_04.scene.json · `394` | fato lido: wat_kab_04_drinking_active |
| 60 | revisado_por_missao | cena | wat_kab_foodshop_04.scene.json · `5` | fato lido: wat_kab_04_drinking_active |
| 61 | revisado_por_missao | cena | wat_kab_foodshop_04.scene.json · `532` | fato lido: wat_kab_04_drinking_active |
| 62 | 1 | cena | wat_kab_netrunner_01.scene.json · `183` | fato lido: q305_yoko_despawn_block |
| 63 | revisado_por_missao | cena | wat_kab_netrunner_01.scene.json · `44` | fato lido: codex_yoko, q001_vendor_tbug_line_active |
| 64 | 1 | cena | wat_kab_netrunner_01.scene.json · `779` | item; fato lido: q305_yoko_despawn_block |
| 65 | 1 | cena | wat_kab_ripperdoc_02.scene.json · `19` | fato lido: kab_ripperdoc_02_ripperdoc_exposed, wat_kab_ripperdoc_02_default_on |
| 66 | 1 | cena | wat_kab_ripperdoc_03_ok.scene.json · `5` | fato lido: sts_wat_kab_08_dave_located, sts_wat_kab_08_npc_persuaded |
| 67 | 1 | cena | wat_lch_foodshop_02.scene.json · `34` | item; fato lido: lch_05_alarm, lch_05_blackmaill, lch_05_have_eye (+1) |
| 68 | 1 | cena | wat_lch_gunsmith_01.scene.json · `177` | item; fato lido: q001_wilson_shop_tutorial_seen |
| 69 | 1 | cena | wat_lch_gunsmith_01.scene.json · `255` | item; fato lido: q001_wilson_shop_tutorial_seen |
| 70 | revisado_por_missao | cena | wat_lch_melee_01.scene.json · `3` | fato lido: mq025_quest_started |
| 71 | revisado_por_missao | cena | q201_05_cabin_day_7.scene.json · `1245` | fato lido: holo_v_calls_judy_end_activate, holo_v_calls_judy_end_done, q201_judy_call |
| 72 | revisado_por_missao | cena | q201_05_cabin_day_7.scene.json · `2190` | fato lido: holo_v_calls_river_end_activate, q201_river_call |
| 73 | revisado_por_missao | cena | q201_05_cabin_day_7.scene.json · `2214` | fato lido: holo_v_calls_kerry_end_activate, q201_kerry_call |
| 74 | revisado_por_missao | cena | q201_05_cabin_day_7.scene.json · `2234` | fato lido: holo_v_calls_panam_end_activate, holo_v_calls_panam_end_done, q201_panam_call |
| 75 | revisado_por_missao | cena | q201_05_cabin_day_7.scene.json · `2264` | fato lido: holo_v_calls_panam_end_activate, holo_v_calls_panam_end_done, q201_panam_call |
| 76 | revisado_por_missao | cena | q201_05_cabin_day_7.scene.json · `2273` | fato lido: holo_v_calls_victor_end_activate, q201_victor_call |
| 77 | revisado_por_missao | cena | q201_06_cabin_day_8_to_29.scene.json · `2407` | fato lido: q201_mirror_on |
| 78 | revisado_por_missao | cena | q203_04_delamain.scene.json · `120` | fato lido: q203_fact_begin_emmerick_texting |
| 79 | revisado_por_missao | cena | q203_04_delamain.scene.json · `44` | fato lido: q203_v_departs_with_delamain |
| 80 | revisado_por_missao | cena | q204_05_buying_guitar.scene.json · `16` | item |
| 81 | revisado_por_missao | cena | q204_05_buying_guitar.scene.json · `17` | item |
| 82 | revisado_por_missao | cena | q204_08_farewell.scene.json · `9` | item |
| 83 | revisado_por_missao | cena | q204_09_bus_station.scene.json · `138` | fato lido: q204_02_sad_words |
| 84 | revisado_por_missao | cena | q101_05_after_crash.scene.json · `300` | fato lido: holo_v_calls_delamain_end_activate, holo_v_calls_delamain_start_activate |
| 85 | 1 | cena | q101_08_takemura_v_room.scene.json · `711` | fato lido: q101_08_takemura_hmm |
| 86 | revisado_por_missao | cena | q101_08_takemura_v_room.scene.json · `775` | fato lido: tv_on |
| 87 | revisado_por_missao | cena | q103_05_panam_call.scene.json · `24` | fato lido: holo_v_calls_panam_end_activate, holo_v_calls_panam_end_done |
| 88 | revisado_por_missao | cena | q103_06_meet_panam.scene.json · `360` | fato lido: q103_panam_met |
| 89 | revisado_por_missao | cena | q103_15_roadhouse_bar.scene.json · `10` | fato lido: q103_kill_quest |
| 90 | revisado_por_missao | cena | q103_15_roadhouse_bar.scene.json · `146` | fato lido: q103_kill_quest |
| 91 | revisado_por_missao | cena | q103_15_roadhouse_bar.scene.json · `421` | fato lido: q103_kill_quest |
| 92 | revisado_por_missao | cena | q104_07_gas_station_chats.scene.json · `31` | fato lido: q104_owner_told_about_anders |
| 93 | revisado_por_missao | cena | q104_08_courier_talks.scene.json · `1419` | fato lido: sq032_sickness_glitch |
| 94 | revisado_por_missao | cena | q104_08_courier_talks.scene.json · `1687` | item |
| 95 | revisado_por_missao | cena | q105_chicken.scene.json · `100` | fato lido: q105_dollhouse_hostile |
| 96 | revisado_por_missao | cena | q105_chicken.scene.json · `179` | fato lido: q105_dollhouse_hostile |
| 97 | revisado_por_missao | cena | q105_chicken.scene.json · `267` | fato lido: q105_03_knows_about_tom, q105_dollhouse_tom |
| 98 | revisado_por_missao | cena | q105_chicken.scene.json · `296` | item |
| 99 | revisado_por_missao | cena | q105_chicken.scene.json · `306` | fato lido: q001_wakako_reward_given |
| 100 | revisado_por_missao | cena | q105_chicken.scene.json · `321` | fato lido: q110_butcher_shop_done |
<!-- pendentes:fim -->

## Auditoria dos DESCARTADO

<!-- descartado:inicio -->
### Regras existentes

- Grupos com regra existente: **299**.
- Grupos com regra existente em DESCARTADO: **0**.
- Grupos com regra existente ausentes da classificação: **0**.

### Missões do catálogo

- Missões na lista de 286 itens: **286**.
- Missões com pelo menos um grupo mapeado: **231**.
- Missões sem grupo de escolha mapeado: **55**.
- Missões com todos os grupos mapeados em DESCARTADO: **0**.

### Amostra de grupos sem alcance

Total de grupos em `opção única ou todas as saídas vazias`: **187**. Razões: opção única (184), sem opções (1), todas as saídas vazias (2).

| Origem | Arquivo / grupo | Razão | Opções |
| --- | --- | --- | ---: |
| cena | q115_02b_ripperdoc_roof.scene.json · `385` | opção única | 1 |
| cena | mq007_04_skippy_return.scene.json · `35` | opção única | 1 |
| cena | sq023_11_01a_after_chase.scene.json · `100` | opção única | 1 |
| cena | sts_ep1_01_final.scene.json · `213` | opção única | 1 |
| cena | sts_ep1_08_target_meeting.scene.json · `2224` | opção única | 1 |
| cena | q307_01_pickup.scene.json · `1479` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/carol/q305_ambush_gift/04_v_thanks_bye` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/delamain/sq025_divergent_found/all_returned_ch` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/delamain/sq025_scan_results/scan07_ch_posted` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/delamain_deep/sq025_deep_universe/sq025_deep04_ch_fuck` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/dex/q003_flathead_price/q003_02_ch_understood` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/el_cesar/cesar_msg_baby/cesar_ch_baby` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/emmerick/q203_taxi_ride/03_ch_delamain_ride` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/jim/hunt/00_start_ch_restart` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/jim/hunt/congratulations_ch2` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/judy/mq055_invite/02_00_ch_v_invite` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/judy/mq303_tool/08_ch_v_changed_mind` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/judy/q307_judy_pre_coma/q307_judy_pre_01_ch` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/judy/q307_judy_pre_coma/q307_judy_pre_04_b_ch` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/judy/q307_judy_pre_coma/q307_judy_pre_06_b_ch` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/kerry_eurodyne/mq055_invite/02_00_ch_v_invite` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/kerry_eurodyne/q302_rom_after_crash/26_ch_contact_later` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/kerry_eurodyne/q307_kerry_pre_coma/q307_kerry_pre_01_ch` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/kerry_eurodyne/q307_kerry_pre_coma/q307_kerry_pre_06_a_ch` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/kerry_eurodyne/q307_kerry_pre_coma/q307_kerry_pre_06_b_ch` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/kerry_eurodyne/sq011_flirt_kerry/sq011_02_ch_accept` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/kerry_eurodyne/sq011_henry/sq031_04_ch_working` | opção única | 1 |
| sms | cooked_journal.journal.json · `contacts/jefferson_peralez/sq006_finale/01_ch_jefferson_finale_truth` | sem opções | 0 |
| cena | q115_02_ripperdoc.scene.json · `1538` | todas as saídas vazias | 3 |
| cena | sq030_04_lake_dive_start.scene.json · `37` | todas as saídas vazias | 2 |
<!-- descartado:fim -->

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
- [Candidatas de dica](candidatas.md)
- [Auditoria da reclassificação de SMS](auditoria-sms.json)
- [Auditoria dos DESCARTADO](auditoria-descartado.json)
- [Regras existentes da v1.1.1](regras-existentes-299.json)
- [Critério](CRITERIO.md)
- [Inventário](INVENTARIO.md)
- [Fila de cobertura](FILA-DE-COBERTURA.md)
- [Roteiro de validação em jogo](TESTES-EM-JOGO.md)

<!-- pendencia:inicio -->Sem marcação = sem consequência confirmada; 444 grupos têm diferenças técnicas não avaliadas (pendentes.csv).<!-- pendencia:fim --> A conclusão se
limita à evidência que a análise encontrou para a indicação em jogo.
Compilação e auditoria estática fazem parte da entrega; a exibição em
todas as combinações de mods continua dependendo do roteiro de teste.

- Após o lote 83: 985 famílias restantes, 23 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 88: 981 famílias restantes, 32 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 93: 981 famílias restantes, 32 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 98: 981 famílias restantes, 32 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 103: 981 famílias restantes, 32 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 108: 981 famílias restantes, 32 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 113: 966 famílias restantes, 15 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 118: 966 famílias restantes, 15 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 123: 966 famílias restantes, 15 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 128: 966 famílias restantes, 15 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 133: 966 famílias restantes, 15 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 138: 966 famílias restantes, 15 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 143: 966 famílias restantes, 0 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 148: 966 famílias restantes, 0 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 153: 965 famílias restantes, 1 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 158: 962 famílias restantes, 4 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 163: 962 famílias restantes, 4 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 168: 962 famílias restantes, 4 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 173: 961 famílias restantes, 1 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 178: 950 famílias restantes, 13 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 183: 905 famílias restantes, 59 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 188: 855 famílias restantes, 109 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 193: 807 famílias restantes, 157 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 198: 770 famílias restantes, 194 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 203: 752 famílias restantes, 37 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 208: 721 famílias restantes, 84 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 213: 689 famílias restantes, 116 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 218: 646 famílias restantes, 186 grupos fechados nesta rodada, 0 dicas novas.

- Após o lote 223: 615 famílias restantes, 224 grupos fechados nesta rodada, 1 dica nova.

- Após o lote 228: 584 famílias restantes, 266 grupos fechados nesta rodada, 1 dica nova.

- Após o lote 235: 554 famílias e 742 grupos restantes. 0 dicas novas na rodada.

## Encerramento da passada por família

A fila do catálogo foi esgotada no lote 239. Os grupos estacionados mantêm sua
prioridade técnica em `pendentes.csv` e o motivo em `familias.csv`. Grupos
sem vínculo inequívoco com o catálogo estão em `issues-futuras.md`.
Os totais da passada estão em `estado.json`, na chave `passada_unica`.


- Lote 239 — 31 revisadas / 1 sem_consequencia / 0 coberta / 0 dica_nova / 30 estacionada / 0 restantes.

## Diagnóstico dos grupos estacionados

Foram diagnosticados 223 grupos de 52 missões. 2 fecharam, 132 são candidatos, 221 continuam estacionados e nenhuma dica foi aplicada.

Histograma a–e: a = 0, b = 2, c = 130, d = 2, e = 89.

O diagnóstico registra efeitos por ID e leitores em recursos exportados. Referências literais nos binários de scripts e TweakDB são registradas sem atribuir um leitor. A busca estática não resolve referências dinâmicas ou hash sem nome. As âncoras propostas são pares exclusivos no índice e precisam de validação da regra e das variantes antes de uso.

[Diagnóstico por grupo](estacionados-diagnostico.csv) · [Candidatas e âncoras propostas](estacionados-candidatas.csv)

A verificação por texto de execução em PT-BR e EN confirmou pares exclusivos em 106 candidatas. 10 dependem de âncora condicional. Em 26 candidatas, a exclusividade segue sem comprovação. A comparação com regras de legenda existentes usou a oferta completa do menu e não cobre marcadores de objetivos ou regras em etapas anteriores. [Verificação de âncoras](estacionados-ancoras.csv)

O [rastreio de continuações](estacionados-continuacoes.csv) revisou 6 nós, fechou os dois menus de abertura que convergem em Roads to Redemption e Spy in the Jungle e manteve 219 grupos estacionados no total.

O segundo rastreio verificou 6 menus e fechou 4 com leituras restritas à apresentação ou a réplicas da própria cena. Restam 215 grupos estacionados.

## Rodada de dicas de nível 1

Aplicados três destaques em PT-BR e EN: menus 704 e 740 do confronto de Rinder, que mantêm a conversa e a missão opcional disponíveis, e menu 5464 em Lucretia My Reflection, que mantém aberta a campanha da expansão. As opções de saída executam os fatos de encerramento nos nós 508 e 192, respectivamente.

Restam 212 grupos estacionados. As dicas estão registradas como pendentes de teste em jogo.

## Pyramid Song — sequência do píer

O menu 1287 agora destaca a continuação para a cabana, em PT-BR e EN. A variante de confirmação no menu 159 já tem regra. O bônus de exploração lê os mesmos dois objetivos nos dois caminhos. O mod BeWithYou instalado tem entradas para a ligação no menu 203, incluindo a opção de flerte condicional. O menu do píer 1287 não tem essa entrada.

Em The Hunt, o menu 198 diferencia a tentativa de acesso direto ao computador e a busca da senha. A tentativa direta depende de condição de atributo. Em Every Breath You Take, o menu 53 diferencia combate imediato, mas a análise não confirmou desbloqueio de conteúdo de nível 1 ou 2 depois dessa escolha. Ambos seguem estacionados.

Restam 211 grupos estacionados. A nova dica ainda aguarda teste em jogo.

## Talent Academy — abertura da negociação

O destaque do menu 24 leva ao menu 1440 e mantém abertas as propostas posteriores. A alternativa grava a recusa no nó 994, com leitores nas fases posteriores da academia e do estádio. O destaque preserva a possibilidade de negociar, deixando a escolha final com o jogador.

A rodada acumulou 5 dicas pendentes de teste em jogo. Restam 210 grupos estacionados.

A revisão seguinte verificou 8 menus. Fechou 3 no encerramento de I Fought the Law, com a mesma recompensa e avanço. Em Heroes, a oferenda do cinto libera um prêmio de Padre cuja composição ainda precisa ser confirmada. Restam 207 grupos estacionados.

A varredura de cenas em lote fechou 33 grupos por convergência verificada ou cobertura do mod BeWithYou. Restam 174 grupos estacionados.
No epílogo Where is My Mind?, o menu 154 da cena q201_08_cabin_day_30_takemura continua aberto para inclusão de aviso neutro. Suas opções escrevem q201_ice e q201_earth, e a segunda é lida pela fase final do jogo. O menu usa IDs diferentes da variante já destacada.

A mesma revisão fechou mais 9 menus de conversa, calibração e apresentação. O saldo após o lote é de 165 grupos.

O lote seguinte fechou 34 grupos após cruzar caminhos da cena e da fase, incluindo adiamentos recuperáveis e rotas de transporte. O saldo após o lote é de 131 grupos.

O lote seguinte fechou 11 grupos após cruzar caminhos da cena e da fase, incluindo ligações recuperáveis e diálogos de contexto. O saldo após o lote é de 120 grupos.

Continuam aguardando aplicação as lacunas confirmadas em The Hunt (menus 127 e 305 do jantar), Run This Town (menus 47 e 640 da conversa com Jago) e Every Breath You Take (menus 804 e 810 da investigação). O rastreio identificou saídas que podem encerrar uma oportunidade ou iniciar confronto; esses grupos ficam no saldo.

A checagem de entradas ativas fechou mais 7 grupos. Restam 113 grupos estacionados.

O rastreio em conjunto das visitas aos apartamentos fechou mais 13 grupos. Restam 100 grupos estacionados.

Dois menus de contexto de Ronald em Lucretia My Reflection foram fechados após o rastreio de suas leituras locais e das mensagens. A sessão de publicação termina com 98 grupos estacionados. As cinco dicas publicadas continuam pendentes de teste em jogo.

A revisão de 32 grupos em lote fechou menus inativos, respostas convergentes e adiamentos recuperáveis. O saldo é de 66 grupos.

Ainda sem regra neste lote: em Treating Symptoms, os menus 15/536/583/629 de sts_ep1_12_final_scene permitem abortar a conversa e iniciar combate antes da decisão que preserva a missão posterior. Em Raymond Chandler Evening, o menu 104 de mq040_01_bar aceita retomar uma recusa inicial, mas a recusa definitiva chega à saída refused_quest e ao nó 72 de falha no diário. Esses pontos continuam no saldo.

O lote confirmou 23 grupos sem perda persistente. Inclui os menus de travessia em Mikoshi, que preservam as duas saídas do epílogo em cada estado anterior conferido. Restam 43 grupos estacionados.

Entre os pontos ainda aguardando regra estão Boat Drinks, menu 11, com recusa ligada à falha da missão, e Beat on the Brat em Arroyo, menu 137, com diferença entre encerrar e abrir o confronto que permite obter a arma icônica. As cinco dicas anteriores continuam registradas como pendentes de teste em jogo.

## Triagem dos 43 grupos restantes

Os vereditos, os IDs e as âncoras bilíngues estão no [rastreio de continuações](estacionados-continuacoes.csv). A exclusividade foi verificada no índice de opções, incluindo as duas variantes esperadas da conversa com Jago. Raymond Chandler Evening depende da visibilidade de uma âncora condicional.

Foram confirmados 14 candidatos a destaque e 2 para aviso neutro. A análise também registrou 23 diferenças locais, objetivos opcionais, custos ou recompensas comuns. 3 grupos ainda exigem evidência de resultado e um SMS foi movido para fora do escopo. Permanecem 42 grupos estacionados.

Dos três casos antes inconclusivos, a oferta de Fred ficou classificada como condição de pagamento comum: ouvir a proposta dá acesso à escolha posterior, e o prêmio da vitória continua o mesmo. Em Heroes, o registro mantém o prêmio sem detalhar as concessões. Em Every Breath You Take, o socket vazio da opção de silêncio exige observação em jogo. Restam dois casos sem resultado completo e 42 grupos estacionados. [Guia da luta](https://www.powerpyx.com/cyberpunk-2077-beat-on-the-brat-walkthrough/)

## Aplicação do lote de destaques

As 14 candidatas a destaque e as 2 candidatas a aviso neutro da triagem receberam regra em `DialogueHints.reds`, em PT-BR e EN, com guarda pela opção alternativa do mesmo menu. São 15 dicas cobrindo 16 grupos: a conversa com Jago usa uma única regra nos menus 47 e 640, porque as opções são as mesmas nos dois nós.

Em Beat on the Brat de Arroyo, o menu 137 passa a destacar a provocação após a vitória, que abre o combate da saída 34 e a arma icônica; a família ficou registrada como nível 2, por item único. Em Every Breath You Take, os menus 804 e 810 destacam as perguntas que mantêm a investigação aberta, enquanto sacar arma força o confronto antes de confirmar o suspeito. Em Raymond Chandler Evening, o menu 104 destaca ouvir a proposta com guarda em OR, porque a recusa definitiva só acontece na etapa seguinte. Em The Hunt, os menus 127 e 305 destacam aceitar e permanecer no jantar; a recusa encerra o trecho e chega à entrada Failed. Em Boat Drinks, o menu 11 destaca aceitar o convite do cruzero, cuja recusa usa End_no_go e aciona a falha no porto.

Em Pyramid Song, o menu 841 destaca ficar, que segue por 842/927 e abre o objetivo de dormir. Em Gig: Treating Symptoms, os menus 15/536/583/629 destacam manter a negociação, porque encerrar inicia o combate no nó 214 e bloqueia a via que preserva a missão posterior. Em Run This Town, os menus 47 e 640 destacam pedir prova a Jago, que grava mq304_know_where_bennett_meeting e libera o encontro opcional. Where is My Mind? no menu 154 e Run This Town no menu 65 receberam o aviso neutro Escolha de história: as opções gravam fatos de apoio diferentes, sem recompensa demonstrável.

Os 16 grupos saíram de `pendentes.csv` e entraram em `automaticas.json`, e as 13 famílias correspondentes passaram de `estacionada` para `dica_nova`. O rastreio de continuações fica em 189 fechados e 26 grupos estacionados, com a fila em prioridade 173/57/307 e a conferência fechando em 2373 = 69 + 310 + 1994. Os dois casos de observação em jogo foram resolvidos na seção seguinte. As 15 dicas novas somam-se às 5 já publicadas e ficam como 20 pendentes de teste em jogo, em PT-BR e EN.

## Encerramento da triagem dos estacionados

As duas pendências de observação em jogo foram resolvidas por dados do próprio jogo. Em Heroes, menu 551 de `sq018_03_funeral`, o cinto é consumido pelo nó 1523 e grava `sq018_03_belt_ofrenda`, lido apenas na fala de Padre. No REDmod, `QuestRewards.sq018_03_funeral_padre` só repete `DeviceContentAssignment.sq018`, que define escala de NPC; não concede item, moeda, XP, receita ou conquista. O grupo fecha sem consequência.

Em Every Breath You Take, menu 1180 de `mq028_02_park`, a opção de silêncio tem socket de saída vazio, como os encerramentos de conversa do corpus: o ramo termina sem gravar fato. A outra opção grava `mq028_wrong_target=1` e reativa objetivos que outros nós da mesma cena já ativam. Em `mq028_finished`, os ramos True e False do fato levam à mesma sequência `mq028_dead` e convergem em `mq028_dead_08_stalker`, mudando apenas a primeira mensagem telefônica (`06_ch_wrong` / `06b_ch_whaat`). O grupo fecha sem consequência.

Com isso, nenhum grupo aguarda decisão. Os 24 grupos mantidos têm veredito de consequência local, custo, recompensa comum, objetivo opcional ou efeito temporário; nenhum fecha conteúdo, recompensa ou rota posterior, então não recebem dica. O rastreio fica em 217 revisados, 191 fechados e 24 mantidos sem dica.

## Romance da Panam e continuação de Sinnerman

Dois grupos prioritários receberam regra nova em `DialogueHints.reds`, em PT-BR e EN, com guarda pela alternativa do mesmo menu.

Em Queen of the Highway, menu 603 de `sq027_04_preparations_panam`, a resposta "Not doing it for free." / "Não tô fazendo de graça." grava `sq027_04_reward=1`. Esse fato esconde as opções de romance do menu 395 de `sq027_04a_camping`, inclusive "[Scooch closer] Gotten kinda cold." / "[Achegar-se.] Tô meio com frio.". A dica avisa que cobrar fecha o romance com a Panam e só aparece quando "Wanna see how it plays out." / "Quero ver onde isso vai dar." está no mesmo menu.

Em Sinnerman, menu 26 de `sq023_11_01a_after_chase`, a recusa "Not about to go anywhere with you." / "Não vou pra lugar nenhum com você." não ativa o objetivo `14_join_joshua` e encerra a missão. A dica avisa que recusar encerra a missão e suas continuações, com guarda em "Why me?" / "Por que eu?".

Também foram detalhadas regras que já existiam em duas missões. Em Last Login, os menus 106 e 113 agora explicam o desconto permanente de 20% com o ripperdoc, em vez de mostrar apenas o ícone. Em Eye for an Eye, os menus 22 e 69 agora explicam que aceitar o acordo abre o cofre e as salas trancadas. Essas missões já estavam contadas como regras existentes; apenas os textos ficaram explícitos.

Os dois grupos novos saíram de `pendentes.csv` e entraram em `automaticas.json`, e as famílias `08a5f8253ef4` e `038522eee413` passaram de `fora_do_escopo` para `dica_nova`. A conferência fica em 2373 = 71 + 310 + 1992, com a fila em prioridade 171/57/307.

## Mensagens de Ronald em Lucretia My Reflection

O menu `q302_05_bar#839` ficou fechado como sem consequência. Os tópicos
de bairro gravam `q302_ronald_messages_enabled`, e a única leitura
externa da flag é a pausa `1072` de `q302_ronald_tree.questphase`, que
encaminha às mensagens de Ronald sem abrir contrato, objetivo ou
recompensa. A pergunta paga do mesmo menu cobra 5 edinhos para seguir
os cabos em 1046 e não fecha as outras entradas. A família
`6e1f7193bde4` passou de `estacionada` para `sem_consequencia`, e o
rastreio de continuações fica em 218 revisados, 192 fechados e 23
grupos estacionados.

## Conversa padrão de Joss

O lote 240 fechou quatro grupos de `joss_default.scene.json` (nós 6, 195,
249 e 354) como sem consequência. É a conversa padrão de Joss depois da
holochamada: todas as opções terminam na saída `holo_out` e só gravam os
fatos de controle da chamada. A resposta "Must be hard for you alone" do
nó 195 grava ainda `sq021_dd_joss_turned`, fato que só aparece nos
arquivos de cena e não tem leitor em nenhuma fase exportada.
`holo_v_calls_joss_end_activate` é lido apenas pelas pausas de
`joss_holocall.questphase`, que escolhem a variante da chamada, e
`holo_v_calls_joss_end_done` é zerado por `holocall_bugfixing.questphase`.
As famílias `ef06f963aa23` e `4e286f83b744` passaram de `fora_do_escopo`
para `sem_consequencia`, e a fila cai para 166 grupos em prioridade 1.

## Balcão do food shop de Kabuki

O lote 241 fechou três grupos de `wat_kab_foodshop_04.scene.json` (nós 5,
20 e 532). O menu alterna beber, sentar no balcão, conversar com Jotaro
e pedir braindance, mas todas as opções alcançam o mesmo conjunto de nós
e ações. `wat_kab_04_drinking_active` é lido apenas pela pausa de
`kabuki_vendors.questphase` que controla a bebida no balcão. As famílias
`667dc4503a4e` e `d47982528492` passaram de `fora_do_escopo` para
`sem_consequencia`, e a fila cai para 163 grupos em prioridade 1.

## Perguntas às bonecas do Dollhouse

O lote 242 fechou quatro grupos de `q105_03a_dollhouse_doll_01` e
`q105_03a_dollhouse_doll_02` (nós 1275, 1526, 723 e 799). Os menus
perguntam sobre Tom, o incidente, o local e Woodman, mas as saídas de
cada grupo convergem em `clear`/`doll_done` ou `clear2`/`hostile_done`.
Em `q105_dollhouse_dolls.questphase`, `q105_03_knows_about_tom` só
alimenta o XOR de encerramento da fase, e sua saída `True` está
desconectada; `q105_evelyn_accident` e `q105_doll_hostile_woodman` não
têm leitor. As famílias `27da01143648` e `711514114880` passaram de
`fora_do_escopo` para `sem_consequencia`, e a fila cai para 159 grupos em
prioridade 1.

## Interrogatório de Fingers

O lote 243 fechou dois grupos de `q105_06a_fingers_escape.scene.json`
(nós 439 e 787). Pressionar Fingers ou esperar leva à mesma saída
`interrogation`; a opção de esperar só grava `q105_06a_wait`, lido pela
pausa `GreaterOrEqual` que libera a fala seguinte de
`q105_fingers.questphase`. `q105_06a_asked_evelyn` e
`q105_06a_prostitute_facial_start` não têm leitor. As famílias
`398dfe422469` e `20ab544aee79` passaram de `fora_do_escopo` para
`sem_consequencia`, e a fila cai para 157 grupos em prioridade 1.

## Encontro com Jackie no prólogo Nomad

O lote 244 fechou dois grupos de `q000_nomad_03_jackie.scene.json`
(nós 305 e 355). Carregar o carro, perguntar o que há dentro ou pedir um
carro termina na mesma saída e passa pelo nó 670, que grava
`q000_jackie_char_entry`; esse fato só é lido por
`character_entries.questphase` para registrar a entrada de Jackie no
diário, e `q000_asked_cargo` não tem leitor. A família `b2344b90a3f6`
passou de `fora_do_escopo` para `sem_consequencia`, e a fila cai para 155
grupos em prioridade 1.

## Brinde no AV de Last Caress

O lote 245 fechou o grupo 38 de `q113_05_av_flight.scene.json`. Terminar
o champanhe, largar a taça ou perguntar se algo é reversível termina em
`q113_05_flight_out`; `player_drunk` só controla os efeitos de embriaguez
em `persistent_content.questphase` e `q113_fligt_fluff_done` não tem
leitor. A família `3a3fb42dcea3` passou de `fora_do_escopo` para
`sem_consequencia`, e a fila cai para 154 grupos em prioridade 1.

## Conversa padrão da Misty

O lote 246 fechou dois grupos de `misty_default.scene.json` (nós 4 e
3407). Os tópicos de conversa e a leitura de tarô retornam ao mesmo menu
e terminam em `holo_end`; a escolha do naipe do grafite só libera a arte
da parede em `mq033_tarot.questphase`, sem item, objetivo ou rota. As
famílias `cc4ab109e61d` e `546357f29ae6` passaram de `fora_do_escopo`
para `sem_consequencia`, e a fila cai para 152 grupos em prioridade 1.

## Conversa padrão da Mama Welles

O lote 247 fechou o grupo 4 de `mama_welles_default.scene.json`. Os
assuntos do bar retornam ao mesmo menu e a saída `Holocall_out` encerra a
conversa; `holo_v_calls_mama_welles_end_activate` só escolhe a variante da
holochamada em `mama_welles_holocall.questphase`. A família
`07e627b4f414` passou de `fora_do_escopo` para `sem_consequencia`, e a
fila cai para 151 grupos em prioridade 1.

## Conversa padrão do Saul

O lote 248 fechou o grupo 9 de `saul_default.scene.json`. As três
respostas alcançam o mesmo conjunto de nós e a saída `holo_out`;
`saul_dd_in_call` só é lido por `default_dialogs.questphase` e o fato de
holochamada só escolhe a variante da ligação. A família `358d3f871090`
passou de `fora_do_escopo` para `sem_consequencia`, e a fila cai para 150
grupos em prioridade 1.

## Conversa padrão do Takemura

O lote 249 fechou o grupo 6 de `takemura_default.scene.json`. Os assuntos
da ligação alcançam o mesmo conjunto de nós e terminam em `End 0`, com a
opção de despedida apenas encerrando a conversa. `q112_wakako_drive_talked`
controla a conversa no carro e a flag de holochamada só escolhe a variante
da ligação. A família `15965c72da59` passou de `fora_do_escopo` para
`sem_consequencia`, e a fila cai para 149 grupos em prioridade 1.

## Balcão do El Coyote Cojo

O lote 250 fechou o grupo 7 de `elcoyote_barman_default.scene.json`.
Bebida, fofocas e conversa sobre Jackie e Mama Welles retornam ao mesmo
menu e terminam em `Holocall_out`; a fase de Pepe apenas grava os fatos de
início e fim da holochamada. A família `3e4b0a862b60` passou de
`fora_do_escopo` para `sem_consequencia`, e a fila cai para 148 grupos em
prioridade 1.

## Conversa padrão do Tiny Mike

O lote 251 fechou o grupo 4 de `tiny_mike_default.scene.json`. Ajuda,
braço, irmão e bebida alcançam o mesmo conjunto de nós e a saída
`bye_v_out`; `player_drunk` só controla a embriaguez em
`persistent_content.questphase` e `sts_tiny_mike_whisky_sips` só conta os
goles. A família `58fce1d356d4` passou de `fora_do_escopo` para
`sem_consequencia`, e a fila cai para 147 grupos em prioridade 1.

## Tutorial de VR e passageiro

O lote 252 fechou dois grupos: `q000_vr_tutorial` (nó 10439) e
`thepassenger` (nó 1826). Aceitar ou pular o aquecimento de VR só decide
se o tutorial roda — `q000_vr_tutorial_skipped` é lido apenas por
`bugfixing` e `tutorial_replay` — e as respostas ao Johnny no carro
encerram o assunto, com `passenger_johnnyisaway` lido só pela fase do
passageiro. As famílias `825b23a32db2` e `72cb4da84921` passaram de
`fora_do_escopo` para `sem_consequencia`, e a fila cai para 145 grupos em
prioridade 1.

## Ligações padrão da Judy e do Kerry

O lote 253 fechou dois grupos: `judy_default` (nó 1543) e `kerry_default`
(nó 61). Na ligação da Judy, desligar ou dizer que precisa ir encerram a
chamada. Na conversa do Kerry, todos os assuntos — inclusive o
cumprimento com beijo — alcançam o mesmo conjunto de nós, e só a
despedida encerra antes. As famílias `acba2e99cb42` e `26f1ed887708`
passaram de `fora_do_escopo` para `sem_consequencia`, e a fila cai para
143 grupos em prioridade 1.

## Conversa com Johnny em Nighthawks

O lote 254 fechou dois grupos de `q303_02_nighthawks.scene.json` (nós
7134 e 7140). As falas sobre amizade, dever e o passado dos soldados
alcançam o mesmo conjunto de nós; só as saídas encerram a conversa.
`q303_johnny_tree_talk_done` só é lido pelo metajournal e `radio_on` só
alterna o rádio. A família `213e90fe3c1c` passou de `fora_do_escopo` para
`sem_consequencia`, e a fila cai para 141 grupos em prioridade 1.

## Armaria de Corpo Plaza

O lote 255 fechou o grupo 47 de `cz_con_gunsmith_01.scene.json`. Comprar
armas, conversar com o vendedor ou elogiar a música alcançam o mesmo
conjunto de nós; `cz_con_gunsmith_01_guitar_destroyed` só pausa a animação
do violão na fase de vendedores. A família `bd715f545177` passou de
`fora_do_escopo` para `sem_consequencia`, e a fila cai para 140 grupos em
prioridade 1.

## Treinador de luta de Longshore

O lote 256 fechou o grupo 3 de `wat_lch_melee_01.scene.json`. Loja e
conversas sobre as lutas alcançam o mesmo conjunto de nós, e os fatos de
provocação do treinador não têm leitor. A família `a6f4aa5777eb` passou
de `fora_do_escopo` para `sem_consequencia`, e a fila cai para 139 grupos
em prioridade 1.

## Suborno no bar de Lizzie

O lote 257 fechou o grupo 76 de `wat_kab_foodshop_02.scene.json`. Subornar
o atendente ou perguntar sobre Evelyn alcança o mesmo conjunto de nós, e o
suborno é devolvido por `QuestRewards.q004_mateo_refund`, sem prejuízo
persistente. A família `ec6bc0aee997` passou de `fora_do_escopo` para
`sem_consequencia`, e a fila cai para 138 grupos em prioridade 1.

## Cruzamento do catálogo

O item 15 de [missões abertas](missoes-abertas.md) foi fechado com uma
correção na conta, não com uma nova varredura de cenas. O `baseid` do
catálogo não é sempre o código da missão: há nomes internos
(`02_sickness`, `07_nc_underground`, `courier_intro`) e sufixos
(`mq062_clampdown`, `sts_wbr_jpn_03`). A auditoria agora extrai os
prefixos `q`, `mq`, `sq`, `sts` e `sa_ep1`, aplica uma tabela curta de
nomes internos conferidos e também aceita cenas nomeadas pelo `baseid`.

O resultado passa de 207 para **231** missões com grupo mapeado e de 79
para **55** sem grupo próprio. Os 19 títulos que saíram primeiro da lista
são Beat on the Brat (três variantes), Clampdown, Coin Operated Boy,
Ezekiel Saw the Wheel, Freedom, Motorbreath, Nocturne Op55N1, Only Pain,
Phantom Liberty, Small Man Big Mouth, The Beast In Me, The Distance, os
quatro Welcome Home e Where Eagles Dare. Uma segunda conferência leu o
campo `base_id` (com underscore) e o `baseid` embutido no template bruto
e retirou mais cinco: Over the Edge, I Can See Clearly Now,
One Way or Another, Space Oddity e Spray Paint (60 → 55). Addicted To
Chaos recuperou o código `wst_ep1_04`, mas continua na lista por não ter
cena exportada.

Dos 55 restantes, 17 já têm regra instalada ou constam da tabela de
implementados (lembretes de objetivo, compra ou coleta) e 38 não têm
grupo selecionável no índice. As 55 foram conferidas também nas cenas
exportadas: seis têm apenas nós de escolha de opção única, 26 têm cena
sem nó de escolha e 23 não têm cena sob o prefixo. Nenhuma missão ficou
sem explicação. A contagem é por menu: a cena `q115_02b_ripperdoc_roof`,
por exemplo, conta para Nocturne e para o contrato que usa o mesmo grupo.

Reprodução:

```
python3 tools/audit_descartado.py <relatório> ../cyberpunk_choice_groups.json cyberpunk_quests_choices_db.json
python3 tools/render_status.py estado.json README.md RELATORIO.md FILA-DE-COBERTURA.md ISSUE-ACOMPANHAMENTO.md INVENTARIO.md
```

## Túmulo do Johnny: rota da Rogue e final secreto

A conversa no túmulo de Chippin' In (`sq031_05_grave`) decide se a rota da Rogue continua. Os menus 605 e 624 têm uma opção de recusa e uma de continuar; a recusa encerra a cena sem gravar `sq032_johnny_friend`, e é esse fato que libera o ramo "Let's hear this plan." → "[Attack Arasaka Tower]" no rooftop de `q115_02b_ripperdoc_roof`.

Na prática, recusar a segunda chance de Johnny manda V para Kerry: Blistering Love não aparece, e os finais O Sol (com a Rogue) e o final secreto ficam fechados de forma permanente. As dicas novas avisam disso em PT-BR e EN, com guarda na opção de continuar do mesmo menu ("What do you want from me?" / "O que você quer de mim?" e "OK. But as second chances go, this is your last." / "Tá, mas essa vai ser a sua última segunda chance.").

Os grupos 605 e 624 saíram de `pendentes.csv` e entraram em `automaticas.json`; as famílias `bd1cc738d25f` e `b67497d98da3` passaram para `dica_nova`. O grupo 676, que dividia a assinatura com 605, foi separado da família porque as duas opções convergem e ele segue na fila como continuação sem ação diferenciada. A conferência fica em 2373 = 73 + 310 + 1990, com a fila em prioridade 137/57/306.

## Terraço do Kerry: o beijo que abre o romance

Em I Don't Wanna Hear It / Off the Leash, a conversa no terraço (`sq017_18_premiere`) é a única cena que grava `sq017_kerry_kiss`. O beijo libera a fase de romance de `sq028_kerry_romance` (a saída de barco em Boat Drinks), o encontro na lancha, o item de memorabilia e a conquista "To Bad Decisions!". Sem o fato, a condição `sq017_kerry_kiss >= 1` em `sq028_02_cruiser` mantém o romance fechado, e não há segunda chance em outra cena.

Os menus 204 e 458 oferecem o beijo como opção destacada e uma recusa no mesmo menu. As dicas novas, em PT-BR e EN, avisam o custo da recusa e usam como guarda o próprio beijo (`[Kiss Kerry] Yes.` / `[Beijar Kerry.] Sim.` e `[Kiss] Hold you to that.` / `[Beijar.] Assim espero.`), então só aparecem quando o romance está disponível — com V de corpo ou voz femininos Kerry recusa o beijo e o menu não exibe a opção.

Os grupos 204 e 458 saíram de `pendentes.csv` e entraram em `automaticas.json`; a família `d31a5376dca4` passou para `dica_nova`. A conferência fica em 2373 = 75 + 310 + 1988, com a fila em prioridade 135/57/306.

## Black Steel In The Hour of Chaos: qual trilha-rede você chama

Na rota do Reed, a ligação para escolher o trilha-rede (`q305_01_holocalls_to_netrunner`) decide o que V recebe antes da emboscada. Cada contato tem um menu com aceitar e recusar no mesmo grupo, e a recusa é a guarda das dicas novas:

- **Sandra Dorsett** (grupo 758): entrega os dados e pede um trojan plantado na MaxTac.
- **Carol Emeka** (grupo 825): não entrega os dados; manda uma arma ou um quickhack, então ainda é preciso outro contato.
- **Chang-Hoon Nam** (grupo 1369): entrega os dados, mas o hack deixa ele sem fala e ele sai de Night City.
- **Nix** (grupo 389, `nix_default`): entrega os dados e um Self-ICE lendário (`Items.AdvancedSelfIceLegendary`).
- **Mr. Hands / Yoko** (grupo 811): o pagamento de €$15.000 marca `q305_01_netrunner_picked_Mr_Hands` e abre o caminho das Lâminas Mantis da MaxTac, entregues depois da emboscada quando as coordenadas são enviadas.

As dicas avisam o custo ou a recompensa de cada contato em PT-BR e EN, sem recomendar uma rota: a escolha depende de qual item o jogador quer. Os grupos 758, 825, 1369, 389 e 811 saíram de `pendentes.csv` e entraram em `automaticas.json`; as famílias `08fb5e6cc72d`, `ec0e6e59e082`, `e95be2b95f6c`, `82abb76dec85` e `fc120d0c3488` passaram para `dica_nova`. A conferência fica em 2373 = 80 + 310 + 1983, com a fila em prioridade 130/57/306.

A auditoria continua sem vazamento, com 761 legendas conferidas e os dois conflitos já conhecidos em `mq040_01_bar`.

## The Killing Moon: entregar Songbird à FIA

No grupo 284 de `q306_10_finale`, guardar a arma e aceitar a proposta de Reed entrega Songbird à FIA; ainda é possível negociar a cura nos diálogos seguintes. A dica PT-BR/EN explicita essa consequência. O grupo saiu da fila e entrou em `automaticas.json`; a família compartilhada foi dividida, deixando o grupo 1075 pendente para análise própria. A conferência fica em 2373 = 115 + 310 + 1948, com a fila em prioridade 106/54/303/1485.

A tela do jogo ainda não foi conferida. A auditoria de legendas mantém os dois conflitos potenciais já conhecidos em `mq040_01_bar`.

## Automatic Love: perguntar por Evelyn no Dollhouse

No grupo 653 de `q105_03b_dollhouse_tom`, perguntar por Evelyn como não cliente grava a busca por ela e avança a investigação. A dica foi adicionada em PT-BR/EN e o grupo saiu da fila; os grupos com a mesma assinatura foram separados para avaliação individual. A conferência fica em 2373 = 116 + 310 + 1947, com a fila em prioridade 106/54/302/1485. A tela do jogo não foi conferida.

## The Beast in Me: escolher o carro da corrida

No grupo 323 de `sq024_04_city_race`, “Mine” define o carro chamado por V para a corrida de City Center; “Yours” usa o carro de Claire. A fase da corrida lê `sq024_city_use_v_car` para decidir a rota do veículo, e o diálogo completo confirma as duas opções. A dica PT-BR/EN foi adicionada; a família ficou separada porque este é o único grupo pendente nela. A conferência fica em 2373 = 117 + 310 + 1946, com a fila em prioridade 105/54/302/1485. A tela do jogo não foi conferida.

## A Like Supreme: tirar Nancy do Totentanz

No grupo 1150 de `sq011_07b_thugs`, dizer que Kerry mandou V faz Brick liberar Nancy e abre o trecho de escoltá-la para fora. O grafo grava os objetivos de escolta no diário, e o diálogo confirma que Brick deixa Nancy ir. A dica PT-BR/EN foi adicionada e a família isolada. A conferência fica em 2373 = 118 + 310 + 1945, com a fila em prioridade 104/54/302/1485. A tela do jogo não foi conferida.

## The Beast in Me: aceitar ser motorista da Claire

No grupo 209 de `sq024_01a_claire_garage`, aceitar ser motorista registra o encontro com Claire e abre a sequência de corridas; a resposta alternativa recusa a oferta. A transcrição mostra a aceitação levando ao convite de Claire, e o grafo grava `sq024_claire_met`. A dica PT-BR/EN foi adicionada. A conferência fica em 2373 = 119 + 310 + 1944, com a fila em prioridade 103/54/302/1485. A tela do jogo não foi conferida.

## Disasterpiece: perguntar a Woodman por Evelyn

No grupo 454 de `q105_03c_dollhouse_woodman`, dizer que está procurando Evelyn abre os objetivos de interrogatório de Woodman e avança a busca no diário. A dica só descreve esse avanço; não promete uma rota pacífica ou evita combate. O grupo saiu da fila e a família foi isolada. A conferência fica em 2373 = 120 + 310 + 1943, com a fila em prioridade 103/53/302/1485. A tela do jogo não foi conferida.

## The Killing Moon: desafiar Reed no espaçoporto

No grupo 1075 de `q306_10_finale`, responder “That an order?” escala o impasse com Reed. O grafo inclui ações de arma direcionadas a Reed, e há risco de Reed atirar em V se o confronto prosseguir. A dica descreve esse risco sem afirmar que a fala sozinha determina a morte. O grupo saiu da fila, separado da família de #284. A conferência fica em 2373 = 121 + 310 + 1942, com a fila em prioridade 103/53/301/1485. A tela do jogo não foi conferida.


## Woodman e corridas da Claire — lote otimizado

No grupo 367 de `q105_03c_dollhouse_woodman`, exigir “Name and address” grava `q105_woodman_fight_engaged` e inicia o confronto; a dica avisa a briga. Nos grupos 411 de `sq024_02_santo_domingo_race` e 282 de `sq024_05_big_race`, escolher o próprio carro define o veículo de V para as corridas de Santo Domingo e final; optar pela Beast usa o carro de Claire. Os três grupos saíram da fila e as famílias foram isoladas para estes nós. A conferência fica em 2373 = 124 + 310 + 1939, com a fila em prioridade 100/53/301/1485. A tela do jogo não foi conferida.


## Voodoo Boys e impasse com Reed

No grupo 1545 de `q303_03_voodoo_boys`, procurar outra entrada grava `q303_vdb_combat_with_intro_guards` e inicia o combate com os guardas; conversar com eles segue sem essa ação. No grupo 4111 de `q303_08_reed_conversation`, chamar os amigos de Reed de presas fáceis grava `q303_lobby_combat_provoked_tech_guy` e provoca o técnico no saguão. As duas dicas PT-BR/EN entraram e as famílias foram separadas para esses nós. A conferência fica em 2373 = 126 + 310 + 1937, com a fila em prioridade 98/53/301/1485. A tela do jogo não foi conferida.

## Disasterpiece: comprar o XBD clandestino

No grupo 666 de `q105_04c_braindance_dealer`, abrir a compra do XBD e adquiri-lo ativa a pista que Judy usa para localizar o estúdio. O grafo registra a descoberta do braindance e o objetivo de compra; a dica explica a função da gravação sem afirmar que apenas abrir o inventário completa a transação. O grupo saiu da fila e a família foi isolada. A conferência fica em 2373 = 127 + 310 + 1936, com a fila em prioridade 97/53/301/1485. A tela do jogo não foi conferida.

## Phantom Liberty: desconectar compromete a célula

No grupo 726 de `q306_04_meeting_contact`, desconectar grava `q306_fail_cell_busted` e marca a câmera como vista; desligar as câmeras é a rota alternativa. A dica avisa que jacking out aciona detecção e compromete a célula. O grupo saiu da fila e a família foi isolada. A conferência fica em 2373 = 128 + 310 + 1935, com a fila em prioridade 96/53/301/1485. A tela do jogo não foi conferida.

## Sinnerman: perguntar o que está acontecendo na casa da Gloria

No grupo 420 de `sq023_04_glorias_house`, perguntar o que está acontecendo encerra a etapa: o grafo define `sq023_quest_time_ends` e `sq023_crew_gh_despawned` e registra o objetivo `sq023_fail_gh`. A dica PT-BR/EN avisa que a equipe do BD vai embora e a etapa falha. A família foi marcada como coberta para este grupo. A conferência fica em 2373 = 129 + 310 + 1934, com a fila em prioridade 95/53/301/1485. A tela do jogo não foi conferida.

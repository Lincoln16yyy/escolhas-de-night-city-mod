module EscolhasDeNightCity

@wrapMethod(QuestTrackerObjectiveLogicController)
public func SetData(title: script_ref<String>, optional: Bool, tracked: Bool, current: Int32, total: Int32, objective: wref<JournalQuestObjective>, ignoreIntroAnimation: Bool) -> Void {
  wrappedMethod(title, optional, tracked, current, total, objective, ignoreIntroAnimation);

  if !IsDefined(objective) {
    return;
  }

  let description = objective.GetDescription();
  let text = inkTextRef.GetText(this.m_objectiveTitle);

  switch description {
    // Addicted to Chaos: the garage code is in Rinder's messages.
    case "LocKey#87069":
    case "Story-ep1-journal-quests-minor_quest-wst_ep1_04-Go_to_rinders_garage_description":
      if Equals(text, "Vá para o esconderijo do Rinder.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira no SMS o código para abrir a garagem.");
      } else if Equals(text, "Go to Rinder’s stash.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check your texts for the garage code.");
      }
      break;

    // Dazed and Confused: the twin shoot leaves the motorcycle outside.
    case "LocKey#87091":
    case "Story-ep1-journal-quests-minor_quest-mq303_addict-02_twin_gift_description":
      if Equals(text, "Vá para o Brainporium para pegar o presente da Lina.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure do lado de fora.");
      } else if Equals(text, "Go to the Brainporium to collect Lina's gift.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Look outside.");
      }
      break;

    // Fixer, Merc, Soldier, Spy: avoid alarms to preserve the optional bonus.
    case "LocKey#12891":
      if Equals(text, "Vá para a cobertura de Mikhail Akulov.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Saia do hotel sem disparar o alarme para ganhar o bônus.");
      } else if Equals(text, "Go to Mikhail Akulov's penthouse.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Leave the hotel without raising the alarm to earn the bonus.");
      }
      break;

    // Sr. Ladrillo's Private Collection: avoid detection to earn the bonus.
    case "LocKey#11482":
      if Equals(text, "Roube o material comprometedor da Dicky Twister.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Saia sem ser detectado para ganhar o bônus.");
      } else if Equals(text, "Steal the compromising material from within Dicky Twister.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Leave undetected to earn the bonus.");
      }
      break;

    // A Shrine Defiled: preserve the optional stealth bonus.
    case "LocKey#13104":
      if Equals(text, "Coloque a escuta dentro do salão do santuário.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Saia sem ser detectado para ganhar o bônus.");
      } else if Equals(text, "Place the wiretap inside the shrine's main hall.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Avoid detection until you leave to earn the bonus.");
      }
      break;

    // Bloodsport: preserve the optional stealth bonus.
    case "LocKey#12964":
      if Equals(text, "Descubra onde o Roh está sendo mantido como refém.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Resgate o Roh sem disparar o alarme para ganhar o bônus.");
      } else if Equals(text, "Find out where Roh is being held.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Rescue Roh without raising the alarm to earn the bonus.");
      }
      break;

    // Breaking News: preserve the optional stealth bonus.
    case "LocKey#12768":
      if Equals(text, "Encontre-se com o Ted Fox.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Instale o rastreador e saia sem ser detectado para ganhar o bônus.");
      } else if Equals(text, "Meet with Ted Fox.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Plant the tracker and get out undetected to earn the bonus.");
      }
      break;

    // The Frolics of Councilwoman Cole
    case "LocKey#12586":
      if Equals(text, "Vá para as docas.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Saia das docas sem ser detectado para ganhar o bônus.");
      } else if Equals(text, "Go to the docks.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Stay undetected until you leave to earn the bonus.");
      }
      break;

    // Welcome to America, Comrade
    case "LocKey#12947":
      if Equals(text, "Coloque o rastreador GPS no veículo.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Saia sem ser detectado para ganhar o bônus.");
      } else if Equals(text, "Plant the GPS tracker on the vehicle.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Leave undetected to earn the bonus.");
      }
      break;

    // Treating Symptoms
    case "LocKey#79790":
    case "Story-ep1-journal-quests-street_stories-sts_ep1_12-Find_target_description1":
      if Equals(text, "Encontre o Milko Alexis.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure a chave da sala trancada na mesa do fornecedor.");
      } else if Equals(text, "Find Milko Alexis.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Look for the storage key on the supplier’s desk.");
      }
      break;

    // Queen of the Highway: Nash can drop the iconic rifle on this route.
    case "LocKey#12250":
      if Equals(text, "Derrote os Raffen Shiv.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se Nash estiver entre eles, recolha o fuzil icônico após a luta.");
      } else if Equals(text, "Defeat the Raffen Shiv.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " If Nash is among them, loot his iconic rifle after the fight.");
      }
      break;

    // Ex-Factor: Maiko's office contains an optional iconic weapon.
    case "LocKey#12201":
      if Equals(text, "Fale com a Maiko.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure a pistola icônica no escritório antes de sair.");
      } else if Equals(text, "Talk to Maiko.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the office for the iconic pistol before leaving.");
      }
      break;

    // The Damned: the storage room requires the key from Treating Symptoms.
    case "LocKey#89018":
    case "Story-ep1-journal-quests-main_quest-q303_baron-04f_reach_baron_description":
      if Equals(text, "Chegue ao Slider.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Com a chave de Treating Symptoms, procure a arma na sala trancada.");
      } else if Equals(text, "Reach Slider.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " If you have the Treating Symptoms key, check the locked room for a weapon.");
      }
      break;

    // Dog Eat Dog: collect the capacity shard before leaving the garage.
    case "LocKey#81765":
    case "Story-ep1-journal-quests-main_quest-q301_crash-Enter_stadium_elevator_description":
      if Equals(text, "Entre no elevador.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Antes de subir, procure o fragmento de capacidade na van do setor 6B.");
      } else if Equals(text, "Enter the elevator.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Before going up, check the van in sector 6B for the capacity shard.");
      }
      break;

    // Double Life: finishing the job closes the optional rollercoaster quest.
    case "LocKey#8827":
      if Equals(text, "Encontre-se com a Judy.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se quiser fazer a missão da montanha-russa, vá antes de concluir esta.");
      } else if Equals(text, "Meet with Judy.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Do the rollercoaster quest first if you still want to play it.");
      }
      break;

    // Push It to the Limit: the post-delivery conversation opens vehicle contracts.
    case "LocKey#88425":
    case "Story-ep1-journal-quests-sandbox_activities-courier_test-Intro_talk_with_muamar_description":
      if Equals(text, "Fale com El Capitan.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Termine a conversa para liberar as entregas de veículos.");
      } else if Equals(text, "Talk to El Capitan.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Finish the conversation to unlock vehicle contracts.");
      }
      break;

    // Spellbound: speaking to Nix first keeps the reimbursement available.
    case "LocKey#10225":
      if Equals(text, "Fale com o Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Fale com ele antes de abrir o anúncio para manter o reembolso.");
      } else if Equals(text, "Talk to Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Talk to him before opening the listing to keep reimbursement available.");
      }
      break;

    // Spellbound: Corpo V has a bargaining option at the purchase.
    case "LocKey#10231":
      if Equals(text, "Fale com R3n0.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " O passado Corporativo pode baixar o preço do livro.");
      } else if Equals(text, "Talk to R3n0.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " The Corpo lifepath can lower the price of the book.");
      }
      break;

    // Sweet Dreams: the player can ask for a refund before using Stefan's player.
    case "LocKey#10493":
      if Equals(text, "Pergunte ao Stefan sobre a ND.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Você pode pedir reembolso em vez de pagar pelo aparelho dele.");
      } else if Equals(text, "Ask Stefan about the corrupted BD.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " You can ask for a refund instead of paying to use his player.");
      }
      break;
    // Spellbound: decrypt the shard before turning it in.
    case "LocKey#10242":
      if Equals(text, "Fale novamente com o Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Decodifique o livro no menu de cacos antes da entrega. Inteligência pode aumentar o pagamento.");
      } else if Equals(text, "Return to Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Decrypt the book in the Shards menu before turning it in. Intelligence can raise the payment.");
      }
      break;

    // Killing in the Name: the objective is shared by the different bot outcomes.
    case "LocKey#10295":
      if Equals(text, "Decida o que fazer com o vidente.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Desligar tira o site do ar. Deixar como está ou reprogramar mantém o site ativo.");
      } else if Equals(text, "Decide what to do with the fortuneteller bot.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Turning it off takes the site offline. Leaving it alone or reprogramming it keeps the site up.");
      }
      break;
    // Firestarter: collect stored gear during the escape.
    case "LocKey#84525":
    case "Story-ep1-journal-quests-main_quest-q304_stadium-00_get_your_gear_description":
      if Equals(text, "Pegue seu equipamento no armário.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pegue agora para evitar pagar pela recuperação depois.");
      } else if Equals(text, "Retrieve your gear from the locker.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Take it now to avoid paying for recovery later.");
      }
      break;

    // Clampdown: signal the route that saves the inmates before using the server.
    case "LocKey#98709":
      if Equals(text, "Invada o servidor do chip Reaper.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Siga o plano do King para poupar os detentos.");
      } else if Equals(text, "Jack into the Reaper chip server.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Follow King's plan to spare the inmates.");
      }
      break;

    // Freedom: leaving costs the chance to obtain the vehicle.
    case "LocKey#96553":
      if Equals(text, "Siga o Caliburn \"Mordred\" se quiser roubá-lo.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se for embora agora, perde a chance de obter o carro.");
      } else if Equals(text, "Follow the Caliburn \"Mordred\" if you want to steal it.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Leaving now costs the chance to get the car.");
      }
      break;
    // Freedom: whitelisting avoids police attention when taking the car.
    case "LocKey#97207":
      if Equals(text, "Conecte-se ao servidor para se adicionar à lista de usuários autorizados do Caliburn \"Mordred\".") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Faça isso antes de pegar o carro para evitar a perseguição.");
      } else if Equals(text, "Connect to the server to add yourself to the user whitelist for the Caliburn \"Mordred\".") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Do this before taking the car to avoid police pursuit.");
      }
      break;
    // Epistrophy: destroying a cab can end the chain.
    case "LocKey#12089":
    case "LocKey#12094":
    case "LocKey#12101":
    case "LocKey#12108":
    case "LocKey#12114":
    case "LocKey#12119":
    case "LocKey#12126":
      if Equals(text, "Encontre o táxi Delamain em Wellsprings.")
        || Equals(text, "Encontre o táxi Delamain em North Oak.")
        || Equals(text, "Encontre o táxi Delamain em Coastview.")
        || Equals(text, "Encontre o táxi Delamain no Rancho Coronado.")
        || Equals(text, "Encontre o táxi Delamain na Zona Norte.")
        || Equals(text, "Encontre o táxi Delamain nas Terras Baldias.")
        || Equals(text, "Encontre o táxi Delamain no Glen.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Destruir um táxi pode encerrar a sequência de missões.");
      } else if Equals(text, "Find the Delamain cab in Wellsprings.")
        || Equals(text, "Find the Delamain cab in North Oak.")
        || Equals(text, "Find the Delamain cab in Coastview.")
        || Equals(text, "Find the Delamain cab in Rancho Coronado.")
        || Equals(text, "Find the Delamain cab in Northside.")
        || Equals(text, "Find the Delamain cab in the Badlands.")
        || Equals(text, "Find the Delamain cab in the Glen.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Destroying a cab can end the quest chain.");
      }
      break;
    // War Pigs: the peaceful resolution and the weapon are different outcomes.
    case "LocKey#10536":
      if Equals(text, "Enfrente o Frank.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Dá para resolver na conversa. A pistola icônica fica com ele se for poupado.");
      } else if Equals(text, "Confront Frank.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " A peaceful resolution is possible. Frank keeps the iconic pistol if spared.");
      }
      break;
    // Riders on the Storm: keep the rescue available by meeting promptly.
    case "LocKey#10136":
    case "LocKey#10137":
      if Equals(text, "Encontre-se com a Panam.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Vá direto ao encontro para não perder o resgate.");
      } else if Equals(text, "Meet with Panam.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Go straight to the meeting to keep the rescue available.");
      }
      break;

    // Rebel! Rebel!: leaving Kerry behind ends the quest chain.
    case "LocKey#11769":
      if Equals(text, "Leve o Kerry para o endereço recebido.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Termine o trajeto com o Kerry para preservar as próximas missões.");
      } else if Equals(text, "Take Kerry to the given address.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Finish the drive with Kerry to keep his later jobs available.");
      }
      break;
    // Second Conflict: collect the optional weapon at Denny's pool.
    case "LocKey#11673":
      if Equals(text, "Fale com a Denny e o Henry.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure o taco icônico na piscina antes de sair.");
      } else if Equals(text, "Talk to Denny and Henry.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the pool for the iconic bat before leaving.");
      }
      break;

    // Riders on the Storm: Mitch's follow-up is available for a limited window.
    case "LocKey#10167":
      if Equals(text, "Pegue o fuzil de precisão.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Depois, procure o Mitch antes de avançar com a Panam.");
      } else if Equals(text, "Take the sniper rifle.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Then find Mitch before progressing with Panam.");
      }
      break;

    // Riders on the Storm: highlight loot during the rescue.
    case "LocKey#10143":
      if Equals(text, "Encontre o Saul.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Uma arma icônica está com o caçador dos Espectros perto da entrada principal.");
      } else if Equals(text, "Find Saul.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " The Wraiths' Boss Hunter near the main entrance carries an iconic weapon.");
      }
      break;

    // Pisces: the office contains a katana the romance mod does not mark.
    case "LocKey#12198":
      if Equals(text, "Vá para o escritório do Hiromi") || Equals(text, "Vá para o escritório do Hiromi.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure a katana icônica no expositor do escritório.");
      } else if Equals(text, "Get into Hiromi's office.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Look for the iconic katana on display in the office.");
      }
      break;
    // For Whom the Bell Tolls: the loadout includes Prejudice.
    case "LocKey#9248":
      if Equals(text, "Equipe-se.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira o fuzil icônico junto ao equipamento.");
      } else if Equals(text, "Gear up.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the gear for the iconic rifle.");
      }
      break;

    // Knockin' on Heaven's Door: the jungle has an optional iconic weapon.
    case "LocKey#9266":
      if Equals(text, "Encontre a autoridade no comando.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure a pá icônica na área da selva antes de sair.");
      } else if Equals(text, "Find the commanding officer.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Look for the iconic spade in the jungle before leaving.");
      }
      break;

    // Knockin' on Heaven's Door: pick up Pride before connecting.
    case "LocKey#11043":
      if Equals(text, "Chegue no ponto de acesso da Mikoshi.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pegue a pistola perto de Rogue e o token antes de conectar.");
      } else if Equals(text, "Get to the Mikoshi Access Point.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pick up the pistol near Rogue and the access token before connecting.");
      }
      break;

    // After Smasher's fight, loot the access token before connecting.
    case "LocKey#9241":
    case "LocKey#9962":
      if Equals(text, "Vá até o ponto de acesso da Mikoshi.") || Equals(text, "Chegue ao ponto de acesso da Mikoshi.") || Equals(text, "Chegue no ponto de acesso da Mikoshi.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pegue o token de acesso do Smasher antes de conectar.");
      } else if Equals(text, "Get to the Mikoshi Access Point.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Loot Smasher's access token before connecting.");
      }
      break;
    // We Gotta Live Together: the optional contest awards Amnesty.
    case "LocKey#9161":
    case "LocKey#9167":
      if Equals(text, "Fale com os nômades.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " A disputa de tiro do Cassidy rende uma arma icônica.");
      } else if Equals(text, "Talk to the nomads.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Cassidy's shooting contest awards an iconic weapon.");
      }
      break;

    // Who Wants to Live Forever: keep the ending available at Reed's first message.
    case "LocKey#92043":
    case "Story-ep1-journal-quests-main_quest-q307_before_tomorrow-000_read_reed_text_description":
      if Equals(text, "Leia a mensagem do Reed.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Aceite a ajuda para manter essa rota aberta.");
      } else if Equals(text, "Read Reed's message.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Accept his help to keep this route open.");
      }
      break;

    // Changes: this objective explicitly identifies Johnny's perspective.
    case "LocKey#34398":
      if Equals(text, "Entre no poço para voltar ao corpo da V.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Johnny fica com o corpo.");
      } else if Equals(text, "Enter the well to return to V's body.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Johnny keeps the body.");
      }
      break;
    case "LocKey#86580":
    case "Story-ep1-journal-quests-minor_quest-wst_ep1_11_bill_meeting-Talk_bill_description":
      if Equals(text, "Fale com o Bill.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Recuse o pagamento para liberar a loja.");
      } else if Equals(text, "Talk to Bill.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Decline the payment to unlock his shop.");
      }
      break;

    case "LocKey#88235":
    case "Story-ep1-journal-quests-sandbox_activities-courier_outro_dock-Save_daniels_description":
      if Equals(text, "Salve o Daniels.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Voltar salva o Daniels, mas parte da carga sofre danos.");
      } else if Equals(text, "Save Daniels.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Going back saves Daniels, but some of the cargo gets damaged.");
      }
      break;
    // Shoot to Thrill
    case "LocKey#10114":
      if Equals(text, "Vá para o stand de tiro do Wilson.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " O primeiro lugar rende uma pistola icônica.");
      } else if Equals(text, "Go to Wilson's shooting range.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " First place earns an iconic pistol.");
      }
      break;

    // Raymond Chandler Evening
    case "LocKey#10524":
      if Equals(text, "Siga a esposa do Pepe a uma distância segura.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se ela notar você, a investigação termina.");
      } else if Equals(text, "Follow Pepe's wife from a safe distance.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " If she spots you, the investigation ends.");
      }
      break;
    // Burning Desire / Night Moves: delaying the ride can fail the rescue.
    case "LocKey#10193":
      if Equals(text, "Leve o homem desnorteado ao medicânico.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Vá direto. Demorar ou abandonar a corrida pode encerrar a missão.");
      } else if Equals(text, "Take the distressed man to a ripperdoc.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Go straight there. Delaying or abandoning the ride can end the job.");
      }
      break;
    case "LocKey#12633":
      if Equals(text, "Procure as barras de escândio.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Com Habilidade Técnica, você pode negociar com o El Gallo antes de pegar as barras.");
      } else if Equals(text, "Look for the scandium rods.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " With Technical Ability, you can negotiate with El Gallo before taking the rods.");
      }
      break;

    case "LocKey#13073":
      if Equals(text, "Entre no cassino.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Você pode passar pelo segurança sem pagar se entrar sem ser visto.");
      } else if Equals(text, "Enter the casino.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " You can sneak past the guard without paying.");
      }
      break;
    // Concrete Cage Trap
    case "LocKey#10176":
      if Equals(text, "Dê o inalador para o Marquinho.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira a pia do banheiro para pegar a arma icônica antes de sair.");
      } else if Equals(text, "Give the inhaler to Tiny Mike.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the bathroom sink for his iconic weapon before leaving.");
      }
      break;

    // Occupational Hazard
    case "LocKey#12988":
      if Equals(text, "Neutralize o ciberpsicopata.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Neutralize a Anna antes de abrir o contêiner onde o Hal está escondido.");
      } else if Equals(text, "Neutralize the cyberpsycho.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Stop Anna before opening the container where Hal is hiding.");
      }
      break;
    // Monster Hunt
    case "LocKey#12921":
      if Equals(text, "Encontre o Jotaro.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Entregue o Jotaro vivo para obter um bônus.");
      } else if Equals(text, "Find Jotaro.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Deliver Jotaro alive for a bonus.");
      }
      break;

    // Hippocratic Oath
    case "LocKey#12880":
      if Equals(text, "Fale com a Lucy Thackery.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Ajude a Lucy com o sangue sintético para preservar a vida do paciente.");
      } else if Equals(text, "Talk to Lucy Thackery.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Help Lucy with the synthetic blood to save her patient.");
      }
      break;

    // Shark in the Water
    case "LocKey#12910":
      if Equals(text, "Neutralize o Blake.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " A entrega com vida muda a reação da Regina.");
      } else if Equals(text, "Neutralize Blake.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Delivering Blake alive changes Regina’s reaction.");
      }
      break;
    // Sweet Dreams: recover the player's equipment before leaving the hideout.
    case "LocKey#10497":
    case "LocKey#10498":
      if Equals(text, "Encontre e recupere o equipamento.") || Equals(text, "Recupere o equipamento.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira o armário na sala principal antes de sair.");
      } else if Equals(text, "Find and retrieve the equipment.") || Equals(text, "Retrieve the equipment.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the locker in the main room before leaving.");
      }
      break;

    // Big in Japan: the reward is picked up at the handoff.
    case "LocKey#10516":
      if Equals(text, "Fale com o Dennis.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pegue a katana icônica antes de sair.");
      } else if Equals(text, "Talk to Dennis.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pick up the iconic katana before leaving.");
      }
      break;
    // Guinea Pigs
    case "LocKey#12577":
      if Equals(text, "Vá para o 19º andar.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se V for Nômade, converse com a recepção para desbloquear uma fala em outro contrato.");
      } else if Equals(text, "Reach the 19th floor.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " If V is a Nomad, speak to the clerk to unlock dialogue in another gig.");
      }
      break;

    // Fortunate Son: preserve the fallback even when the skill check appears locked.
    case "LocKey#10325":
      if Equals(text, "Confronte o funcionário do hospital.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se o teste de Inteligência estiver bloqueado, poupe o funcionário.");
      } else if Equals(text, "Confront the hospital employee.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " If the Intelligence check is locked, spare the employee.");
      }
      break;

    // Every Breath You Take
    case "LocKey#10442":
      if Equals(text, "Encontre o perseguidor e não deixe a Blue Moon se ferir.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Observe a mulher de verde antes da passarela.");
      } else if Equals(text, "Find the stalker and don't let Blue Moon get hurt.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Watch for the woman in green before the footbridge.");
      }
      break;
    // Guinea Pigs: a nonlethal takedown opens the extraction route.
    case "LocKey#12575":
      if Equals(text, "Neutralize a Joanne Koch.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se poupar a Koch, você pode entregá-la viva pelo terraço.");
      } else if Equals(text, "Neutralize Joanne Koch.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Spare Koch to extract her alive via the roof.");
      }
      break;
    // Family Matters: the computer gives access to evidence for the optional objective.
    case "LocKey#12862":
      if Equals(text, "Descubra o que aconteceu com a Juliet.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Acesse a câmera do porão pelo computador perto do cofre.");
      } else if Equals(text, "Find out what happened to Juliet.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Access the basement camera from the computer near the safe.");
      }
      break;
    // Flying Drugs: a Technical Ability interaction preserves stealth.
    case "LocKey#12449":
      if Equals(text, "Destrua a antena.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Use Habilidade Técnica para cortar a energia sem alertar os guardas.");
      } else if Equals(text, "Destroy the antenna.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Use Technical Ability to cut power without alerting the guards.");
      }
      break;
    // Goodbye, Night City: nonlethal takedowns preserve the bonus.
    case "LocKey#27336":
      if Equals(text, "Não mate ninguém da Militech.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Neutralizações não letais preservam o bônus.");
      } else if Equals(text, "Do not kill any Militech personnel.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Nonlethal takedowns preserve the bonus.");
      }
      break;
    // Sparring Partner: buying the bot is optional.
    case "LocKey#12532":
      if Equals(text, "Encontre o robô quebrado.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Para manter a loja e economizar, pegue os dados sem alertar o vendedor.");
      } else if Equals(text, "Find the broken bot.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " To keep the shop and save money, get the data without alerting the vendor.");
      }
      break;
    // The Union Strikes Back: Rogue prefers a nonlethal extraction.
    case "LocKey#12819":
      if Equals(text, "Encontre o Vic Vega.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " A Rogue prefere que você entregue o Vega vivo e poupe os demais.");
      } else if Equals(text, "Find Vic Vega.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Rogue prefers Vega alive and everyone else unharmed.");
      }
      break;
    // Serious Side Effects: the technician can open the optional room.
    case "LocKey#12743":
      if Equals(text, "Vá para o quarto 103 e descubra o que aconteceu com o Booker.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se a porta estiver trancada, peça ajuda ao técnico no corredor.");
      } else if Equals(text, "Go to room 103 and find out what happened to Booker.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " If the door is locked, ask the technician in the hall for help.");
      }
      break;
    // Hacking the Hacker: clarify the optional objective and its location.
    case "LocKey#27479":
      if Equals(text, "Mate o Lucius.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Objetivo de bônus. Procure na sala do computador.");
      } else if Equals(text, "Kill Lucius.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Bonus objective. Look in the computer room.");
      }
      break;
    // Getting Warmer: cool BugBear before disconnecting her.
    case "LocKey#12686":
      if Equals(text, "Pegue o resfriador.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Está na pia do banheiro. Use antes de desconectar a BugBear.");
      } else if Equals(text, "Take coolant.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the bathroom sink. Use it before disconnecting BugBear.");
      }
      break;
    // On a Tight Leash: the upstairs computer contains the bonus evidence.
    case "LocKey#12694":
      if Equals(text, "Descubra por que a Polícia de Night City largou a investigação.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Leia a mensagem no computador perto do José Luis e conte ao Padre quem está por trás do caso.");
      } else if Equals(text, "Find out why the NCPD dropped the investigation.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Read the message on the computer near José Luis and tell Padre who is behind it.");
      }
      break;
    // No Fixers: delivering Iris's vehicle adds a bonus.
    case "LocKey#12484":
      if Equals(text, "Recupere o carro da Iris.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Leve o carro até a garagem da Dakota para receber um bônus.");
      } else if Equals(text, "Retrieve Iris's car.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Deliver it to Dakota's garage for a bonus.");
      }
      break;
    // Only Pain: leaving before speaking to the corpo fails the job.
    case "LocKey#10056":
      if Equals(text, "Acorde o corpe.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Converse com ele antes de sair para concluir a missão.");
      } else if Equals(text, "Wake the corpo.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Speak to him before leaving to complete the job.");
      }
      break;
    // Playing for Keeps: retrieving the implant directly keeps the bar available.
    case "LocKey#12971":
      if Equals(text, "Encontre o implante do Jacob Lamb.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pegue o implante no depósito para manter acesso ao bar.");
      } else if Equals(text, "Find Jacob Lamb's implant.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Take the implant from storage to keep access to the bar.");
      }
      break;
    // Psychofan: the bedroom suitcase holds an optional collectible.
    case "LocKey#12609":
      if Equals(text, "Encontre a guitarra do Kerry Eurodyne.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure a calça do Johnny na mala do quarto de cima.");
      } else if Equals(text, "Find Kerry Eurodyne's guitar.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the upstairs bedroom suitcase for Johnny's pants.");
      }
      break;
    // Until Death Do Us Part: the office computer can help preserve the stealth bonus.
    case "LocKey#13056":
      if Equals(text, "Encontre o escritório do Gutierrez.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Reinicie a segurança pelo computador para facilitar a saída sem alarme.");
      } else if Equals(text, "Find Gutierrez's office.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Reset security from the computer to help leave without an alarm.");
      }
      break;
    // Family Heirloom: the locker contains loot beyond the recording.
    case "LocKey#13064":
      if Equals(text, "Encontre a gravação da Samurai.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " No mesmo armário estão os sapatos do Johnny e as chaves do carro que rende um bônus.");
      } else if Equals(text, "Find the bootleg recording of Samurai.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " The same locker holds Johnny's shoes and the keys to the optional car delivery.");
      }
      break;
    // Heroes: the iconic loot appears after the ceremony, on a return visit.
    case "LocKey#11812":
      if Equals(text, "Participe da ofrenda.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Volte ao altar um dia depois para pegar as pistolas icônicas.");
      } else if Equals(text, "Take part in the ofrenda.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Return to the altar a day later for the iconic pistols.");
      }
      break;
    // You Know My Name: cash in the chips before leaving the venue.
    case "LocKey#92250":
    case "Story-ep1-journal-quests-main_quest-q303_songbird-09b_cash_out_description":
      if Equals(text, "Retire seu lucro.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Troque as fichas por edinhos no caixa antes de sair.");
      } else if Equals(text, "Cash out your winnings.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Trade your chips for eddies at the cashier before leaving.");
      }
      break;
    // Birds with Broken Wings: optional character scenes before the next operation.
    case "LocKey#79419":
    case "LocKey#84371":
    case "LocKey#88746":
    case "Story-ep1-journal-quests-main_quest-q304_stadium-01_go_to_meeting_spot_description":
    case "Story-ep1-journal-quests-main_quest-q304_stadium-01_go_to_meeting_spot_description0":
    case "Story-ep1-journal-quests-main_quest-q304_stadium-01_go_to_meeting_spot_2nd_description":
      if Equals(text, "Encontre com a Songbird entre 20h e 6h.") || Equals(text, "Encontre com a Songbird entre 23h e 1h.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " A conversa opcional dá contexto para uma decisão posterior.");
      } else if Equals(text, "Meet Songbird between 8:00 PM and 6:00 AM.") || Equals(text, "Meet Songbird between 11:00 PM and 1:00 AM.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " This optional conversation gives context for a later decision.");
      }
      break;

    case "LocKey#84409":
    case "Story-ep1-journal-quests-main_quest-q304_stadium-01_meet_alex_at_bar_description":
      if Equals(text, "Encontre-se com a Alex na Moth.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Vá antes da próxima operação para ver a conversa opcional.");
      } else if Equals(text, "Meet Alex at The Moth.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Go before the next operation to see the optional conversation.");
      }
      break;
    // Get It Together: examining the case and taking the pistol are distinct actions.
    case "LocKey#85162":
    case "Story-ep1-journal-quests-main_quest-q303_songbird-05b_majesty_description":
      if Equals(text, "Examine o conteúdo da caixa.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pegue a pistola icônica antes de sair.");
      } else if Equals(text, "Examine the contents of the box.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Take the iconic pistol before leaving.");
      }
      break;
    // This Corrosion: explain the trade-off when both plans are available.
    case "LocKey#89291":
      if Equals(text, "Use o componente decodificado para criar um dos itens: Erebus ou Militech Canto Mk.6.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " O componente é consumido. Escolha entre a submetralhadora e o cyberdeck.");
      } else if Equals(text, "Use the decrypted component to craft a single item: Erebus or Militech Canto Mk.6.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Crafting consumes the component. Choose between the SMG and the cyberdeck.");
      }
      break;
    // Somewhat Damaged: remind the player before leaving each blueprint area.
    case "LocKey#85112":
    case "Story-ep1-journal-quests-main_quest-q305_prison_convoy-11_Go_to_inner_bunker_description":
      if Equals(text, "Passe pelo portão do setor 3.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira a Manutenção para pegar o projeto da Erebus antes de atravessar.");
      } else if Equals(text, "Go through the gate to Sector 3.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check Maintenance for the Erebus blueprint before crossing.");
      }
      break;

    case "LocKey#85127":
    case "Story-ep1-journal-quests-main_quest-q305_prison_convoy-04a_find_neural_description":
      if Equals(text, "Encontre a sala da rede neural.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure o projeto do Canto na sala de Prototipagem Experimental.");
      } else if Equals(text, "Find the Neural Network Room.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Look for the Canto blueprint in Experimental Prototyping.");
      }
      break;

    case "LocKey#85155":
    case "Story-ep1-journal-quests-main_quest-q305_prison_convoy-Go_to_core_description":
      if Equals(text, "Entre no núcleo.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Pegue o componente do Cerberus caído antes de entrar.");
      } else if Equals(text, "Enter the core.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Take the component from the fallen Cerberus before entering.");
      }
      break;
    // Black Steel in the Hour of Chaos: explain the offers on each contact objective.
    case "LocKey#85011":
    case "Story-ep1-journal-quests-main_quest-q305_prison_convoy-Call_nix_description":
      if Equals(text, "Ligue para o Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Essa rota pode render o implante Self-ICE.");
      } else if Equals(text, "Call Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " This route can provide Self-ICE cyberware.");
      }
      break;

    case "LocKey#85013":
    case "Story-ep1-journal-quests-main_quest-q305_prison_convoy-Call_sandra_description":
      if Equals(text, "Ligue de volta para a Sandra.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Essa rota abre um objetivo opcional de hack rápido.");
      } else if Equals(text, "Call Sandra back.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " This route opens an optional quickhack objective.");
      }
      break;
    // Black Steel in the Hour of Chaos: fulfill Yoko's offer.
    case "LocKey#85056":
    case "Story-ep1-journal-quests-main_quest-q305_prison_convoy-08_message_mr_hands_description":
      if Equals(text, "Envie as coordenadas do local da emboscada para o Sr. Hands.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Envie antes da emboscada para garantir a recompensa extra.");
      } else if Equals(text, "Send Mr. Hands coordinates of the ambush site.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Send them before the ambush to secure the extra reward.");
      }
      break;
    // Stadium Love: show the prize condition before the first round.
    case "LocKey#10072":
      if Equals(text, "Vá para a primeira estação.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Faça 44 pontos para ganhar a arma icônica.");
      } else if Equals(text, "Go to the first station.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Score 44 points to win the iconic weapon.");
      }
      break;
    // Kold Mirage: using the computer instead of cutting power preserves the data.
    case "LocKey#10256":
      if Equals(text, "Encontre uma forma de salvar o Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Hackeie o computador para salvar o Nix e preservar os dados.");
      } else if Equals(text, "Find a way to save Nix.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Hack the computer to save Nix and preserve the data.");
      }
      break;
    // The Prophet's Song: the job can end if the chip leaves with the group.
    case "LocKey#10383":
      if Equals(text, "Enfrente os conspiradores antes que eles partam.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Se escaparem com o chip, a missão termina.");
      } else if Equals(text, "Confront the conspirators before they leave.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " If they escape with the chip, the job ends.");
      }
      break;

    case "LocKey#78894":
    case "Story-ep1-journal-quests-main_quest-q301_crash-Arrival_explore_shuttle_description":
      if Equals(text, "Vasculhe os destroços.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira a mala para pegar um traje único.");
      } else if Equals(text, "Search the wreckage.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the suitcase for a unique outfit.");
      }
      break;

    case "LocKey#93075":
    case "Story-ep1-journal-quests-main_quest-q302_reed-000_Pick_the_core_description":
      if Equals(text, "Pegue o núcleo do Quimera.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Serve para fabricar um modificador icônico de arma.");
      } else if Equals(text, "Take the Chimera's core.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Used to craft an iconic weapon mod.");
      }
      break;

    // Hole in the Sky, before leaving the rescue route can end the story.
    case "LocKey#81797":
    case "Story-ep1-journal-quests-main_quest-q301_crash-Reach_crashsite_description":
      if Equals(text, "Vá para o local do acidente.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Siga direto para manter a campanha da expansão aberta.");
      } else if Equals(text, "Go to the crash site.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Go straight there to keep the expansion story open.");
      }
      break;

    // Dream On, before approaching the van starts the chase.
    case "LocKey#11618":
      if Equals(text, "Procure o furgão de vigilância.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Deixe um veículo por perto para seguir o furgão.");
      } else if Equals(text, "Look for the surveillance van.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Keep a vehicle nearby to follow the van.");
      }
      break;
    // Nasty Hangover, while the standoff can still be resolved either way.
    case "LocKey#78965":
    case "Story-base-journal-quests-street_stories-santo_domingo-arroyo-sts_std_arr_06-Observe_or_fight_description":
      if Equals(text, "Assista ao confronto ou proteja o Karl.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Intervir protege o Karl; esperar permite negociar com os agentes.");
      } else if Equals(text, "Watch the confrontation or protect Karl.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Intervene to protect Karl, or wait to negotiate with the agents.");
      }
      break;

    // For My Son, while the boxing match can still be played first.
    case "LocKey#12736":
      if Equals(text, "Encontre o Logan Garcia.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Quer lutar com a Rhino no ringue? Fale com ela antes de atacar ou entrar no escritório.");
      } else if Equals(text, "Find Logan Garcia.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " To box Rhino, talk to her before attacking anyone or entering the office.");
      }
      break;

    // Beat on the Brat: Pacifica, before the optional bout can turn lethal.
    case "LocKey#10370":
      if Equals(text, "Derrote o Ozob.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Evite acertar o nariz para poupar o Ozob.");
      } else if Equals(text, "Defeat Ozob.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Avoid hitting the nose to spare Ozob.");
      }
      break;

    // Sacrum Profanum / Losing My Religion, before the rescue.
    case "LocKey#10457":
      if Equals(text, "Salve o monge.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Para atender ao pedido dele, evite mortes. Procure a Fenrir perto do monge.");
      } else if Equals(text, "Save the monk.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " To honor his request, avoid killing. Look for Fenrir near the monk.");
      }
      break;

    // Shot by Both Sides, the standoff and the later exit objective.
    case "LocKey#83750":
    case "Story-ep1-journal-quests-minor_quest-mq305_combat_zone_report-Decide_bree_fate_description":
      if Equals(text, "Decida o destino da Bree.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Para protegê-la, responda antes que o tempo acabe.");
      } else if Equals(text, "Decide Bree's fate.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " To protect her, answer before time runs out.");
      }
      break;
    case "LocKey#83751":
    case "Story-ep1-journal-quests-minor_quest-mq305_combat_zone_report-Exit_lab_description":
      if Equals(text, "Saia do laboratório.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira se deixou armas icônicas para trás.");
      } else if Equals(text, "Leave the laboratory.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check for iconic weapons before leaving.");
      }
      break;

    // Changes. The objective itself identifies who is acting here.
    case "LocKey#34386":
      if Equals(text, "Entre no poço para voltar ao seu corpo.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " A escolha mantém V no próprio corpo.");
      } else if Equals(text, "Enter the well to return to your body.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " This lets V keep their body.");
      }
      break;

    // Disasterpiece, before the rescue route passes the furnace.
    case "LocKey#8805":
      if Equals(text, "Vá para o andar -1.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Há uma katana icônica na área da fornalha.");
      } else if Equals(text, "Get to level -1.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " The furnace area holds an iconic katana.");
      }
      break;

    // Play It Safe, while the player can check the optional parade route.
    case "LocKey#9075":
      if Equals(text, "Neutralize os franco-atiradores.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Procure a Genjiroh no caminho.");
      } else if Equals(text, "Neutralize the snipers.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Look for Genjiroh along the route.");
      }
      break;

    // Play It Safe, after the duel. The katana is available even if Oda is spared.
    case "LocKey#9079":
      if Equals(text, "Decida o o que fazer com o Oda.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Dá para poupar o Oda e pegar a katana.");
      } else if Equals(text, "Decide what to do with Oda.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " You can spare Oda and take the katana.");
      }
      break;

    // Gimme Danger, while the player can still check the loading area.
    case "LocKey#9067":
      if Equals(text, "Hackeie o alegórico.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Há uma arma icônica no contêiner 667.");
      } else if Equals(text, "Hack the float.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Container 667 holds an iconic weapon.");
      }
      break;

    // The Space in Between, inside Fingers' clinic.
    case "LocKey#8774":
      if Equals(text, "Interrogue o Dedinho.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira o quarto para encontrar uma arma icônica.");
      } else if Equals(text, "Interrogate Fingers.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check the bedroom for an iconic weapon.");
      }
      break;

    // The Heist, before leaving the penthouse through the window.
    case "LocKey#9818":
      if Equals(text, "Fuja da cobertura pela janela.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Confira os itens únicos antes de sair.");
      } else if Equals(text, "Escape the penthouse through the window.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Check for unique loot before leaving.");
      }
      break;

    // Search and Destroy, escape objective.
    case "LocKey#9099":
      if Equals(text, "Fuja do apartamento.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Ainda dá para salvar Takemura.");
      } else if Equals(text, "Escape the apartment.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " You can still save Takemura.");
      }
      break;

    // Nitro (Youth Energy): combat inside the campus can fail the job.
    case "LocKey#96862":
      if Equals(text, "Conecte-se à rede da Yaiba ou vá até o campus da Kiroshi.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Abrir fogo no campus pode falhar a missão; prefira a rota pela rede.");
      } else if Equals(text, "Connect via Yaiba's netsite or go to Kiroshi's campus.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Starting a fight on campus can fail the job; the network route is safer.");
      }
      break;

    // The Beast in Me, the objective before the race route splits.
    case "LocKey#12036":
      if Equals(text, "Siga o Sampson ou continue a corrida.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Seguir o Sampson mantém a chance de ganhar os dois carros.");
      } else if Equals(text, "Follow Sampson or continue the race.") {
        inkTextRef.SetText(this.m_objectiveTitle, text + " Following Sampson keeps both vehicle rewards possible.");
      }
      break;
  }
}

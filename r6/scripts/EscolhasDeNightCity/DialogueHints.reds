module EscolhasDeNightCity

private func HasChoice(choices: array<String>, text: String) -> Bool {
  for choice in choices {
    if Equals(choice, text) {
      return true;
    }
  }
  return false;
}

// TweakDBID stores the UTF-8 caption CRC32 and byte length. Keep literal
// captions in the local index and verify every hash against indexed menus.
private func HasChoice(choices: array<String>, captionId: Uint64) -> Bool {
  for choice in choices {
    if Equals(TDBID.ToNumber(TDBID.Create(choice)), captionId) {
      return true;
    }
  }
  return false;
}

private func EDNC_KeepUniqueItem(choices: array<String>, text: String) -> String {
  switch TDBID.ToNumber(TDBID.Create(text)) {
    // Nocturne Op55N1, choice node 1231. Hearing the plan opens a confirmation.
    case 92223348275ul:
      if HasChoice(choices, 122934796317ul) {
        return "  ·  Hear another plan before deciding";
      }
      break;
    case 89087930896ul:
      if HasChoice(choices, 115099321053ul) {
        return "  ·  Ouça outro plano antes de decidir";
      }
      break;
    case 56446578116ul:
      if HasChoice(choices, 164890645185ul) {
        return "  ·  Keep the unique item";
      }
      break;
    case 53396133884ul:
      if HasChoice(choices, 186424485237ul) {
        return "  ·  Preserva o item único";
      }
      break;
    case 91051126493ul:
      if HasChoice(choices, 158733516041ul) {
        return "  ·  Keep the unique item";
      }
      break;
    case 112775434127ul:
      if HasChoice(choices, 158733516041ul) {
        return "  ·  Keep the unique item";
      }
      break;
    case 86042190257ul:
      if HasChoice(choices, 153487119147ul) {
        return "  ·  Preserva o item único";
      }
      break;
    case 69342406263ul:
      if HasChoice(choices, 153487119147ul) {
        return "  ·  Preserva o item único";
      }
      break;
    case 70523107562ul:
      if HasChoice(choices, 158733516041ul) {
        return "  ·  Keep the unique item";
      }
      break;
    case 115003861087ul:
      if HasChoice(choices, 158733516041ul) {
        return "  ·  Keep the unique item";
      }
      break;
    case 164502410595ul:
      if HasChoice(choices, 153487119147ul) {
        return "  ·  Preserva o item único";
      }
      break;
    case 115449368047ul:
      if HasChoice(choices, 158733516041ul) {
        return "  ·  Keep the unique item";
      }
      break;
    case 68282586533ul:
      if HasChoice(choices, 153487119147ul) {
        return "  ·  Preserva o item único";
      }
      break;
    case 62361921566ul:
      if HasChoice(choices, 158733516041ul) {
        return "  ·  Keep the unique item";
      }
      break;
    case 142398107887ul:
      if HasChoice(choices, 153487119147ul) {
        return "  ·  Preserva o item único";
      }
      break;
    case 99665232647ul:
      if HasChoice(choices, 153487119147ul) {
        return "  ·  Preserva o item único";
      }
      break;
    // sts_ep1_03_wagner_standoff, nó 704.
    case 150045203320ul:
      if HasChoice(choices, 114779446638ul) {
        return "  ·  Keeps an optional job available.";
      }
      break;
    case 174129479268ul:
      if HasChoice(choices, 163349200311ul) {
        return "  ·  Mantém uma missão opcional disponível.";
      }
      break;
    // sts_ep1_03_wagner_standoff, nó 740.
    case 135468715640ul:
      if HasChoice(choices, 114779446638ul) {
        return "  ·  Keeps an optional job available.";
      }
      break;
    case 164964512657ul:
      if HasChoice(choices, 163349200311ul) {
        return "  ·  Mantém uma missão opcional disponível.";
      }
      break;
    // q302_07_oath, nó 5464.
    case 195003744240ul:
      if HasChoice(choices, 75412353228ul) {
        return "  ·  Keeps the expansion campaign open.";
      }
      break;
    case 188268295043ul:
      if HasChoice(choices, 91507712073ul) {
        return "  ·  Mantém a campanha da expansão aberta.";
      }
      break;
    // sq030_09_pier, nó 1287.
    case 69452430069ul:
      if HasChoice(choices, 74378356774ul) {
        return "  ·  Keeps the optional scene available.";
      }
      break;
    case 107081237720ul:
      if HasChoice(choices, 95203353337ul) {
        return "  ·  Mantém a cena opcional disponível.";
      }
      break;
    // sts_ep1_13_fiona, nó 24.
    case 64398561997ul:
      if HasChoice(choices, 40495977541ul) {
        return "  ·  Keeps the negotiation available.";
      }
      break;
    case 72055096782ul:
      if HasChoice(choices, 56136056456ul) {
        return "  ·  Mantém a negociação disponível.";
      }
      break;
    case 82831534606ul:
      if HasChoice(choices, 112853191046ul) {
        return "  ·  Abre uma recompensa única, com risco de combate.";
      }
      break;
    case 85707625516ul:
      if HasChoice(choices, 87701901395ul) {
        return "  ·  Opens a unique reward, with a risk of combat.";
      }
      break;
    case 77994777419ul:
      if HasChoice(choices, 58883198797ul) {
        return "  ·  Permite investigar sem iniciar confronto.";
      }
      break;
    case 107632344204ul:
      if HasChoice(choices, 56710751161ul) {
        return "  ·  Lets you investigate without starting a fight.";
      }
      break;
    case 159744522528ul:
      if HasChoice(choices, 86044809333ul) {
        return "  ·  Permite investigar sem iniciar confronto.";
      }
      break;
    case 160044800032ul:
      if HasChoice(choices, 87187771859ul) {
        return "  ·  Lets you investigate without starting a fight.";
      }
      break;
    case 60955347723ul:
      if HasChoice(choices, 206365683577ul) || HasChoice(choices, 93260505810ul) {
        return "  ·  Mantém a investigação disponível.";
      }
      break;
    case 59441197465ul:
      if HasChoice(choices, 180711652479ul) || HasChoice(choices, 66356473402ul) {
        return "  ·  Keeps the investigation available.";
      }
      break;
    case 28161611218ul:
      if HasChoice(choices, 116842278235ul) {
        return "  ·  Mantém a missão em andamento.";
      }
      break;
    case 36377142721ul:
      if HasChoice(choices, 93261475774ul) {
        return "  ·  Keeps the job going.";
      }
      break;
    case 80683894394ul:
      if HasChoice(choices, 171982499962ul) {
        return "  ·  Mantém a missão em andamento.";
      }
      break;
    case 93050465070ul:
      if HasChoice(choices, 143935454131ul) {
        return "  ·  Keeps the job going.";
      }
      break;
    case 69489362288ul:
      if HasChoice(choices, 143054331516ul) {
        return "  ·  Mantém a missão em andamento.";
      }
      break;
    case 51511497967ul:
      if HasChoice(choices, 164510903990ul) {
        return "  ·  Keeps the job going.";
      }
      break;
    case 124253075736ul:
      if HasChoice(choices, 79518949456ul) {
        return "  ·  Mantém a cena opcional disponível.";
      }
      break;
    case 148749813957ul:
      if HasChoice(choices, 64646986671ul) {
        return "  ·  Keeps the optional scene available.";
      }
      break;
    case 107291737126ul:
      if HasChoice(choices, 164453912873ul) {
        return "  ·  Mantém a negociação disponível.";
      }
      break;
    case 83797248966ul:
      if HasChoice(choices, 112191975847ul) {
        return "  ·  Keeps the negotiation available.";
      }
      break;
    case 92312324943ul:
      if HasChoice(choices, 43695311357ul) {
        return "  ·  Mantém a negociação disponível.";
      }
      break;
    case 95714015015ul:
      if HasChoice(choices, 26297919263ul) {
        return "  ·  Keeps the negotiation available.";
      }
      break;
    case 140413501113ul:
      if HasChoice(choices, 164453912873ul) {
        return "  ·  Mantém a negociação disponível.";
      }
      break;
    case 133799517219ul:
      if HasChoice(choices, 112191975847ul) {
        return "  ·  Keeps the negotiation available.";
      }
      break;
    case 100222711351ul:
      if HasChoice(choices, 164453912873ul) {
        return "  ·  Mantém a negociação disponível.";
      }
      break;
    case 90062612414ul:
      if HasChoice(choices, 112191975847ul) {
        return "  ·  Keeps the negotiation available.";
      }
      break;
    case 76928127199ul:
      if HasChoice(choices, 87563478918ul) {
        return "  ·  Mantém um encontro opcional disponível.";
      }
      break;
    case 66162646559ul:
      if HasChoice(choices, 73446358588ul) {
        return "  ·  Keeps an optional meeting available.";
      }
      break;
  }
  return "";
}

private func DialogueRecommendation(choices: array<String>, text: String) -> String {
  switch text {
    // The Beast in Me: ask about the races if the initial invitation was declined.
    case "Yeah, street races, tell me.":
      if HasChoice(choices, "No, sorry, here for somethin' else.") {
        return "icon";
      }
      break;
    case "É, a corrida de rua. Conta pra mim.":
      if HasChoice(choices, "Não, foi mal, eu vim pra outra coisa.") {
        return "icon";
      }
      break;
    case "Oh right, tell me.":
      if HasChoice(choices, "Sorry, here for somethin' else.") {
        return "icon";
      }
      break;
    case "Ah, sim. Fala pra mim.":
      if HasChoice(choices, "Foi mal, vim por outra coisa.") {
        return "icon";
      }
      break;

    // For My Son: get past the gatekeeper without paying.
    case "Out of my way.":
      if HasChoice(choices, "[Pay] Here you go.") {
        return "icon";
      }
      break;
    case "Sai da minha frente.":
      if HasChoice(choices, "[Pagar.] Prontinho.") {
        return "icon";
      }
      break;

    // Automatic Love: pay for admission at the Clouds reception.
    case "[Pay] Here.":
      if HasChoice(choices, "[Jack out] Don't wanna pay.") {
        return "  ·  Pays for admission.";
      }
      break;
    case "[Pagar.] Aqui.":
      if HasChoice(choices, "[Desconectar.] Não quero pagar.") {
        return "  ·  Paga a entrada.";
      }
      break;

    // Killing in the Name: skip the optional fortune.
    case "Don't have any change.":
      if HasChoice(choices, "[Pay to hear fortune]") {
        return "  ·  Skip the fee and check the router.";
      }
      break;
    case "Tô sem trocado.":
      if HasChoice(choices, "[Pagar uma leitura da sorte.]") {
        return "  ·  Poupa a taxa. Verifique o roteador.";
      }
      break;

    // Firestarter: skip the optional hint and keep looking.
    case "No thanks.":
      if HasChoice(choices, "[Pay] Got yourself a deal.") {
        return "  ·  You can find the switch yourself.";
      }
      break;
    case "Não, valeu.":
      if HasChoice(choices, "[Pagar.] Negócio fechado.") {
        return "  ·  Você pode encontrar o interruptor sem ajuda.";
      }
      break;

    // Ghost Town: Rogue requires payment before sharing the lead.
    case "[Pay] This enough?":
      if HasChoice(choices, "And if I don't have the cash?") {
        return "  ·  Required to continue.";
      }
      break;
    case "[Pagar.] Isso aqui dá?":
      if HasChoice(choices, "E se eu não tiver a grana?") {
        return "  ·  Pagamento necessário para avançar.";
      }
      break;

    // Queen of the Highway: asking for payment closes Panam's romance.
    case "Not doing it for free.":
      if HasChoice(choices, "Wanna see how it plays out.") {
        return "  ·  Asking for payment closes Panam's romance.";
      }
      break;
    case "Não tô fazendo de graça.":
      if HasChoice(choices, "Quero ver onde isso vai dar.") {
        return "  ·  Cobrar fecha o romance com a Panam.";
      }
      break;

    // Queen of the Highway: the Basilisk scene is the only trigger for Panam's
    // romance. Refusing here closes it for good.
    case "Nice, but I've had enough, thanks.":
      if HasChoice(choices, "[Let Panam touch you] Oh, yeah. Let's go.") {
        return "  ·  Refusing closes the Panam romance.";
      }
      break;
    case "Tranquilo, mas acho que já foi suficiente.":
      if HasChoice(choices, "[Deixar a Panam encostar em você.] Beleza. Vamos.") || HasChoice(choices, "[Deixar a Panam tocar em você.] Beleza. Vamos.") {
        return "  ·  Recusar fecha o romance com a Panam.";
      }
      break;

    // Brendan: the threat makes the front desk clerk hostile. The bribe costs
    // eddies, and "Brendan is special." also gets you in for free.
    case "Let me in or regret it.":
      if HasChoice(choices, "[Bribe] Make an exception for me?") {
        return "  ·  The clerk turns hostile. Bribing him or naming Brendan gets you in.";
      }
      break;
    case "Me deixa eu entrar ou vai se arrepender.":
      if HasChoice(choices, "[Subornar.] Que tal abrir uma exceção?") {
        return "  ·  O porteiro fica hostil. Subornar ou falar do Brendan abre a entrada.";
      }
      break;

    // Nancy's story at the Totentanz: taking her files sets sq011_nancy_pulitzer,
    // which the follow-up phase reads. Leaving now skips both.
    case "[Step away] Let's leave, then. With a bang.":
      if HasChoice(choices, "I'll get the data out, you distract 'em.") {
        return "  ·  Leaving now skips Nancy's data and her follow-up.";
      }
      break;
    case "[Afastar-se.] Então vamos embora. Com um estouro.":
      if HasChoice(choices, "Eu tiro os dados, você distrai eles.") {
        return "  ·  Sair agora perde os dados da Nancy e a continuação dela.";
      }
      break;

    // Arasaka atrium: the quiet route sets q113_atrium_takemura_stealth, which
    // q113_atrium_combat reads to decide how the atrium assault starts.
    case "Yeah. Too late to play nice.":
      if HasChoice(choices, "No. Better to be sly and quiet.") {
        return "  ·  Going loud leads to a straight fight in the atrium.";
      }
      break;
    case "Sim, tarde demais pra ser legal.":
      if HasChoice(choices, "Não. Melhor não fazer muito alarde.") {
        return "  ·  Ir com tudo leva a um combate direto no átrio.";
      }
      break;

    // Q104 calibration: kicking the transformers sets q104_plant_surpressed_safe,
    // which q104_gas_station reads.
    case "I'll kick the transformers out of whack. Things'll go faster.":
      if HasChoice(choices, "\"Overload the systems?\" Sounds like my kind of job.") {
        return "  ·  Sabotaging the transformers changes the gas station phase.";
      }
      break;
    case "Vou sair detonando os transformadores. Assim é mais rápido.":
      if HasChoice(choices, "Sobrecarregar o sistema? Aí você falou minha língua.") {
        return "  ·  Detonar os transformadores muda a fase do posto de gasolina.";
      }
      break;

    // Black Steel ambush: the smoke grenades set q305_use_smoke_granade, which
    // q305_03_ambush_combat reads.
    case "Let's use the grenades. It'll mess with their optics, give us an edge.":
      if HasChoice(choices, "Pass on the 'nades. Reed'll need good visibility.") {
        return "  ·  The smoke grenades change how the ambush fight starts.";
      }
      break;
    case "Vamos usar as granadas. Elas interferem nas ópticas. Dão uma vantagem.":
      if HasChoice(choices, "Deixa elas pra lá. O Reed precisa de uma boa visibilidade.") {
        return "  ·  As granadas de fumaça mudam como a emboscada começa.";
      }
      break;

    // fato lido (manual)
    case "[Kiss] OK.":
      if HasChoice(choices, "Nope, nuh-uh.") {
        return "  ·  Kissing it changes this gig's later messages.";
      }
      break;
    case "[Beijar.] Tá bom.":
      if HasChoice(choices, "Não. Não mesmo.") {
        return "  ·  Beijar muda as mensagens seguintes da missão.";
      }
      break;

    // fato lido (manual)
    case "ICE here - clearly optimizable.":
      if HasChoice(choices, "All set.") {
        return "  ·  This hack changes the stadium entry.";
      }
      break;
    case "Aqui o CAI. Melhorado.":
      if HasChoice(choices, "Tudo certo.") {
        return "  ·  Esse hack muda a entrada no estádio.";
      }
      break;

    // fato lido: mq303_combat_started, mq303_gangers_left_actors, mq303_gangers_left_sk
    case "Does Lina Malina live here?":
      if HasChoice(choices, "I'm from the studio. Your shoot's been canceled.") {
        return "  ·  Asking about Lina starts the fight.";
      }
      break;
    case "A Lina Malina mora aqui?":
      if HasChoice(choices, "Eu sou do estúdio. A sua gravação foi cancelada.") {
        return "  ·  Perguntar da Lina começa o combate.";
      }
      break;

    // fato lido: mq303_lina_wants_cash
    case "Found them like this.":
      if HasChoice(choices, "Things got a little out of hand.") {
        return "  ·  This makes Lina ask for cash.";
      }
      break;
    case "Eles já tavam assim quando cheguei.":
      if HasChoice(choices, "A situação saiu do controle.") {
        return "  ·  Assim a Lina pede dinheiro.";
      }
      break;

    // fato lido: q305_mines_alt_placement, q305_mines_alt_placement, q305_mines_option_chosen, q305_mines_option_chosen, q305_turrets_alt_placement, q305_turrets_alt_placement
    case "Detes – walk me through 'em?":
      if HasChoice(choices, "You folks do the prep, set up the baddest-ass trap you can.") {
        return "  ·  This changes where the mines and turrets go.";
      }
      break;
    case "Pode me contar os detalhes?":
      if HasChoice(choices, "Vocês cuidam da preparação. Façam as melhores armadilhas que conseguirem.") {
        return "  ·  Isso muda onde ficam as minas e as torres.";
      }
      break;

    // fato lido: mq304_killed_bodguard
    case "I am tired of talking.":
      if HasChoice(choices, "Quickly.") {
        return "  ·  Ending the talk kills the bodyguard.";
      }
      break;
    case "Já cansei de conversar.":
      if HasChoice(choices, "Então vai, rápido.") {
        return "  ·  Encerrar a conversa mata o segurança.";
      }
      break;

    // fato lido: sts_ep1_13_bar_bad_answer, sts_ep1_13_doors_reset, sts_ep1_13_scan_hand
    case "If he was that good, you'd remember.":
      if HasChoice(choices, "Don't know you, pal.") {
        return "  ·  This is a bad answer: it locks the doors and scans you.";
      }
      break;
    case "Se ele fosse tão bom, você lembraria.":
      if HasChoice(choices, "Não te conheço, cara.") {
        return "  ·  Resposta ruim: tranca as portas e faz varredura em você.";
      }
      break;

    // fato lido: q301_sb_agreed
    case "Fine. Willin' to risk it.":
      if HasChoice(choices, "Nah, not convinced.") {
        return "  ·  Agreeing here opens the Dogtown job.";
      }
      break;
    case "Beleza. Eu topo arriscar.":
      if HasChoice(choices, "Você não me convenceu.") {
        return "  ·  Aceitar aqui abre a missão de Dogtown.";
      }
      break;

    // fato lido: q306_attention_points
    case "\"Please present your ticket...\"":
      if HasChoice(choices, "OK, you're full of shit. Wanna talk to your supervisor.") {
        return "  ·  This raises the guards' suspicion.";
      }
      break;
    case "“Apresente a sua passagem…”?":
      if HasChoice(choices, "Tá de sacanagem. Quero falar com seu supervisor.") {
        return "  ·  Isso aumenta a suspeita dos seguranças.";
      }
      break;

    // fato lido (manual)
    case "Turrets, I say – need me some more firepower.":
      if HasChoice(choices, "Mines're the thing – let's control the battlefield.") {
        return "  ·  Turrets guard the ambush, not mines";
      }
      break;
    case "Torretas, eu diria. Preciso de mais poder de fogo.":
      if HasChoice(choices, "Minas são ótimas pra controlar o campo de batalha.") {
        return "  ·  Torretas guardam a emboscada, não minas";
      }
      break;

    // fato lido (manual)
    case "Start the cars.":
      if HasChoice(choices, "Fire up the turret.") {
        return "  ·  The escape cars get destroyed";
      }
      break;
    case "Liga os carros.":
      if HasChoice(choices, "Ativa a torreta.") {
        return "  ·  Os carros da fuga são destruídos";
      }
      break;

    // fato lido (manual)
    case "Friend from NCPD'll help out.":
      if HasChoice(choices, "Nomads'll get you two outta here.") {
        return "  ·  River also helps with the generators";
      }
      break;
    case "Um pessoal da polícia vai ajudar.":
      if HasChoice(choices, "Os nômades vão tirar vocês dois daqui.") {
        return "  ·  River também ajuda com os geradores";
      }
      break;

    // fato lido (manual)
    case "[Call] River.":
      if HasChoice(choices, "Goodbyes – not my style.") {
        return "  ·  Your romance appears in the ending";
      }
      break;
    case "[Ligar.] River.":
      if HasChoice(choices, "Adeus não é minha praia.") {
        return "  ·  Seu romance aparece no final";
      }
      break;

    // fato lido (manual)
    case "[Call] Kerry.":
      if HasChoice(choices, "Goodbyes – not my style.") {
        return "  ·  Your romance appears in the ending";
      }
      break;
    case "[Ligar.] Kerry.":
      if HasChoice(choices, "Adeus não é minha praia.") {
        return "  ·  Seu romance aparece no final";
      }
      break;

    // fato lido (manual)
    case "[Call] Judy.":
      if HasChoice(choices, "Goodbyes – not my style.") {
        return "  ·  Your romance appears in the ending";
      }
      break;
    case "[Ligar.] Judy.":
      if HasChoice(choices, "Adeus não é minha praia.") {
        return "  ·  Seu romance aparece no final";
      }
      break;

    // fato lido (manual)
    case "[Call] Panam.":
      if HasChoice(choices, "Goodbyes – not my style.") {
        return "  ·  Your romance appears in the ending";
      }
      break;
    case "[Ligar.] Panam.":
      if HasChoice(choices, "Adeus não é minha praia.") {
        return "  ·  Seu romance aparece no final";
      }
      break;

    // fato lido (manual)
    case "Sure, I get it.":
      if HasChoice(choices, "Not too early for 'runner retirement?") {
        return "  ·  Turns Chang down for the job";
      }
      break;
    case "Tudo bem, eu entendo.":
      if HasChoice(choices, "Não é cedo demais pra se aposentar como trilha-rede?") {
        return "  ·  Dispensa o Chang para o serviço";
      }
      break;

    // fato lido: q304_songbirds_path
    case "[BETRAY REED] I'm with you.":
      if HasChoice(choices, "[BETRAY SONGBIRD] One more second.") {
        return "  ·  The escape follows Songbird's route";
      }
      break;
    case "[TRAIR O REED.] Estou do teu lado.":
      if HasChoice(choices, "[TRAIR A SONGBIRD.] Só mais um minuto.") {
        return "  ·  A fuga segue a rota da Songbird";
      }
      break;

    // fato lido: holo_v_calls_hanako_end_activate, holo_v_calls_hanako_end_done, holo_v_calls_hanako_start_activate, holo_v_calls_hanako_start_done, q115_ripper_roof_called_hanako
    case "[Call Hanako and accept offer]":
      if HasChoice(choices, "[Call Panam for help]") {
        return "  ·  Accepts Arasaka's plan for the finale";
      }
      break;
    case "[Ligar para a Hanako e aceitar a oferta.]":
      if HasChoice(choices, "[Ligar e pedir ajuda para a Panam.]") {
        return "  ·  Aceita o plano da Arasaka para o final";
      }
      break;

    // fato lido: holo_v_calls_panam_end_activate, holo_v_calls_panam_end_done, holo_v_calls_panam_start_activate, holo_v_calls_panam_start_done
    case "[Stand and call Panam]":
      if HasChoice(choices, "[Stand and call Hanako]") {
        return "  ·  Chooses the nomads' plan for the finale";
      }
      break;
    case "[Levantar e ligar para a Panam.]":
      if HasChoice(choices, "[Levantar-se e ligar para a Hanako.]") {
        return "  ·  Escolhe o plano dos nômades para o final";
      }
      break;

    // fato lido: mq028_wrong_target
    case "I killed your stalker.":
      if HasChoice(choices, "[Say nothing]") {
        return "  ·  Marks the kill as the wrong target";
      }
      break;
    case "Eu matei seu perseguidor.":
      if HasChoice(choices, "[Ficar em silêncio.]") {
        return "  ·  Marca que você matou a pessoa errada";
      }
      break;

    // fato lido: q303_02_v_disarmed_alex
    case "[Disarm Alex]":
      if HasChoice(choices, "[Show coin] We're workin' for Myers.") {
        return "  ·  Changes Alex's messages later";
      }
      break;
    case "[Desarmar a Alex.]":
      if HasChoice(choices, "[Mostrar a moeda.] A gente trabalha pra Myers.") {
        return "  ·  Muda as mensagens da Alex depois";
      }
      break;

    // fato lido: q305_01_netrunner_picked_Mr_Hands
    case "[Pay] Hope this pays off.":
      if HasChoice(choices, "Need to think about it.") {
        return "  ·  Pays Hands and hires his netrunner";
      }
      break;
    case "[Pagar.] Espero que valha a pena.":
      if HasChoice(choices, "Preciso pensar no assunto.") {
        return "  ·  Paga o Hands e contrata o netrunner dele";
      }
      break;

    // fato lido: q305_01_netrunner_picked_Mr_Hands
    case "[Pay] Get to work.":
      return "  ·  Pays Hands and hires his netrunner";
    case "[Pagar.] Mãos à obra.":
      return "  ·  Paga o Hands e contrata o netrunner dele";

    // fato lido: q305_check_other_netrunners, q305_nix_return_call, q305_other_netruners_objective_force_update
    case "Sit tight. Ring you back.":
      if HasChoice(choices, "Do your thing, Nix. And thanks.") {
        return "  ·  Postpones Nix and opens the search for others";
      }
      break;
    case "Aguenta aí, eu te ligo depois.":
      if HasChoice(choices, "Manda ver, então, Nix. Valeu.") {
        return "  ·  Adia o Nix e libera a busca por outros";
      }
      break;

    // fato lido: q305_check_other_netrunners, q305_other_netruners_objective_force_update, q305_sandra_return_call
    case "[Hang up] Lemme think about it.":
      if HasChoice(choices, "Deal.") {
        return "  ·  Opens the other netrunners, Sandra too";
      }
      break;
    case "[Desligar.] Vou pensar no assunto.":
      if HasChoice(choices, "Fechado.") {
        return "  ·  Libera os outros netrunners, a Sandra também";
      }
      break;

    // fato lido: mq010_talk_to_barry_maybe
    case "We'll see.":
      if HasChoice(choices, "Sure thing.") {
        return "  ·  Keeps Barry's invitation open";
      }
      break;
    case "Vou pensar no seu caso.":
      if HasChoice(choices, "Com certeza.") {
        return "  ·  Mantém o convite do Barry em aberto";
      }
      break;

    // fato lido: mq026_small_donation
    case "I can spare a bit.":
      if HasChoice(choices, "I can do better. He's earned it.") {
        return "  ·  Donates a small amount";
      }
      break;
    case "Posso dar um pouco.":
      if HasChoice(choices, "Eu posso fazer melhor. Ele mereceu.") {
        return "  ·  Doa uma quantia pequena";
      }
      break;

    // fato lido (manual)
    case "[Get up] Talk later.":
      if HasChoice(choices, "[Take Deep Dive] Gimme another puff of the Dive.") {
        return "  ·  Refusing the Deep Dive ends the talk and keeps you out of the initiation";
      }
      break;
    case "[Levantar-se.] A gente se fala.":
      if HasChoice(choices, "[Dar um tapa no Deep Dive.] Dá mais uma bola dessa parada.") {
        return "  ·  Recusar o Deep Dive encerra a conversa e te deixa fora da iniciação";
      }
      break;

    // fato lido (manual)
    case "[Shoot Bennett] Enough.":
      if HasChoice(choices, "Control yourself.") {
        return "  ·  Bennett dies and Jago takes over";
      }
      break;
    case "[Atirar no Bennett.] Chega.":
      if HasChoice(choices, "Se controla.") {
        return "  ·  Bennett morre e o Jago assume o comando";
      }
      break;

    // fato lido (manual)
    case "[Holster weapon] Take her, all yours.":
      if HasChoice(choices, "Song's dyin'.") {
        return "  ·  Hands Songbird to the FIA; you can still negotiate for the cure.";
      }
      break;
    case "[Guardar a arma.] Pode levar. É toda sua.":
      if HasChoice(choices, "A Song está morrendo.") {
        return "  ·  Entrega Songbird à FIA; ainda dá para negociar a cura.";
      }
      break;

    // fato lido (manual)
    case "I wanna talk to Evelyn.":
      if HasChoice(choices, "I'm not a customer.") {
        return "  ·  Records that you are looking for Evelyn and advances the investigation.";
      }
      break;
    case "Quero falar com a Evelyn.":
      if HasChoice(choices, "Não sou cliente.") {
        return "  ·  Registra que você está procurando a Evelyn e faz a investigação avançar.";
      }
      break;

    // fato lido (manual)
    case "Mine.":
      if HasChoice(choices, "Yours.") {
        return "  ·  Uses the car you called for the race.";
      }
      break;
    case "O meu.":
      if HasChoice(choices, "O seu.") {
        return "  ·  Usa na corrida o carro que você chamou.";
      }
      break;

    // fato lido (manual)
    case "Kerry Eurodyne sent me.":
      if HasChoice(choices, "Should up the security on the \"Ebunike.\"") {
        return "  ·  Moves to escorting Nancy out of Totentanz.";
      }
      break;
    case "O Kerry Eurodyne me mandou.":
      if HasChoice(choices, "Você podia melhorar a segurança no “Ebunike”.") {
        return "  ·  Avança para escoltar a Nancy para fora do Totentanz.";
      }
      break;

    // fato lido (manual)
    case "OK, fine. I'll be your driver.":
      if HasChoice(choices, "Yeah, I'm willin'. You have fun with it.") {
        return "  ·  Accepts Claire’s offer and opens the street race series.";
      }
      break;
    case "Tá bom. Eu dirijo.":
      if HasChoice(choices, "É, vou deixar, sim. Divirta-se.") {
        return "  ·  Aceita a proposta da Claire e inicia a sequência de corridas.";
      }
      break;

    // fato lido (manual)
    case "Looking for Evelyn Parker.":
      if HasChoice(choices, "You look like a reasonable man – let's make a deal.") {
        return "  ·  Starts questioning Woodman about Evelyn.";
      }
      break;
    case "Tô procurando a Evelyn Parker.":
      if HasChoice(choices, "Você parece ser um homem esperto — vamos negociar.") {
        return "  ·  Começa a interrogar o Woodman sobre a Evelyn.";
      }
      break;

    // fato lido (manual)
    case "That an order?":
      if HasChoice(choices, "Don't come any closer.") {
        return "  ·  Escalates the standoff with Reed; he may shoot V.";
      }
      break;
    case "Isso é uma ordem?":
      if HasChoice(choices, "Não chega perto.") {
        return "  ·  Escala o confronto com Reed; ele pode atirar em V.";
      }
      break;

    // fato lido (manual)
    case "Name and address.":
      if HasChoice(choices, "Why'd you do that?") {
        return "  ·  Starts a fight with Woodman.";
      }
      break;
    case "Nome e endereço.":
      if HasChoice(choices, "Por que você faria isso?") {
        return "  ·  Começa uma briga com o Woodman.";
      }
      break;

    // fato lido (manual)
    case "We'll use mine.":
      if HasChoice(choices, "Let's take Beast.") {
        return "  ·  Uses V’s car for the Santo Domingo race.";
      }
      break;
    case "Eu dirijo o meu.":
      if HasChoice(choices, "Traz a Fera.") {
        return "  ·  Usa o carro de V na corrida de Santo Domingo.";
      }
      break;

    // fato lido (manual)
    case "We'll take mine.":
      if HasChoice(choices, "Beast it is.") {
        return "  ·  Uses V’s car for the final race.";
      }
      break;
    case "Vamos no meu.":
      if HasChoice(choices, "Vamos na Fera.") {
        return "  ·  Usa o carro de V na corrida final.";
      }
      break;

    // fato lido (manual)
    case "Gotta be another way in. Let's look.":
      if HasChoice(choices, "Let's just chat 'em up.") {
        return "  ·  Starts combat with the Voodoo Boys guards.";
      }
      break;
    case "Deve ter outra entrada. Vamos procurar.":
      if HasChoice(choices, "Vamos conversar com eles.") {
        return "  ·  Inicia o combate com os guardas dos Voodoo Boys.";
      }
      break;

    // fato lido (manual)
    case "Your friends – easy prey.":
      if HasChoice(choices, "Know what it's like to lose a friend.") {
        return "  ·  Provokes a fight with the tech guy in the lobby.";
      }
      break;
    case "Seus amigos foram presas fáceis.":
      if HasChoice(choices, "Sei como é perder um amigo.") {
        return "  ·  Provoca uma briga com o técnico no saguão.";
      }
      break;

    // fato lido (manual)
    case "[Browse items] What've you got?":
      if HasChoice(choices, "Where do you get your goods?") {
        return "  ·  Buying the XBD gives Judy a lead to the studio.";
      }
      break;
    case "[Olhar artigos.] O que temos aqui?":
      if HasChoice(choices, "Onde você consegue essas coisas?") {
        return "  ·  Comprar o XBD dá à Judy uma pista do estúdio.";
      }
      break;

    // fato lido (manual)
    case "[Jack out] Thanks.":
      if HasChoice(choices, "Cams can be powered down.") {
        return "  ·  Jacking out triggers detection and busts the cell.";
      }
      break;
    case "[Desplugar.] Valeu.":
      if HasChoice(choices, "Dá pra desligar as câmeras.") {
        return "  ·  Desplugar aciona a detecção e compromete a célula.";
      }
      break;

    // fato lido: sq023_quest_time_ends, sq023_crew_gh_despawned
    case "Really wouldn't mind knowing what's going on.":
      if HasChoice(choices, "Nice to meet ya.") {
        return "  ·  Asking what's going on sends the BD crew away and fails the Gloria's house segment";
      }
      break;
    case "Alguém podia me falar o que tá rolando.":
      if HasChoice(choices, "É um prazer.") {
        return "  ·  Perguntar o que está acontecendo faz a equipe do BD ir embora e encerra a etapa na casa da Gloria";
      }
      break;

    // fato lido (manual)
    case "Impossible.":
      if HasChoice(choices, "We can manage that.") {
        return "  ·  This response gets Murphy killed.";
      }
      break;
    case "Impossível.":
      if HasChoice(choices, "A gente dá um jeito.") {
        return "  ·  Essa resposta mata Murphy.";
      }
      break;

    // fato lido (manual)
    case "I never worked for Petrochem.":
      if HasChoice(choices, "I remember buying my way out.") {
        return "  ·  This response gets Murphy killed.";
      }
      break;
    case "Nunca trabalhei pra Petrochem.":
      if HasChoice(choices, "Eu me lembro de ter comprado a minha saída.") {
        return "  ·  Essa resposta mata Murphy.";
      }
      break;

    // fato lido (manual)
    case "You sure it was murder?":
      if HasChoice(choices, "So there's more to this race.") {
        return "Asking about Dean's death makes Claire open to sparing Sampson later.";
      }
      break;
    case "Você tem certeza que ele foi assassinado?":
      if HasChoice(choices, "Então tem mais pra essa corrida.") {
        return "Perguntar sobre a morte de Dean faz Claire considerar poupar Sampson mais tarde.";
      }
      break;

    // fato lido (manual)
    case "How'd he die?":
      if HasChoice(choices, "You doin' this for him?") {
        return "Asking how Dean died makes Claire open to sparing Sampson later.";
      }
      break;
    case "Como ele morreu?":
      if HasChoice(choices, "Você tá fazendo isso por ele?") {
        return "Perguntar como Dean morreu faz Claire considerar poupar Sampson mais tarde.";
      }
      break;

    // fato lido (manual)
    case "Don't do it.":
      if HasChoice(choices, "Go ahead.") {
        return "Warning River changes his later text messages.";
      }
      break;
    case "Não faz isso.":
      if HasChoice(choices, "Vai em frente.") {
        return "Alertar o River muda as mensagens de texto dele depois.";
      }
      break;

    // fato lido (manual)
    case "How do I get inside?":
      if HasChoice(choices, "Where's Anderson?") {
        return "Asking about getting inside teaches you the window route in.";
      }
      break;
    case "Como eu entro na clínica?":
      if HasChoice(choices, "O Anderson tá lá dentro?") {
        return "Perguntar como entrar ensina o caminho da janela para dentro.";
      }
      break;

    // fato lido (manual)
    case "Don't talk to her that way.":
      if HasChoice(choices, "[Punch] I'm a hair away from putting you down.") {
        return "Standing up for Judy makes Fingers cooperate and tell Wakako.";
      }
      break;
    case "Não fala com ela desse jeito.":
      if HasChoice(choices, "[Bater.] Eu tô a um passo de acabar contigo.") {
        return "Defender a Judy faz o Fingers cooperar e contar para a Wakako.";
      }
      break;

    // fato lido (manual)
    case "Let's move.":
      if HasChoice(choices, "You nervous?") {
        return "Moving now parks the netrunners' car at the front for the later garage route.";
      }
      break;
    case "Vamos nessa.":
      if HasChoice(choices, "Você tá nervoso?") {
        return "Ir agora deixa o carro dos netrunners na frente para a rota da garagem depois.";
      }
      break;

    // fato lido (manual)
    case "OK, I'll help.":
      if HasChoice(choices, "What's that gotta do with robbin' a truck?") {
        return "Agreeing to help makes Pedro give you the shard to pick up.";
      }
      break;
    case "Tá, eu vou ajudar.":
      if HasChoice(choices, "E o que isso tem a ver com roubar um caminhão?") {
        return "Aceitar ajudar faz o Pedro entregar o shard para você pegar.";
      }
      break;

    // fato lido (manual)
    case "Stairs and hotel entrance – mines go there.":
      if HasChoice(choices, "Road needs minin'.") {
        return "Choosing the stairs and hotel entrance puts the mines on the alternate ambush placement.";
      }
      break;
    case "Na escadaria e na entrada do hotel. É lá que vamos colocar as minas.":
      if HasChoice(choices, "É melhor colocar elas pela estrada.") {
        return "Escolher a escadaria e a entrada do hotel coloca as minas na posição alternativa da emboscada.";
      }
      break;

    // fato lido (manual)
    case "[Take pic] Preem idea!":
      if HasChoice(choices, "Some other time.") {
        return "Taking the picture raises the guards' suspicion. At 5 points it closes the cameras-off option later.";
      }
      break;
    case "[Tirar foto.] Opa, bora lá!":
      if HasChoice(choices, "Talvez outra hora.") {
        return "Tirar a foto aumenta a suspeita dos seguranças. Com 5 pontos, fecha a opção de desligar as câmeras depois.";
      }
      break;

    // fato lido (manual)
    case "Still need to think.":
      if HasChoice(choices, "OK, yeah, I'm ready.") {
        return "Saying you need time ends the call as a refusal, even though you can still go later.";
      }
      break;
    case "Ainda preciso pensar.":
      if HasChoice(choices, "Sim. Tô pronta.") {
        return "Dizer que precisa de tempo encerra a ligação como recusa, mesmo com a opção de ir depois.";
      }
      break;

    // fato lido (manual)
    case "Sorry, grabbed the wrong bag.":
      if HasChoice(choices, "I'm with security.") {
        return "Apologizing raises the guards' suspicion. At 5 points it closes the cameras-off option later.";
      }
      break;
    case "Foi mal, peguei a bolsa errada.":
      if HasChoice(choices, "Sou da segurança.") {
        return "Pedir desculpas aumenta a suspeita dos seguranças. Com 5 pontos, fecha a opção de desligar as câmeras depois.";
      }
      break;

    // fato lido (manual)
    case "Nuh-uh, that was your fuckin' fault.":
      if HasChoice(choices, "Uh, sorry.") {
        return "Blaming her raises the guards' suspicion. At 5 points it closes the cameras-off option later.";
      }
      break;
    case "Nada disso, você que é a culpada.":
      if HasChoice(choices, "Ah, desculpa.") {
        return "Culpar ela aumenta a suspeita dos seguranças. Com 5 pontos, fecha a opção de desligar as câmeras depois.";
      }
      break;

    // fato lido (manual)
    case "Let's line up the turrets.":
      if HasChoice(choices, "Better spread the turrets around the site.") {
        return "Lining up the turrets keeps the standard placement; spreading them uses the alternate placement in the ambush.";
      }
      break;
    case "Vamos alinhar as torretas.":
      if HasChoice(choices, "Prefiro espalhar as torretas pelo lugar.") {
        return "Alinhar as torretas mantém a posição padrão; espalhar usa a posição alternativa na emboscada.";
      }
      break;

    // fato lido (manual)
    case "[Draw weapon] Not afraid of you.":
      if HasChoice(choices, "Won't be able to forgive yourself.") {
        return "Drawing your weapon forces the standoff with Reed and unlocks his retreated-scenario follow-up messages.";
      }
      break;
    case "[Sacar a arma.] Não tenho medo de você.":
      if HasChoice(choices, "Você não vai conseguir seu perdão.") {
        return "Sacar a arma força o confronto com Reed e libera as mensagens seguintes dele no cenário de recuo.";
      }
      break;

    // fato lido (manual)
    case "[Draw weapon] Not givin' 'er up to you.":
      if HasChoice(choices, "Pawns – that's how Myers treats you.") {
        return "Drawing your weapon forces the standoff with Reed and unlocks his retreated-scenario follow-up messages.";
      }
      break;
    case "[Sacar a arma.] Não vou entregá-la para você.":
      if HasChoice(choices, "A Myers trata vocês como meros peões.") {
        return "Sacar a arma força o confronto com Reed e libera as mensagens seguintes dele no cenário de recuo.";
      }
      break;

    // fato lido (manual)
    case "[Draw weapon] No way either you or me'll come around…":
      if HasChoice(choices, "Sure as hell responsible for Songbird.") {
        return "Drawing your weapon forces the standoff with Reed and unlocks his retreated-scenario follow-up messages.";
      }
      break;
    case "[Sacar a arma.] Não vai ter acordo entre nós…":
      if HasChoice(choices, "Você é responsável pela Songbird.") {
        return "Sacar a arma força o confronto com Reed e libera as mensagens seguintes dele no cenário de recuo.";
      }
      break;

    // fato lido (manual)
    case "[Draw weapon] Nope, not takin' her anywhere.":
      if HasChoice(choices, "Solomon Reed – loyal soldier of the NUSA.") {
        return "Drawing your weapon forces the standoff with Reed and unlocks his retreated-scenario follow-up messages.";
      }
      break;
    case "[Sacar a arma.] Não, você não vai levá-la.":
      if HasChoice(choices, "Solomon Reed — o leal soldado dos NEUA.") {
        return "Sacar a arma força o confronto com Reed e libera as mensagens seguintes dele no cenário de recuo.";
      }
      break;

    // fato lido (manual)
    case "[Draw weapon] Enough o' this.":
      if HasChoice(choices, "Really rather not kill you.") {
        return "Drawing your weapon forces the standoff with Reed and unlocks his retreated-scenario follow-up messages.";
      }
      break;
    case "[Sacar a arma.] Chega disso tudo.":
      if HasChoice(choices, "Prefiro não ter que te matar.") {
        return "Sacar a arma força o confronto com Reed e libera as mensagens seguintes dele no cenário de recuo.";
      }
      break;

    // fato lido (manual)
    case "Lemme try a remote link.":
      if HasChoice(choices, "Let's get it done.") {
        return "The remote link shuts the transmitter down at once, skipping the on-site tower climb, the fuse-box hazards, and the kids' encounter.";
      }
      break;
    case "Deixa eu tentar usar um link remoto.":
      if HasChoice(choices, "Bora nessa.") {
        return "O link remoto desliga o transmissor na hora, pulando a subida à torre, os riscos da caixa de fusíveis e o encontro com os garotos.";
      }
      break;

    // fato lido (manual)
    case "Evelyn needed help, you raped her.":
      if HasChoice(choices, "Evelyn's dead.") {
        return "Saying this starts the dollhouse fight at once; the other line keeps the talk going and skips that fight.";
      }
      break;
    case "A Evelyn precisava de ajuda e você estuprou ela.":
      if HasChoice(choices, "A Evelyn está morta.") {
        return "Falar isso começa a luta no dollhouse na hora; a outra fala mantém a conversa e pula essa luta.";
      }
      break;

    // fato lido (manual)
    case "Then let's go.":
      if HasChoice(choices, "I'll be back in a sec.") {
        return "Saying this makes you follow Ricky Wu right away; the other line sends you off on your own errand first.";
      }
      break;
    case "Então vamos lá.":
      if HasChoice(choices, "Eu volto em um segundo.") {
        return "Falar isso faz você seguir Ricky Wu na hora; a outra fala manda você fazer um recado sozinho primeiro.";
      }
      break;

    // fato lido (manual)
    case "I'm sorry.":
      if HasChoice(choices, "Watch your tone.") {
        return "Saying this avoids the fight; the other line starts combat at once.";
      }
      break;
    case "Sinto muito.":
      if HasChoice(choices, "Olha como você fala.") {
        return "Falar isso evita a luta; a outra fala começa o combate na hora.";
      }
      break;

    // fato lido (manual)
    case "Okay, let’s go.":
      if HasChoice(choices, "Fuck you.") {
        return "Saying this keeps the escort going and avoids the guard fight; the other line starts combat at once.";
      }
      break;
    case "Beleza. Vamos lá.":
      if HasChoice(choices, "Vai à merda.") {
        return "Falar isso mantém a escolta e evita a luta com os guardas; a outra fala começa o combate na hora.";
      }
      break;

    // fato lido (manual)
    case "Let's meet there.":
      if HasChoice(choices, "Sure.") {
        return "Saying this goes there at once and removes the weapon restriction on site.";
      }
      break;
    case "A gente se encontra lá.":
      if HasChoice(choices, "Claro.") {
        return "Falar isso vai para lá na hora e remove a restrição de armas no local.";
      }
      break;

    // fato lido (manual)
    case "Let's go.":
      if HasChoice(choices, "I'll find him myself.") {
        return "Saying this fast-travels you to the den at once; the other line sends you there on foot.";
      }
      break;
    case "Vamos lá.":
      if HasChoice(choices, "Deixa que eu vou até ele.") {
        return "Falar isso leva você ao esconderijo na hora por viagem rápida; a outra fala manda você ir a pé até lá.";
      }
      break;

    // fato lido (manual)
    case "Lead the way.":
      if HasChoice(choices, "Fine on my own, thanks.") {
        return "Saying this makes you follow the worker at once; the other line leaves you to go there alone.";
      }
      break;
    case "Mostra o caminho.":
      if HasChoice(choices, "Eu me viro, pode deixar.") {
        return "Falar isso faz você seguir o operário na hora; a outra fala deixa você ir sozinho até lá.";
      }
      break;

    // Sinnerman: refusing to ride with Joshua ends the job and its follow-ups.
    case "Not about to go anywhere with you.":
      if HasChoice(choices, "Why me?") {
        return "  ·  Refusing ends this job and its follow-ups.";
      }
      break;
    case "Não vou pra lugar nenhum com você.":
      if HasChoice(choices, "Por que eu?") {
        return "  ·  Recusar encerra esta missão e as continuações.";
      }
      break;

    // Chippin' In: refusing Johnny's second chance sends you to Kerry and
    // permanently closes Blistering Love, The Sun and the secret ending.
    case "Too late. This was your second chance.":
      if HasChoice(choices, "What do you want from me?") {
        return "  ·  Refusing permanently closes the Rogue route and the secret ending.";
      }
      break;
    case "Tarde demais. Essa foi a sua segunda chance.":
      if HasChoice(choices, "O que você quer de mim?") {
        return "  ·  Recusar fecha permanentemente a rota da Rogue e o final secreto.";
      }
      break;
    case "It's not hate… Just had enough of you.":
      if HasChoice(choices, "OK. But as second chances go, this is your last.") {
        return "  ·  Refusing permanently closes the Rogue route and the secret ending.";
      }
      break;
    case "Não é ódio... Eu só cansei de você.":
      if HasChoice(choices, "Tá, mas essa vai ser a sua última segunda chance.") {
        return "  ·  Recusar fecha permanentemente a rota da Rogue e o final secreto.";
      }
      break;

    // I Don't Wanna Hear It: kissing Kerry on the rooftop is the only trigger
    // for his romance and the Boat Drinks date. Refusing closes it for good.
    case "You'll be fine. Even without me.":
      if HasChoice(choices, "[Kiss Kerry] Yes.") {
        return "  ·  Refusing closes the Kerry romance.";
      }
      break;
    case "Você vai ficar bem. Mesmo sem mim.":
      if HasChoice(choices, "[Beijar Kerry.] Sim.") {
        return "  ·  Recusar fecha o romance com o Kerry.";
      }
      break;
    case "Should probably get back.":
      if HasChoice(choices, "[Kiss] Hold you to that.") {
        return "  ·  Refusing closes the Kerry romance.";
      }
      break;
    case "Acho melhor a gente voltar.":
      if HasChoice(choices, "[Beijar.] Assim espero.") {
        return "  ·  Recusar fecha o romance com o Kerry.";
      }
      break;

    // No Easy Way Out: the opening bout has a fixed winner.
    case "[Pay] Fine. Bettin' on Aaron.":
      if HasChoice(choices, "[Pay] My money's on Will.") {
        return "icon";
      }
      break;
    case "[Pagar.] Beleza. Aposto no Aaron.":
      if HasChoice(choices, "[Pagar.] Vou apostar no Will.") {
        return "icon";
      }
      break;

    // Never Fade Away: ask about Rogue directly to get the same lead without paying.
    case "Seen Rogue?":
      if HasChoice(choices, "[Pay] It's your lucky day.") {
        return "icon";
      }
      break;
    case "Viu a Rogue?":
      if HasChoice(choices, "[Pagar.] É seu dia de sorte.") {
        return "icon";
      }
      break;

    // I Don't Wanna Hear It: apply the Streetkid discount before buying tickets.
    case "Know some guys selling 'em cheaper.":
      if HasChoice(choices, "[Pay] I'll take 'em.") {
        return "icon";
      }
      break;
    case "Sei de um cara que tá vendendo por mais barato.":
      if HasChoice(choices, "[Pagar.] Vou levar.") {
        return "icon";
      }
      break;

    // Heaviest of Hearts: get the location from Jack without paying.
    case "How would you like to make some real money?":
      if HasChoice(choices, "[Pay] Better be worth it.") {
        return "icon";
      }
      break;
    case "O que você acha de ganhar uma grana de verdade?":
      if HasChoice(choices, "[Pagar.] É melhor valer a pena.") {
        return "icon";
      }
      break;

    // An Inconvenient Killer: use the Streetkid bluff to avoid the cover charge.
    case "Scouting fresh talent for illegal braindances.":
      if HasChoice(choices, "Got any VIP rooms?") {
        return "icon";
      }
      break;
    case "Tô procurando gente pra gravar neurodança ilegal.":
      if HasChoice(choices, "Tem alguma sala VIP?") {
        return "icon";
      }
      break;

    // Fixer, Merc, Soldier, Spy: distract the receptionist to avoid paying.
    case "[Distract] Show seems interesting...":
      if HasChoice(choices, "[Pay]") {
        return "  ·  Distracts the receptionist. Slip past while they look away.";
      }
      break;
    case "[Distrair.] O show parece interessante...":
      if HasChoice(choices, "[Pagar.]") {
        return "  ·  Distrai a recepção. Passe enquanto olham pro outro lado.";
      }
      break;

    // Violence: pass the Body check to get the information free.
    case "Know what I can do?":
      if HasChoice(choices, "[Pay] I'll pay.") || HasChoice(choices, "It's important.") {
        return "icon";
      }
      break;
    case "Sabe o que posso fazer?":
      if HasChoice(choices, "[Pagar.] Eu pago.") || HasChoice(choices, "É importante.") {
        return "icon";
      }
      break;

    // The Space in Between: waiting reaches Fingers without paying the patients.
    case "[Wait] Fine, I'll wait.":
      if HasChoice(choices, "[Pay] Find yourselves a better ripperdoc.") {
        return "icon";
      }
      break;
    case "[Esperar.] Tá, eu espero.":
      if HasChoice(choices, "[Pagar.] Vê se acha um medicânico melhor.") {
        return "icon";
      }
      break;

    // Sweet Dreams: warn about the refund before confirming the rental.
    case "I want my eddies back.":
      if HasChoice(choices, "OK, let's try yours.") || HasChoice(choices, "[Pay] OK, let's try it on yours.") {
        return "  ·  Requests a refund and can end the job early.";
      }
      break;
    case "Quero meus edinhos de volta.":
      if HasChoice(choices, "Tá, vamos experimentar.") || HasChoice(choices, "[Pagar.] Tá, vamos experimentar na sua.") {
        return "  ·  Pede reembolso e pode encerrar a missão mais cedo.";
      }
      break;

    // You Know My Name: let Reed use the alternate route past the guard.
    case "See another way.":
      if HasChoice(choices, "Got a clear shot. Just need your go-ahead.") {
        return "  ·  Reed waits for the patrol to pass.";
      }
      break;
    case "Tô vendo outro caminho.":
      if HasChoice(choices, "Tá na mira. Só preciso do seu sinal.") {
        return "  ·  Reed espera a patrulha passar.";
      }
      break;

    // Automatic Love: offer technical help to keep the deal open.
    case "You have to isolate the chip's core layers.":
      if HasChoice(choices, "Not telling you shit.") {
        return "icon";
      }
      break;
    case "Você precisa isolar as camadas do núcleo do chip.":
      if HasChoice(choices, "Não vou contar porra nenhuma.") {
        return "icon";
      }
      break;

    // Pisces: back Judy while keeping a later peaceful response available.
    case "Clouds declares its independence.":
      if HasChoice(choices, "Maiko is taking over Clouds.") {
        return "  ·  Backs Judy; expect a confrontation.";
      }
      break;
    case "A Clouds decreta sua independência.":
      if HasChoice(choices, "A Maiko está assumindo a Clouds.") {
        return "  ·  Apoia a Judy, mas pode iniciar um confronto.";
      }
      break;

    // Pisces: back Judy if the discussion reaches the alternate proposal.
    case "Clouds will be a doll collective.":
      if HasChoice(choices, "Maiko'll run things as she does now. Only officially so.") {
        return "  ·  Backs Judy; expect a confrontation.";
      }
      break;
    case "A Clouds será uma cooperativa de bonecas.":
      if HasChoice(choices, "A Maiko vai assumir como ela já faz. Só... oficialmente.") {
        return "  ·  Apoia a Judy, mas pode iniciar um confronto.";
      }
      break;

    // Every Breath You Take: mq028_01_holocall.scene.json node 12.
    case "Happy to help.":
      if HasChoice(choices, "Now's not a good time.") {
        return "  ·  Preserves an optional job.";
      }
      break;
    case "Feliz em ajudar.":
      if HasChoice(choices, "Agora não é uma boa hora.") {
        return "  ·  Preserva uma missão opcional.";
      }
      break;
    // Lucretia My Reflection: q302_04_squot.scene.json node 494.
    case "Live to see another day.":
      if HasChoice(choices, "Dead men tell no tales.") {
        return "  ·  Keeps the conversation peaceful.";
      }
      break;
    case "Viva para ver outro dia.":
      if HasChoice(choices, "Defunto não fala.") {
        return "  ·  Mantém a conversa pacífica.";
      }
      break;

    // No Easy Way Out: mq306_01_intro.scene.json node 58.
    case "Wouldn't be here otherwise.":
      if HasChoice(choices, "Got more important things on my mind right now.") {
        return "  ·  Keeps the job open.";
      }
      break;
    case "É por isso que eu tô aqui.":
      if HasChoice(choices, "Tenho assuntos mais importantes pra resolver agora.") {
        return "  ·  Mantém a missão aberta.";
      }
      break;
    // No Easy Way Out: mq306_01_intro.scene.json node 350.
    case "Sure.":
      if HasChoice(choices, "No.") {
        return "  ·  Keeps the job open.";
      }
      break;
    case "Decidi.":
      if HasChoice(choices, "Não.") {
        return "  ·  Mantém a missão aberta.";
      }
      break;
    // Run This Town: mq304_02_hands_briefing.scene.json node 557.
    case "Count me in.":
      if HasChoice(choices, "Pass. Plain sick of politics.") {
        return "  ·  Keeps the job open.";
      }
      break;

    // Riders on the Storm: sq004_02_intro.scene.json node 515.
    case "Yeah, 'course.":
      if HasChoice(choices, "Going on my own. See you there.") {
        return "  ·  Avoids the risk of arriving late.";
      }
      break;
    case "Sim, claro.":
      if HasChoice(choices, "Vou sozinha. Te vejo lá.") || HasChoice(choices, "Vou sozinho. Te vejo lá.") {
        return "  ·  Evita o risco de chegar tarde.";
      }
      break;

    // Fortunate Son: mq021_01_briefing.scene.json node 23.

    // Raymond Chandler Evening: mq040_01_bar.scene.json node 115.
    case "Sure, I'm in.":
      if HasChoice(choices, "Where do I find your wife?") {
        return "  ·  Accepts an optional job.";
      }
      break;
    case "Claro, estou dentro.":
      if HasChoice(choices, "Onde eu acho a sua esposa?") {
        return "  ·  Aceita uma missão opcional.";
      }
      break;

    // The Man Who Killed Jason Foreman: sts_ep1_03_wagner_standoff.scene.json node 506.
    case "Rinder? This isn't the look I was expecting.":
      if HasChoice(choices, "[Shoot] I'm here to kill you.") {
        return "  ·  Keeps an optional job available.";
      }
      break;
    case "Rinder? Não esperava alguém com essa aparência.":
      if HasChoice(choices, "[Atirar.] Vim aqui pra te matar.") {
        return "  ·  Mantém uma missão opcional disponível.";
      }
      break;

    // Prototype in the Scraper: sts_ep1_04_hasan_final.scene.json node 25.
    case "Prototype's my responsibility now.":
      if HasChoice(choices, "Fine. Watch yourself out there.") {
        return "  ·  Keeps a follow-up available.";
      }
      break;
    case "O protótipo é minha responsabilidade agora.":
      if HasChoice(choices, "Beleza. Se cuida aí.") {
        return "  ·  Mantém uma missão posterior disponível.";
      }
      break;

    // Pyramid Song: sq030_09_pier.scene.json node 159.
    case "Well... all right, then.":
      if HasChoice(choices, "No dice. Let's go.") {
        return "  ·  Keeps an optional scene available.";
      }
      break;
    case "Ah... Tá bom, então.":
      if HasChoice(choices, "Sem chance. Vamos embora.") {
        return "  ·  Mantém uma cena opcional disponível.";
      }
      break;

    // Sacrum Profanum: mq032_01_hook.scene.json node 17.
    case "I'm here to help.":
      if HasChoice(choices, "I'd rather not get involved.") {
        return "  ·  Accepts an optional job.";
      }
      break;
    case "Tô aqui pra ajudar.":
      if HasChoice(choices, "Prefiro não me envolver.") {
        return "  ·  Aceita uma missão opcional.";
      }
      break;

    // The Pickup: q003_05_transition.scene.json node 903.
    case "[Disarm charge]":
      if HasChoice(choices, "[Set off charge]") {
        return "  ·  Keeps a later encounter available.";
      }
      break;
    case "[Desarmar alarme.]":
      if HasChoice(choices, "[Disparar alarme.]") {
        return "  ·  Preserva um encontro posterior.";
      }
      break;

    // Automatic Love: q105_03c_dollhouse_woodman.scene.json node 3345.
    case "Tit for tat – only if you help me.":
      if HasChoice(choices, "Sorry, done playing nice.") {
        return "  ·  Keeps a later encounter available.";
      }
      break;
    case "Olho por olho — mas só se você ajudar.":
      if HasChoice(choices, "Foi mal, cansei de pegar leve.") {
        return "  ·  Preserva um encontro posterior.";
      }
      break;

    // The Killing Moon: keep the optional ending after choosing to negotiate.
    case "Combinado.":
      if HasChoice(choices, "A matriz neural… Como você vai recuperá-la?") {
        return "  ·  Mantém outro final disponível.";
      }
      break;
    case "Wanna live on.":
      if HasChoice(choices, "Just take 'er, don't want a thing from you.") {
        return "  ·  Keeps another ending available.";
      }
      break;
    case "Quero sobreviver.":
      if HasChoice(choices, "Pode levar ela. Não quero nada de você.") {
        return "  ·  Mantém outro final disponível.";
      }
      break;
    case "That's right. Offered me a cure, so make good on it.":
      if HasChoice(choices, "Just take 'er, don't want a thing from you.") {
        return "  ·  Keeps another ending available.";
      }
      break;
    case "Isso mesmo. Me ofereceu uma cura, então cumpra com a palavra.":
      if HasChoice(choices, "Pode levar ela. Não quero nada de você.") {
        return "  ·  Mantém outro final disponível.";
      }
      break;

    // The Killing Moon: drop the banter and follow the security check.
    case "Sorry, humor's my go-to when I'm tense.":
      if HasChoice(choices, "Damn, you're tense. Got a friend with a thing for paunches…") {
        return "icon";
      }
      break;
    case "Foi mal. Quando bate a tensão, sempre recorro a piadas.":
      if HasChoice(choices, "Nossa, você tá tenso. Conheço uma pessoa que pode ajudar…") {
        return "icon";
      }
      break;

    // Tiny Mike: trade the documents to end the standoff peacefully.
    case "Fine, take the docs.":
      if HasChoice(choices, "Over my dead body.") {
        return "  ·  Ends the standoff by handing over the docs.";
      }
      break;
    case "Tá, pega os documentos.":
      if HasChoice(choices, "Só por cima do meu cadáver.") {
        return "  ·  Encerra o confronto entregando os documentos.";
      }
      break;

    // Automatic Love: use the lead about Shobo.
    case "Shobo had an unlucky meeting.":
      if HasChoice(choices, "Could crush you with my bare hands.") {
        return "icon";
      }
      break;
    case "O Shobo teve uma reunião não muito boa.":
      if HasChoice(choices, "Eu acabo contigo com as minhas próprias mãos.") {
        return "icon";
      }
      break;

    // Automatic Love: use the evidence of theft to keep talking.
    case "I know you've been stealing.":
      if HasChoice(choices, "Could end you with my bare hands.") {
        return "icon";
      }
      break;
    case "Eu sei que você andou roubando.":
      if HasChoice(choices, "Se eu quiser, acabo contigo no braço.") {
        return "icon";
      }
      break;

    // Automatic Love: keep negotiating instead of starting a fight.
    case "Maybe not, but then again...":
      if HasChoice(choices, "Could end you with my bare hands.") {
        return "icon";
      }
      break;
    case "Talvez não, mas, de novo...":
      if HasChoice(choices, "Se eu quiser, acabo contigo no braço.") {
        return "icon";
      }
      break;

    // Automatic Love: return to the negotiation without picking a fight.
    case "Just wanna make a donation.":
      if HasChoice(choices, "You look worse than that…") {
        return "icon";
      }
      break;
    case "Só queria fazer uma doação.":
      if HasChoice(choices, "Você parece pior, hein...") {
        return "icon";
      }
      break;

    // Automatic Love: use the evidence to press for answers.
    case "Wonder what your Tyger Claws bosses would think.":
      if HasChoice(choices, "Could end you with my bare hands.") {
        return "icon";
      }
      break;
    case "O que será que os cabeças dos Garras de Tygre vão pensar?":
      if HasChoice(choices, "Se eu quiser, acabo contigo no braço.") {
        return "icon";
      }
      break;

    // Automatic Love: keep the interview going.
    case "One way or another, I'll find out...":
      if HasChoice(choices, "Could end you with my bare hands.") {
        return "icon";
      }
      break;
    case "De uma forma ou de outra, vou descobrir...":
      if HasChoice(choices, "Se eu quiser, acabo contigo no braço.") {
        return "icon";
      }
      break;

    // Play It Safe: use the inspection as a pretext at the checkpoint.
    case "Unscheduled inspection, sir.":
      if HasChoice(choices, "Turn a blind eye. Make it worth your while.") {
        return "icon";
      }
      break;
    case "Inspeção imprevista, senhor.":
      if HasChoice(choices, "Faz vista grossa. Pode valer a pena.") {
        return "icon";
      }
      break;

    // The Pickup: drawing first keeps the negotiation open.
    case "[Draw weapon]":
      if HasChoice(choices, "[Take down Royce]") {
        return "  ·  Keeps negotiation available.";
      }
      break;
    case "[Sacar arma.]":
      if HasChoice(choices, "[Derrubar Royce.]") {
        return "  ·  Mantém a negociação aberta.";
      }
      break;

    // A Day In The Life: act before the vendor is harmed.
    case "[Punch]":
      if HasChoice(choices, "Leave him alone.") {
        return "  ·  Protects the vendor by intervening.";
      }
      break;
    case "[Descer a porrada.]":
      if HasChoice(choices, "Deixa o cara em paz.") {
        return "  ·  Protege o vendedor ao intervir.";
      }
      break;

    // Going Up or Down: keep the conversation about the rods open.
    case "You have scandium rods, right?":
      if HasChoice(choices, "Hey, relax.") && HasChoice(choices, "Nothing. Just leaving.") {
        return "  ·  Keeps the deal open.";
      }
      break;
    case "Você tem umas barras de escândio, né?":
      if HasChoice(choices, "Ei, relaxa.") && HasChoice(choices, "Nada. Tô de saída.") {
        return "  ·  Mantém o acordo de pé.";
      }
      break;

    // The Space in Between: defuse the encounter outside the clinic.
    case "I don't want any trouble.":
      if HasChoice(choices, "Don't start.") {
        return "icon";
      }
      break;
    case "Não quero treta nenhuma.":
      if HasChoice(choices, "Nem começa.") {
        return "icon";
      }
      break;

    // The Space in Between: keep the conversation outside the clinic peaceful.
    case "Yes.":
      if HasChoice(choices, "No, but you are.") {
        return "icon";
      }
      break;
    case "Sim.":
      if HasChoice(choices, "Não, mas você faz.") {
        return "icon";
      }
      break;

    // A Day In The Life: keep intervening for the vendor.
    case "I'll blow your brains out.":
      if HasChoice(choices, "I changed my mind. Do whatever you want.") {
        return "  ·  Protects the vendor, but can start a fight.";
      }
      break;
    case "Vou explodir teus miolos.":
      if HasChoice(choices, "Mudei de ideia. Faz o que você quiser.") {
        return "  ·  Protege o vendedor, mas pode iniciar um confronto.";
      }
      break;

    // Coin Operated Boy: scare off the vandal.
    case "Get lost or you'll regret it.":
      if HasChoice(choices, "Brendan didn't mean anything by it.") {
        return "icon";
      }
      break;
    case "Some ou vai se arrepender.":
      if HasChoice(choices, "O Brendan não tinha más intenções.") {
        return "icon";
      }
      break;

    // I Fought the Law: avoid provoking the Animals at the entrance.
    case "Not lookin' to fight any Animals.":
      if HasChoice(choices, "How 'bout you fuck off.") {
        return "icon";
      }
      break;
    case "Não quero briga com os Animais.":
      if HasChoice(choices, "Que tal você vazar dessa porra?") {
        return "icon";
      }
      break;

    // Pisces: keep a peaceful response available.
    case "What?":
      if HasChoice(choices, "I do. Either you leave Clouds or I kill you next.") {
        return "icon";
      }
      break;
    case "O quê?":
      if HasChoice(choices, "Sim. Ou você sai da Clouds ou eu mato você também.") {
        return "icon";
      }
      break;

    // Pisces: leave the conversation without another fight.
    case "Can't know that for sure.":
      if HasChoice(choices, "That's no longer your problem.") && HasChoice(choices, "You tried to cheat us all.") {
        return "icon";
      }
      break;
    case "Não dá pra saber de certeza.":
      if HasChoice(choices, "Isso não é mais seu problema.") && HasChoice(choices, "Você tentou enganar todo mundo.") {
        return "icon";
      }
      break;

    // Going Up or Down: end the exchange without starting combat.
    case "Nope, none at all.":
      if HasChoice(choices, "Keep talking like that.") {
        return "icon";
      }
      break;
    case "Nada. Nada mesmo.":
      if HasChoice(choices, "Continua falando desse jeito pra você ver.") {
        return "icon";
      }
      break;

    // Stadium Love: keep the shooting contest available.
    case "Chill. Just wanna have some fun.":
      if HasChoice(choices, "What'd you say to me?") {
        return "icon";
      }
      break;
    case "Calma. Só quero me divertir.":
      if HasChoice(choices, "Você falou o quê?!") {
        return "icon";
      }
      break;

    // Stadium Love: leave the confrontation without drawing a weapon.
    case "Sorry. I'll be off.":
      if HasChoice(choices, "[Draw weapon]") {
        return "icon";
      }
      break;
    case "Foi mal. Tô indo.":
      if HasChoice(choices, "[Sacar arma.]") {
        return "icon";
      }
      break;

    // Spellbound: buy the shard before the deal falls through.
    case "[Pay] Fine.":
      if HasChoice(choices, "No deal. Keep it.") {
        return "  ·  Keeps the deal open.";
      }
      break;
    case "[Pagar.] Beleza.":
      if HasChoice(choices, "Não. Pode ficar com ele.") {
        return "  ·  Mantém o acordo de pé.";
      }
      break;

    // Spellbound: accept the counteroffer and keep the job open.
    case "[Pay] So be it. Take you at your word.":
      if HasChoice(choices, "Conversation's over.") {
        return "  ·  Keeps the deal open.";
      }
      break;
    case "[Pagar.] Então beleza. Vou confiar na sua palavra.":
      if HasChoice(choices, "A conversa acabou.") {
        return "  ·  Mantém o acordo de pé.";
      }
      break;

    // I Fought the Law: defuse the encounter at the market.
    case "Your friend'll be out after the election.":
      if HasChoice(choices, "Fuck off, scopshitters.") {
        return "icon";
      }
      break;
    case "Seu amigo vai sumir depois da eleição.":
      if HasChoice(choices, "Vão se foder, seus merdas.") {
        return "icon";
      }
      break;

    // There Is A Light That Never Goes Out: continue with Joshua.
    case "[Stand] Let's go.":
      if HasChoice(choices, "[Stand] Had enough of this, Josh. I'm out.") {
        return "icon";
      }
      break;
    case "[Levantar.] Vamos.":
      if HasChoice(choices, "[Levantar.] Já chega disso, Josh. Acabou.") {
        return "icon";
      }
      break;

    // Sinnerman: hear Joshua out before abandoning the job.
    case "What the hell you want from me?":
      if HasChoice(choices, "Screw this, I'm out.") {
        return "icon";
      }
      break;
    case "Mas o que você quer de mim?":
      if HasChoice(choices, "Que se foda, tô fora.") {
        return "icon";
      }
      break;

    // Run This Town: preserve the negotiation with Bennett.
    case "What if Jago weren't a problem?":
      if HasChoice(choices, "You will forget about Arasaka.") {
        return "icon";
      }
      break;
    case "E se o Jago não fosse um problema?":
      if HasChoice(choices, "Você vai esquecer a Arasaka.") {
        return "icon";
      }
      break;

    // Sparring Partner: ask about the bot without insulting the vendor.
    case "Looking for a training bot.":
      if HasChoice(choices, "Nice dump.") {
        return "icon";
      }
      break;
    case "Tô procurando um robô de treino.":
      if HasChoice(choices, "Só tem tralha.") {
        return "icon";
      }
      break;
    case "Fine, I'll take it.":
      if HasChoice(choices, "Either I take the bot, or I take your life.") || HasChoice(choices, "Give me the bot, or bullets start flying.") {
        return "  ·  Buying keeps the vendor friendly.";
      }
      break;
    case "Tá, eu vou levar.":
      if HasChoice(choices, "Ou eu fico com o robô ou você perde a vida.") || HasChoice(choices, "Me dá esse robô, senão o pipoco vai comer.") {
        return "  ·  Comprar mantém o vendedor amigável.";
      }
      break;

    // Heaviest of Hearts: asking explicitly collects the contract payment.
    case "Pay up.":
      if HasChoice(choices, "The money's Georgina's - not yours.") {
        return "icon";
      }
      break;
    case "Vai me paga, sim.":
      if HasChoice(choices, "O dinheiro é da Georgina… não seu.") {
        return "icon";
      }
      break;

    // Beat on the Brat: Pacifica: the higher wager increases both payout and risk.
    case "I'm upping the stakes.":
      if HasChoice(choices, "What about grenade nose?") {
        return "  ·  Recommended: Higher payout if you win. More at risk.";
      }
      break;
    case "Vou aumentar a aposta.":
      if HasChoice(choices, "E esse seu nariz de granada?") {
        return "  ·  Recomendado: Maior prêmio se vencer. Mais dinheiro em risco.";
      }
      break;

    // Burning Desire / Night Moves: accept the timed ride.
    case "OK.":
      if HasChoice(choices, "Got better things to do.") {
        return "icon";
      }
      break;

    case "Beleza.":
      if HasChoice(choices, "Tenho mais o que fazer.") {
        return "icon";
      }
      break;

    case "OK... Fine.":
      if HasChoice(choices, "No means no.") && !HasChoice(choices, "OK.") {
        return "icon";
      }
      break;

    case "Tá... Tudo bem.":
      if HasChoice(choices, "Não é não.") && !HasChoice(choices, "Beleza.") {
        return "icon";
      }
      break;

    // Happy Together: explore Barry's account before reporting back.
    case "So Andrew was like a grandpa to you?":
      if HasChoice(choices, "People die. You move on.") {
        return "icon";
      }
      break;
    case "Então o Andrew era como um avô pra você?":
      if HasChoice(choices, "Pessoas morrem e você segue com a vida.") {
        return "icon";
      }
      break;

    // The Ballad of Buck Ravers: guide the quiz toward the free recording.
    case "I'm looking for some real Samurai relics.":
      if HasChoice(choices, "Silverhand's biggest fan, huh?") {
        return "icon";
      }
      break;

    case "Tô procurando umas relíquias da Samurai.":
      if HasChoice(choices, "Você é o maior fã do Silverhand, é?") {
        return "icon";
      }
      break;

    case "I remember the gigs at Rainbow Cadenza.":
      if HasChoice(choices, "I know what Johnny's last words to Kerry were.") {
        return "icon";
      }
      break;

    case "Eu lembro dos shows na Rainbow Cadenza.":
      if HasChoice(choices, "Eu sei quais foram as últimas palavras do Johnny pro Kerry.") {
        return "icon";
      }
      break;

    case "A little help here, Johnny!":
      if HasChoice(choices, "Little help, Johnny.") {
        return "icon";
      }
      break;

    case "Ajuda um pouco aqui, Johnny!":
      if HasChoice(choices, "Me ajuda aí, Johnny.") {
        return "icon";
      }
      break;

    // Stadium Love: enter the contest to compete for the unique reward.
    case "Having yourselves a competition? I want in.":
      if HasChoice(choices, "I'm going.") {
        return "icon";
      }
      break;
    case "Vocês estão fazendo uma competição? Eu quero!":
      if HasChoice(choices, "Vou embora.") {
        return "icon";
      }
      break;

    // You Know My Name: compliment Lizzy Wizzy to receive the iconic Amikiri Sound Cutter.
    case "Charmin' little show.":
      if HasChoice(choices, "Audacity your callin' card?") {
        return "icon";
      }
      break;
    case "Gostei do showzinho.":
      if HasChoice(choices, "Você não tem vergonha nessa cara?") {
        return "icon";
      }
      break;

    // Spellbound: negotiate discount with R3n0, and demand higher payout from Nix.
    case "[Negotiate] Discounts. Huge discounts.":
      if HasChoice(choices, "[Pay] Want you to not do anything stupid.") {
        return "icon";
      }
      break;
    case "[Negociar.] Desconto. Bastante desconto.":
      if HasChoice(choices, "[Pagar.] Que você não faça nada idiota.") {
        return "icon";
      }
      break;
    case "Tablet's worth heaps more. You know it, I know it.":
      if HasChoice(choices, "Thanks.") {
        return "icon";
      }
      break;
    case "O tablet vale muito mais. A gente sabe muito bem disso.":
      if HasChoice(choices, "Valeu.") {
        return "icon";
      }
      break;
    case "Pay me triple and it's yours...":
      if HasChoice(choices, "Suits me just fine.") {
        return "icon";
      }
      break;
    case "Paga o triplo e a gente fecha.":
      if HasChoice(choices, "Claro que pode.") {
        return "icon";
      }
      break;

    // Black Steel In The Hour of Chaos: agree to plant Sandra Dorsett's trojan.
    case "Sure, do it if I get the chance.":
      if HasChoice(choices, "What if I refuse?") {
        return "icon";
      }
      break;
    case "Claro, se a oportunidade surgir, eu faço.":
      if HasChoice(choices, "E se eu recusar?") {
        return "icon";
      }
      break;

    // Black Steel In The Hour of Chaos: the netrunner you call decides what
    // you get. Mr. Hands' runner is the only route to the MaxTac blades.
    case "[Pay] Deal.":
      if HasChoice(choices, "Need to give it a think.") {
        return "  ·  Costs €$15,000. Unlocks the MaxTac Mantis Blades later.";
      }
      break;
    case "[Pagar.] Fechado.":
      if HasChoice(choices, "Preciso pensar um pouco.") {
        return "  ·  Custa €$15.000. Libera as Lâminas Mantis da MaxTac depois.";
      }
      break;

    case "You owe me.":
      if HasChoice(choices, "Understood. Later.") {
        return "  ·  Sandra delivers the data and asks for a trojan in MaxTac.";
      }
      break;
    case "Você me deve uma.":
      if HasChoice(choices, "Entendi. Tchau.") {
        return "  ·  A Sandra entrega os dados e pede um trojan na MaxTac.";
      }
      break;

    case "Need to hack an institution – MaxTac.":
      if HasChoice(choices, "Know what? Call you back later.") {
        return "  ·  Carol won't hand over the data – she sends a weapon or quickhack instead.";
      }
      break;
    case "Preciso hackear uma instituição: a MAX-TAC.":
      if HasChoice(choices, "Quer saber? Eu te ligo depois.") {
        return "  ·  A Carol não entrega os dados — manda uma arma ou um quickhack.";
      }
      break;

    case "Need sensitive data – from MaxTac.":
      if HasChoice(choices, "Call you back later.") {
        return "  ·  Chang delivers the data, but the hack costs him his speech.";
      }
      break;
    case "Preciso de dados confidenciais — da MAX-TAC.":
      if HasChoice(choices, "Eu te ligo depois.") {
        return "  ·  O Chang entrega os dados, mas o hack deixa ele sem fala.";
      }
      break;

    case "MaxTac, it's systems, need you to breach 'em..":
      if HasChoice(choices, "Know what? Lemme call you back.") {
        return "  ·  Nix delivers the data and a Legendary Self-ICE.";
      }
      break;
    case "MAX-TAC. É pra invadir o sistema deles.":
      if HasChoice(choices, "Quer saber? Eu te ligo depois.") {
        return "  ·  O Nix entrega os dados e um Self-ICE lendário.";
      }
      break;

    // No Easy Way Out: intimidation is available only after the qualifying encounter.
    case "[Threaten] Got a better idea.":
      if HasChoice(choices, "A deal? With you? Gotta be kidding.") {
        return "  ·  Recommended: Gives him a way out without a fight.";
      }
      break;
    case "[Ameaçar.] Tenho uma ideia melhor.":
      if HasChoice(choices, "Negociar? Com você? Só pode ser sacanagem.") {
        return "  ·  Recomendado: Dá a ele uma saída sem confronto.";
      }
      break;

    case "I found this data. You owe me money.":
      if HasChoice(choices, "Go fuck yourselves.") {
        return "icon";
      }
      break;

    case "Ainda é da minha conta — bancária, inclusive.":
      if HasChoice(choices, "Vão pra puta que pariu.") {
        return "icon";
      }
      break;

    case "[Return shard] You can start fresh.":
      if HasChoice(choices, "[Return shard] Get out of here.") {
        return "  ·  Recommended: Keeps a follow-up available.";
      }
      break;

    case "[Devolver o caco.] Você pode começar do zero.":
      if HasChoice(choices, "[Devolver o caco.] Sai daqui.") {
        return "  ·  Recomendado: Mantém uma missão posterior disponível.";
      }
      break;

    // Last Login: reading the mail opens the bribe for a permanent discount.
    case "I read your mail.":
      if HasChoice(choices, "I believe you.") {
        return "  ·  Opens a permanent 20% discount with this ripperdoc.";
      }
      break;

    case "Eu li seus e-mails.":
      if HasChoice(choices, "Eu acredito em você.") {
        return "  ·  Abre um desconto permanente de 20% com este ripperdoc.";
      }
      break;

    case "You're lying.":
      if HasChoice(choices, "I believe you.") && !HasChoice(choices, "I read your mail.") {
        return "icon";
      }
      break;

    case "Você tá mentindo.":
      if HasChoice(choices, "Eu acredito em você.") && !HasChoice(choices, "Eu li seus e-mails.") {
        return "icon";
      }
      break;

    case "Fechado.":
      if HasChoice(choices, "Vai à merda.") {
        return "  ·  Aceitar dá um desconto permanente de 20%.";
      }
      break;

    case "What's with him?":
      if HasChoice(choices, "We don't have time for this.") {
        return "icon";
      }
      break;

    case "O que deu nele?":
      if HasChoice(choices, "Não temos tempo pra isso.") {
        return "icon";
      }
      break;

    // Firestarter: fixed answers in the identity check. Roulette depends on the save.
    case "I do not know any Raquel.":
      if HasChoice(choices, "Ah, the tattoo I remember.") {
        return "icon";
      }
      break;

    case "Não conheço nenhuma Raquel.":
      if HasChoice(choices, "Ah, eu lembro da tatuagem.") {
        return "icon";
      }
      break;

    case "Kerry Eurodyne's tailor.":
      if HasChoice(choices, "Lizzy Wizzy's stylist.") {
        return "icon";
      }
      break;

    case "O alfaiate do Kerry Eurodyne.":
      if HasChoice(choices, "A estilista da Lizzy Wizzy.") {
        return "icon";
      }
      break;

    case "A Porsche 911.":
      if HasChoice(choices, "A Quadra Turbo-R.") {
        return "icon";
      }
      break;

    case "Um Porsche 911.":
      if HasChoice(choices, "Um Quadra Turbo-R.") {
        return "icon";
      }
      break;

    case "I'm from the studio. Your shooting schedule changed.":
      if HasChoice(choices, "Need you to help someone who's sick.") {
        return "icon";
      }
      break;

    case "Eu sou do estúdio. A agenda de gravação mudou.":
      if HasChoice(choices, "Preciso que você ajude alguém que está doente.") {
        return "icon";
      }
      break;

    case "You'll get twenty percent of the profits.":
      if HasChoice(choices, "[Pay] No problem.") {
        return "icon";
      }
      break;

    case "Você vai ficar com vinte por cento dos lucros.":
      if HasChoice(choices, "[Pagar.] Sem problema.") {
        return "icon";
      }
      break;

    case "Let's start with your debt to me – for the Sandra Dorsett job.":
      if HasChoice(choices, "Parade in Japantown – we need intel.") {
        return "icon";
      }
      break;

    case "Vamos começar com a sua dívida pelo serviço da Sandra Dorsett.":
      if HasChoice(choices, "O desfile em Japantown — quero informação.") {
        return "icon";
      }
      break;

    case "We'll figure somethin' out.":
      if HasChoice(choices, "Not gettin' outta here alive.") {
        return "icon";
      }
      break;

    case "Vamos achar uma solução.":
      if HasChoice(choices, "Vocês não vão sair daqui com vida.") {
        return "icon";
      }
      break;

    case "Mind if I give it a shot?":
      if HasChoice(choices, "Good luck.") {
        return "icon";
      }
      break;

    case "Se importa se eu tentar?":
      if HasChoice(choices, "Boa sorte.") {
        return "icon";
      }
      break;

    case "Least he didn't suffer.":
      if HasChoice(choices, "You killed him for parts?") {
        return "icon";
      }
      break;

    case "Pelo menos ele não sofreu.":
      if HasChoice(choices, "Você matou ele pelo cromo?") {
        return "icon";
      }
      break;

    case "[Separate] Stop!":
      if HasChoice(choices, "[Ignore Nika] Anderson's all yours.") {
        return "icon";
      }
      break;

    case "[Separar.] Chega!":
      if HasChoice(choices, "[Ignorar a Nika.] O Anderson é todo seu.") {
        return "icon";
      }
      break;

    // Ex-Factor: accept the job to preserve the rest of Judy's questline.
    case "Yeah, I'll help.":
      if HasChoice(choices, "Can't do this. It's a bad idea.") {
        return "icon";
      }
      break;
    case "Tá, eu ajudo.":
      if HasChoice(choices, "Não mesmo. É uma má ideia.") || HasChoice(choices, "Não mesmo. É uma péssima ideia.") {
        return "icon";
      }
      break;

    // Talkin' 'Bout a Revolution: agree to keep the plan progressing.
    case "You can count on me.":
      if HasChoice(choices, "I'm sorry, but I can't.") {
        return "  ·  Accepts an optional job.";
      }
      if HasChoice(choices, "Sorry, not for me. Gotta manage on your own.") {
        return "icon";
      }
      break;
    case "Pode contar comigo.":
      if HasChoice(choices, "Foi mal, mas não vai dar.") {
        return "  ·  Aceita uma missão opcional.";
      }
      if HasChoice(choices, "Eu passo. Já cansei de política.") {
        return "  ·  Mantém a missão aberta.";
      }
      if HasChoice(choices, "Foi mal, não conta comigo. Vai ter que se virar sozinha.") {
        return "icon";
      }
      break;

    // With a Little Help from My Friends: preserve Panam's plan.
    case "Rather not interfere.":
      if HasChoice(choices, "Panam's swayed Cassidy and the others.") {
        return "icon";
      }
      break;
    case "Melhor não interferir.":
      if HasChoice(choices, "A Panam arrastou o Cassidy e os outros.") {
        return "icon";
      }
      break;

    // Violence: the optional favor pays and can preserve later content.
    case "OK. I'll take care of it.":
      if HasChoice(choices, "No. Not doing it.") {
        return "  ·  Recommended: Keeps an extra reward available.";
      }
      break;
    case "Beleza, vou dar um jeito.":
      if HasChoice(choices, "Nem pensar. Não vou fazer isso.") {
        return "  ·  Recomendado: Mantém uma recompensa extra disponível.";
      }
      break;

    // Violence: taking the payment still allows reporting the evidence.
    case "OK. Eddies, please.":
      if HasChoice(choices, "Tell me why you're doing this.") {
        return "icon";
      }
      break;
    case "Tá bom. Edinhos, por favor.":
      if HasChoice(choices, "Me diz por que tá fazendo isso.") {
        return "icon";
      }
      break;

    // The Damned: prior choices can open a peaceful entrance.
    case "Got along with Brigitte, why would this be any different?":
      if HasChoice(choices, "Fine, we're going.") {
        return "icon";
      }
      break;
    case "Eu me dei bem com a Brigitte. Por que seria diferente?":
      if HasChoice(choices, "Tá, vamos indo.") {
        return "icon";
      }
      break;

    // The Man Who Killed Jason Foreman: keep the conversation open.
    case "\"Whatever I did\"? Let me enlighten you.":
      if HasChoice(choices, "Expect me to just forgive you?") {
        return "icon";
      }
      break;
    case "Não sabe o que fez? Deixa eu te lembrar.":
      if HasChoice(choices, "Acha mesmo que eu só vou te perdoar?") {
        return "icon";
      }
      break;

    // The Man Who Killed Jason Foreman: hear him out before deciding.
    case "[Put gun to Rinder's head] Choose your words carefully.":
      if HasChoice(choices, "[Shoot] I've heard enough.") {
        return "icon";
      }
      break;
    case "[Apontar a arma para a cabeça do Rinder.] Cuidado com o que vai falar.":
      if HasChoice(choices, "[Atirar.] Me cansei desse papo furado.") {
        return "icon";
      }
      break;

    // The Man Who Killed Jason Foreman: arrange help and preserve the optional job.
    case "You'll call Regina.":
      if HasChoice(choices, "[Lower weapon] Hand over your dog tag.") {
        return "  ·  Recommended: Keeps the optional job open and adds help.";
      }
      break;
    case "Você vai ligar pra Regina.":
      if HasChoice(choices, "[Baixar a arma.] Me dá sua plaqueta de identificação.") {
        return "  ·  Recomendado: Mantém a missão opcional e consegue ajuda.";
      }
      break;

    // The Ripperdoc: defer payment to open the follow-up.
    case "Pay you once the job's done.":
      if HasChoice(choices, "Got the money.") {
        return "  ·  Recommended: Deferring payment opens a follow-up.";
      }
      break;
    case "Eu te pago quando o trabalho acabar.":
      if HasChoice(choices, "Consegui a grana.") {
        return "  ·  Recomendado: Adiar o pagamento abre uma missão posterior.";
      }
      break;

    // Pisces: refuse the payment to keep the questline open.
    case "Don't want your eddies.":
      if HasChoice(choices, "Thanks.") {
        return "  ·  Recommended: Keeps the questline open.";
      }
      break;
    case "Não quero o seu dinheiro.":
      if HasChoice(choices, "Obrigada.") || HasChoice(choices, "Obrigado.") {
        return "  ·  Recomendado: Mantém a sequência de missões aberta.";
      }
      break;

    // Leave in Silence: ask about the offer. The sources disagree on whether
    // this reply is necessary, so the hint only describes the conversation.
    case "What now? What about the help I was promised?":
      if HasChoice(choices, "Starting to have my doubts.") {
        return "icon";
      }
      break;
    case "E agora? E a ajuda que você me prometeu?":
      if HasChoice(choices, "Tô começando a ter minhas dúvidas.") {
        return "icon";
      }
      break;

    // I Fought the Law: sq012, node 24. Leaving advances the investigation.
    case "Gonna look around some more.":
      if HasChoice(choices, "[Leave club] All right. Let's delta.") {
        return "  ·  Recommended: Check for optional evidence before leaving.";
      }
      break;
    case "Vou ter que procurar um pouco mais.":
      if HasChoice(choices, "[Sair da boate.] Tá na hora de dar o delta.") {
        return "  ·  Recomendado: Procure provas opcionais antes de sair.";
      }
      break;

    // Raymond Chandler Evening: mq040, node 130. Explain before advising Pepe.
    case "She was seeing a ripper.":
      if HasChoice(choices, "I'm done with this. She'll tell you herself.") {
        return "icon";
      }
      break;
    case "Ela estava visitando um medicânico.":
      if HasChoice(choices, "Já cansei disso. Ela vai te contar.") {
        return "icon";
      }
      break;

    // Gimme Danger: join the optional recon.
    case "Might as well.":
      if HasChoice(choices, "Not this time.") {
        return "icon";
      }
      break;
    case "É o jeito.":
      if HasChoice(choices, "Não dessa vez.") {
        return "icon";
      }
      break;

    // I'll Fly Away: accept before the quest window closes.
    case "I'll help.":
      if HasChoice(choices, "I can't now.") {
        return "icon";
      }
      break;
    case "Eu te ajudo.":
      if HasChoice(choices, "Agora não posso.") {
        return "icon";
      }
      break;

    // Raymond Chandler Evening: hear Cynthia out to keep a later option open.
    case "Go on – let's hear it.":
      if HasChoice(choices, "Should be talking to your partner, not some random merc.") {
        return "icon";
      }
      break;
    case "Vai nessa — me fala.":
      if HasChoice(choices, "Era pra eu falar com teu parceiro, não com gente aleatória.") {
        return "icon";
      }
      break;

    // Spy in the Jungle: this outcome opens The Show Must Go On.
    case "[Destroy the biomonitor] Sorry… I can't.":
      if HasChoice(choices, "[Hand over the biomonitor] Knock yourself out.") {
        return "  ·  Recommended: Opens a follow-up job.";
      }
      break;
    case "[Destruir o biomonitor] Desculpa… Não posso.":
      if HasChoice(choices, "[Entregar o biomonitor.] Fica à vontade.") {
        return "  ·  Recomendado: Abre uma missão posterior.";
      }
      break;

    // Raymond Chandler Evening: mq040_03_ripperdoc, choice node 81.
    case "She loves you, you gonk.":
      if HasChoice(choices, "You're right.") && HasChoice(choices, "Not my problem.") {
        return "icon";
      }
      break;
    case "Ela te ama, seu burrão.":
      if HasChoice(choices, "Tem razão.") && HasChoice(choices, "Não é problema meu.") {
        return "icon";
      }
      break;

    // Fortunate Son: mq021_03_ending, node 18. Which delivery caption appears
    // depends on what V already learned. The two options need not coexist.
    case "[Set down] I've got the implant... but it's infected.":
    case "[Entregar.] Consegui o implante... mas tá bichado.":
      return "icon";

    // Small Man, Big Mouth: take the job to keep the quest open.
    case "All right, I'm in.":
      if HasChoice(choices, "Nope – I'm out.") || HasChoice(choices, "Bye, Kirk. Find another gonk to do your dirty work.") {
        return "icon";
      }
      break;
    case "Beleza, conta comigo.":
      if HasChoice(choices, "Não. Tô fora.") || HasChoice(choices, "Tchau, Kirk. Acha outra otária pra fazer teu trabalho sujo.") {
        return "icon";
      }
      break;

    // Big Pete's Got Big Problems: taking the deal completes the gig and pays more.
    case "Deal.":
      if HasChoice(choices, "Neural matrix – how'll you get it back?")
        && !HasChoice(choices, "[Hang up] No deal, not handin' Songbird over.")
        && !HasChoice(choices, "She's yours, but I want nothing in return.") {
        return "  ·  Keeps another ending available.";
      }
      if HasChoice(choices, "Fuck you.") {
        return "  ·  Accepting gives a permanent 20% discount.";
      }
      if HasChoice(choices, "Fine, but I don't want your money.") {
        return "  ·  Recommended: Completes the contract with an extra payment.";
      }
      break;
    case "Feito.":
      if HasChoice(choices, "Tá, mas eu não quero o seu dinheiro.") {
        return "  ·  Recomendado: Conclui o contrato com um pagamento extra.";
      }
      break;

    // Paid in Full: paying the outstanding balance opens the shop.
    case "Want to pay off my debt.":
      return "  ·  Recommended: Unlocks a shop after payment.";
    case "Quero pagar minha dívida.":
      return "  ·  Recomendado: O pagamento libera uma loja.";

    // The Prophet's Song: unique lifepath and quest options can avoid combat.
    case "Being called a \"werewolf\" is flattering, if anything.":
      if HasChoice(choices, "Leave him alone. He's harmless.") && !HasChoice(choices, "How's life with the Aldecaldos?") {
        return "icon";
      }
      break;
    case "How's life with the Aldecaldos?":
      if HasChoice(choices, "Leave him alone. He's harmless.") {
        return "icon";
      }
      break;
    case "Ser chamado de “lobisomem” é, no mínimo, um elogio.":
      if HasChoice(choices, "Deixa ele em paz. Ele é inofensivo.") && !HasChoice(choices, "Como vai a vida com os Aldecaldos?") {
        return "icon";
      }
      break;
    case "Como vai a vida com os Aldecaldos?":
      if HasChoice(choices, "Deixa ele em paz. Ele é inofensivo.") {
        return "icon";
      }
      break;

    // Freedom of the Press: keep the conversation open at each stage.
    case "Regina was your mentor?":
    case "A Regina era sua mentora?":
    case "You dying wouldn't change a thing.":
    case "Você morrer não vai mudar nada.":
      return "icon";

    // The Pickup: rescue Brick if the confrontation leaves the option available.
    case "[Disarm charge] Gotta free 'im.":
    case "[Desarmar carga.] Precisamos soltar ele.":
      return "icon";

    // Automatic Love: align the available peaceful approaches in order of preference.
    case "Wanna end up like Jotaro Shobo?":
    case "Quer acabar que nem o Jotaro Shobo?":
      return "icon";
    case "I'll tell the media everything.":
      if !HasChoice(choices, "Wanna end up like Jotaro Shobo?") {
        return "icon";
      }
      break;
    case "Vou contar tudo pras mídias.":
      if !HasChoice(choices, "Quer acabar que nem o Jotaro Shobo?") {
        return "icon";
      }
      break;
    case "Gonna take this to the news.":
      if !HasChoice(choices, "Wanna end up like Jotaro Shobo?") && !HasChoice(choices, "I'll tell the media everything.")
        && HasChoice(choices, "Could end you with my bare hands.") {
        return "icon";
      }
      break;
    case "Vou divulgar isso tudo.":
      if !HasChoice(choices, "Quer acabar que nem o Jotaro Shobo?") && !HasChoice(choices, "Vou contar tudo pras mídias.")
        && (HasChoice(choices, "Se eu quiser, acabo contigo no braço.") || HasChoice(choices, "Eu acabo contigo com minhas próprias mãos.")) {
        return "icon";
      }
      break;
    case "Your bosses should know how you treat customers.":
      if !HasChoice(choices, "Wanna end up like Jotaro Shobo?") && !HasChoice(choices, "I'll tell the media everything.") && !HasChoice(choices, "Gonna take this to the news.") {
        return "icon";
      }
      break;
    case "Seus chefes deviam aprender a tratar os clientes.":
      if !HasChoice(choices, "Quer acabar que nem o Jotaro Shobo?") && !HasChoice(choices, "Vou contar tudo pras mídias.") && !HasChoice(choices, "Vou divulgar isso tudo.") {
        return "icon";
      }
      break;

    // Woman of La Mancha: preserve a peaceful route with the lifepath option.
    case "You with the Aldecaldos?":
      if HasChoice(choices, "[Transfer picture] Looking for Anna Hamill.") || HasChoice(choices, "[Transfer photo] Looking for Anna Hamill.") {
        return "icon";
      }
      break;
    case "Você é dos Aldecaldos?":
      if HasChoice(choices, "[Transferir imagem.] Tô procurando a Anna Hamill.") || HasChoice(choices, "[Transferir imagem.] Estou procurando a Anna Hamill.") {
        return "icon";
      }
      break;
    case "Leave town, find a nomad clan.":
    case "Sai da cidade, procura um clã nômade.":
      return "icon";

    // Fortunate Son: the attribute check gives the information directly.
    case "Did anyone tamper with the implant?":
    case "Alguém mexeu nesse implante?":
      return "icon";

    // The Space in Between: finish the conversation without losing a vendor.
    case "[Stand] She's just upset.":
      if HasChoice(choices, "[Punch]") {
        return "icon";
      }
      break;
    case "[Levantar.] Ela só tá chateada.":
      if HasChoice(choices, "[Bater.]") {
        return "icon";
      }
      break;

    // An Inconvenient Killer: complete the contract peacefully for a better payout.
    case "Simmer down – let's talk.":
    case "Pega leve aí. Vamos conversar.":
    case "Leave Night City.":
    case "Saia de Night City.":
      return "icon";

    // Talent Academy: ask about the extra condition before committing either way.
    case "You're using Tommie as a bargaining chip?":
    case "O Tommie é só uma moeda de troca pra você?":
      return "icon";

    // Scrolls before Swine: discussing the footage opens options for the resolution.
    case "I've seen what's on them.":
      if HasChoice(choices, "[Give recordings] Here you go.") {
        return "icon";
      }
      break;
    case "Eu vi o que tem gravado aí.":
      if HasChoice(choices, "[Entregar as gravações.] Prontinho.") {
        return "icon";
      }
      break;

    // These Boots Are Made for Walkin': recover the unique vehicle peacefully.
    case "Buy the car off you.":
      return "  ·  Recommended: Pay to recover a unique vehicle.";
    case "Compro o carro de você.":
      return "  ·  Recomendado: Pague para recuperar um veículo único.";

    // I Don't Wanna Hear It: negotiate to keep a later side job open.
    case "Deep breaths. Let's talk.":
    case "Respira fundo, vamos conversar.":
    case "Hold it. What's this about a deal?":
    case "Espera. Que história de acordo é essa?":
    case "Label screwed all of us.":
    case "A gravadora ferrou a gente.":
      return "icon";

    // Zen Master sequence: the free choices progress identically to the donations.
    case "I'll take it for free.":
      if HasChoice(choices, "[Pay] OK.") {
        return "icon";
      }
      break;
    case "Vou querer de graça.":
      if HasChoice(choices, "[Pagar.] Beleza.") {
        return "icon";
      }
      break;
    case "Can't say no to free stuff.":
      if HasChoice(choices, "[Pay] Fair enough.") {
        return "icon";
      }
      break;
    case "Como negar algo de graça?":
      if HasChoice(choices, "[Pagar.] Justo.") {
        return "icon";
      }
      break;
    case "Nothing.":
      if HasChoice(choices, "[Pay] Is this enough?") {
        return "icon";
      }
      break;
    case "Nada.":
      if HasChoice(choices, "[Pagar.] Isso aqui dá?") {
        return "icon";
      }
      break;
    case "How does free sound?":
      if HasChoice(choices, "[Pay] Hope this'll do.") {
        return "icon";
      }
      break;
    case "Que tal nada?":
      if HasChoice(choices, "[Pagar.] Acho que isso dá.") {
        return "icon";
      }
      break;

    // Dazed and Confused: this scene unlocks the bat and the vehicle.
    case "Tell him that he's your sister.":
      return "  ·  Recommended: Opens an extra reward.";
    case "Fala pra ele que ele é sua irmã.":
      return "  ·  Recomendado: Dá acesso a uma recompensa extra.";

    // Birds with Broken Wings: refuse the inflated price before it is lowered.
    case "'S all right, I'll manage.":
      if HasChoice(choices, "[Pay] Be glad to get any help…") {
        return "icon";
      }
      break;
    case "Relaxa, eu me viro.":
      if HasChoice(choices, "[Pagar.] Qualquer ajuda é bem-vinda…") {
        return "icon";
      }
      break;

    // Dogtown Saints: avoid escalating the first exchange.
    case "Everyone chill.":
      if HasChoice(choices, "Can shoot from here just fine.") {
        return "icon";
      }
      break;
    case "Relaxa, pessoal.":
      if HasChoice(choices, "Eu atiro daqui mesmo.") {
        return "icon";
      }
      break;
    case "Just tell her, doc.":
    case "Fala pra ela, doutor.":
      return "icon";

    // Space Oddity: take the free Streetkid option when available, or use Body.
    case "That briefcase is more trouble than it's worth.":
      if HasChoice(choices, "I'll buy it off you.") {
        return "icon";
      }
      break;
    case "Essa maleta aí só vai arranjar problema pra vocês.":
      if HasChoice(choices, "Eu compro de vocês.") {
        return "icon";
      }
      break;
    case "Give it to me. Now.":
      if HasChoice(choices, "I'll buy it off you.") && !HasChoice(choices, "That briefcase is more trouble than it's worth.") {
        return "icon";
      }
      break;
    case "Pode ir me passando. Agora.":
      if HasChoice(choices, "Eu compro de vocês.") && !HasChoice(choices, "Essa maleta aí só vai arranjar problema pra vocês.") {
        return "icon";
      }
      break;

    // Only Pain: Streetkid V can learn what happened and send the officers away.
    case "Is this how you protect and serve?":
    case "É assim que você protege e serve?":
      return "icon";
    case "I'll deal with him.":
      if HasChoice(choices, "I was just about to leave.") || HasChoice(choices, "I was just leaving, officer. Enjoy your evening.") {
        return "icon";
      }
      break;
    case "Eu cuido dele.":
      if HasChoice(choices, "Eu já tava de saída.") || HasChoice(choices, "Eu já tava de saída chefia. Uma boa noite.") {
        return "icon";
      }
      break;

    // Gun Music: the Body check can secure a peaceful exit.
    case "I'd think real hard about your next move.":
    case "Eu pensaria duas vezes antes de fazer alguma coisa.":
      return "icon";

    // Clampdown: accept King's job. Generic captions require their paired replies.
    case "Hell yeah.":
      if HasChoice(choices, "It’s not for me.") {
        return "  ·  Recommended: Accept and head there within 24 in-game hours.";
      }
      break;
    case "Com certeza.":
      if HasChoice(choices, "Tenho que ir.") && HasChoice(choices, "Nada pra mim, valeu.") {
        return "icon";
      }
      if HasChoice(choices, "Tô fora.") {
        return "  ·  Recomendado: Aceite e vá até lá em até 24 horas do jogo.";
      }
      break;
    case "Fine. I'm convinced.":
      if HasChoice(choices, "No can do.") || HasChoice(choices, "Have to find someone else.") {
        return "  ·  Recommended: Accept and head there within 24 in-game hours.";
      }
      break;
    case "Tá, me convenceu.":
      if HasChoice(choices, "Não vai rolar.") || HasChoice(choices, "Vai ter que ser outra pessoa.") {
        return "  ·  Recomendado: Aceite e vá até lá em até 24 horas do jogo.";
      }
      break;

    // Olive Branch: the gig still closes and the alternate resolution pays more.
    case "[Let Alex out] It's complicated. Hop out.":
    case "[Free Alex] Get outta here. Before I change my mind.":
    case "[Soltar o Alex.] É complicado. Vai embora.":
    case "[Soltar Alex.] Some daqui — antes que eu mude de ideia.":
      return "icon";

    // Balls to the Wall: use contacts if unlocked, otherwise steer away from the frame-up.
    case "See if I can't call in some favors. Could work somethin' out.":
    case "Eu posso cobrar uns favores aí, posso dar um jeito.":
      return "icon";
    case "At this stage… run for the hills, guys.":
      if HasChoice(choices, "Gotta frame Yuri.") && !HasChoice(choices, "See if I can't call in some favors. Could work somethin' out.") {
        return "  ·  Recommended: A safer option that preserves the reward.";
      }
      break;
    case "Nessa situação… é melhor vocês sumirem.":
      if HasChoice(choices, "Vamos culpar o Yuri.") && !HasChoice(choices, "Eu posso cobrar uns favores aí, posso dar um jeito.") {
        return "  ·  Recomendado: Opção mais segura que preserva a recompensa.";
      }
      break;

    // Run This Town: the fallback can still secure a compromise at the wake.
    case "[Show your weapon] You would plunge Dogtown into chaos?":
      if HasChoice(choices, "No. You do not get a new toy, Bennett.") {
        return "  ·  Recommended: Press for an agreement.";
      }
      break;
    case "[Mostrar a arma.] Você levaria Dogtown ao caos?":
      if HasChoice(choices, "Não. Você não vai ter um brinquedo novo, Bennett.") {
        return "  ·  Recomendado: Pressiona por um acordo.";
      }
      break;

    // Heroes: invite Misty to the ceremony.
    case "You really oughta come.":
      if HasChoice(choices, "Guess I understand.") {
        return "icon";
      }
      break;
    case "Você deveria ir.":
      if HasChoice(choices, "Acho que te entendo.") {
        return "icon";
      }
      break;

    // Life During Wartime: ask for the lead.
    case "I just want Hellman.":
      if HasChoice(choices, "You don't have a choice.") {
        return "icon";
      }
      break;
    case "Só quero o Hellman.":
      if HasChoice(choices, "Você não tem escolha.") {
        return "icon";
      }
      break;
    case "I'm losing my patience.":
      if HasChoice(choices, "You don't know, or you don't wanna tell us?") {
        return "icon";
      }
      break;
    case "Tô perdendo a paciência.":
      if HasChoice(choices, "Você não sabe ou não quer contar?") {
        return "icon";
      }
      break;

    // Beat on the Brat: an extra wager offers a unique prize and risks another fight.
    case "Toss in your sniper rifle.":
      return "  ·  Recommended: Adds a unique prize to the wager.";
    case "Quero teu fuzil de precisão.":
      return "  ·  Recomendado: Inclui um prêmio único na aposta.";

    // The Glen: keep the unique car and leave César the money.
    case "Keep the eddies. Car's all I want.":
      return "  ·  Recommended: Keep the unique prize and leave the cash.";
    case "Fica com o edinho. Eu só quero o carro.":
      return "  ·  Recomendado: Fique com o prêmio único e deixe o dinheiro.";

    // Beat on the Brat: winning gives a trophy. Throwing the fight pays more.
    case "No way. I'm out.":
      if HasChoice(choices, "I'll do it.") {
        return "  ·  Recommended: Fight for a unique trophy.";
      }
      break;
    case "Nem a pau, tô fora.":
      if HasChoice(choices, "Conta comigo.") || HasChoice(choices, "Vou sim.") {
        return "  ·  Recomendado: Dispute um troféu único.";
      }
      break;

    // Machine Gun: complete the job. Regina can return the weapon without its AI.
    case "OK. I'll take you to Regina.":
      if HasChoice(choices, "No. I'm keeping you.") {
        return "  ·  Recommended: Completes the handover. The weapon can return without its AI.";
      }
      break;
    case "Tá. Eu te devolvo pra Regina.":
      if HasChoice(choices, "Não. Vou ficar com você.") {
        return "  ·  Recomendado: Conclui a entrega. A arma pode voltar sem a IA.";
      }
      break;
    case "[Hand over Skippy]":
      return "  ·  Recommended: Completes the handover. The weapon can return without its AI.";
    case "[Entregar o Capanga.]":
      return "  ·  Recomendado: Conclui a entrega. A arma pode voltar sem a IA.";

    // Bring Me the Head of Gustavo Orta: end the meeting without fighting.
    case "Not shooting anybody. I believe you.":
      return "icon";
    case "Eu não vou atirar em ninguém — acredito em você.":
      return "icon";

    // Dogtown Saints: can end the encounter without a fight.
    case "Give Nika her brother.":
      return "  ·  Recommended: Can resolve the standoff peacefully.";
    case "Entrega o irmão da Nika.":
      return "  ·  Recomendado: Pode resolver o impasse em paz.";

    // Run This Town: leave room for a compromise.
    case "Show some respect for the dead.":
      if HasChoice(choices, "[Show your weapon] Accept the fucking terms.") {
        return "icon";
      }
      break;
    case "Que tal respeitar os mortos?":
      if HasChoice(choices, "[Mostrar a arma.] Aceita as condições, caralho.") {
        return "icon";
      }
      break;

    // Waiting for Dodger: if the two officers survive, fighting opens a follow-up.
    case "[Draw weapon] Enough playing around.":
      if HasChoice(choices, "He’s telling the truth.") {
        return "  ·  Recommended: A fight can open a follow-up and yield a unique item.";
      }
      break;
    case "[Sacar a arma.] Chega dessa brincadeira.":
      if HasChoice(choices, "Ele tá falando a verdade.") {
        return "  ·  Recomendado: O confronto pode abrir uma missão e render um item único.";
      }
      break;

    // Shot by Both Sides: offer the data for an extra payment.
    case "Got something better. Data.":
      return "icon";
    case "Consegui algo melhor: dados.":
      return "icon";

    // A Day in the Life: help at either opportunity to keep the job open.
    case "[Stand] Sure, I'll help.":
    case "[Levantar.] De boa, eu ajudo.":
      return "icon";

    // Spellbound: negotiate a higher payout on the alternate sale branch. (mq015, node 11)
    case "Not sellin' at that price. Need more.":
      if HasChoice(choices, "All yours.") {
        return "icon";
      }
      break;
    case "Não vendo por esse preço. Quero mais.":
      if HasChoice(choices, "Todo seu.") {
        return "icon";
      }
      break;

    // Report the lead to collect the mission payment. (mq018, node 21)
    case "Not exactly...":
      if HasChoice(choices, "That's right. No new information.") {
        return "icon";
      }
      break;
    case "Não exatamente...":
      if HasChoice(choices, "Pois é. Não descobri nada.") {
        return "icon";
      }
      break;

    // Full Disclosure: admit reading the data to preserve the better payout. (mq024, node 18)
    case "All right, you got me.":
      if HasChoice(choices, "It couldn't have been me.") {
        return "icon";
      }
      break;
    case "Tá, você me pegou.":
      if HasChoice(choices, "Não tem como ter sido eu.") {
        return "icon";
      }
      break;

    // Full Disclosure: back out of blackmail to preserve the normal reward. (mq024, node 94)
    case "I was just kidding.":
      if HasChoice(choices, "How much for keeping my mouth shut?") {
        return "icon";
      }
      break;
    case "Era só brincadeira.":
      if HasChoice(choices, "Quanto pra eu calar a minha boca?") {
        return "icon";
      }
      break;

    // Accept the offered reward instead of refusing it. (mq025, node 504)
    case "Thanks.":
      if HasChoice(choices, "Shove it.") {
        return "icon";
      }
      break;
    case "Obrigada.":
    case "Obrigado.":
      if HasChoice(choices, "Enfia no rabo.") {
        return "icon";
      }
      break;

    // Heroes: complete the optional funeral speech. (sq018, node 1048)
    case "[Stand] Always go back to the time we first met.":
      if HasChoice(choices, "[Stand and say nothing]") {
        return "icon";
      }
      break;
    case "[Levantar.] Sempre me lembro de quando nos conhecemos.":
      if HasChoice(choices, "[Levantar-se e ficar em silêncio.]") {
        return "icon";
      }
      break;

    // Complete the recording before leaving to preserve the completion reward. (sq023, node 934)
    case "[Hammer nail]":
      if HasChoice(choices, "[Quit]") {
        return "icon";
      }
      break;
    case "[Martelar o prego.]":
      if HasChoice(choices, "[Sair.]") {
        return "icon";
      }
      break;

    // Full Disclosure: answering honestly opens the higher-paying branch.
    case "Yes, I did.":
      if HasChoice(choices, "Of course not.") {
        return "icon";
      }
      break;
    case "Sim, com certeza.":
      if HasChoice(choices, "Claro que não.") {
        return "icon";
      }
      break;
    // We Gotta Live Together: accept the revolver after winning the contest.
    case "[Take revolver] Thanks.":
      if HasChoice(choices, "Your gun, can't accept it.") {
        return "icon";
      }
      break;
    case "[Pegar o revólver.] Obrigada.":
      if HasChoice(choices, "A arma é sua, não posso aceitar.") {
        return "icon";
      }
      break;

    // Search and Destroy: use the agreed signal to get inside. (q112, node 39)
    case "[Knock four times]":
      if HasChoice(choices, "[Knock once]") {
        return "icon";
      }
      break;
    case "[Bater quatro vezes.]":
      if HasChoice(choices, "[Bater uma vez.]") {
        return "icon";
      }
      break;

    // Shoot to Thrill: enter the contest instead of declining. (mq008, node 40)
    case "I'm in.":
      if HasChoice(choices, "Nah, not for me.") {
        return "icon";
      }
      break;
    case "Tô dentro.":
      if HasChoice(choices, "Não é pra mim.") {
        return "icon";
      }
      break;

    // The Pickup: accept the credchip to retain the optional payment route. (q003, node 2869)
    case "[Take credchip] Fine. Deal.":
      if HasChoice(choices, "Nah. Deal's off.") {
        return "icon";
      }
      break;
    case "[Pegar chipcard.] Beleza. Fechado.":
      if HasChoice(choices, "Não. Nada feito.") {
        return "icon";
      }
      break;

    // Spellbound: accept the payout after negotiating. (node 61)
    case "Sounds right.":
      if HasChoice(choices, "Fuck you.") {
        return "icon";
      }
      break;
    case "Acho justo.":
      if HasChoice(choices, "Vai se foder.") {
        return "icon";
      }
      break;

    // Raymond Chandler Evening: intervene without opening the fight. (node 18)
    case "Mama Welles doesn't like fights.":
      if HasChoice(choices, "Fine. Do what you want.") {
        return "icon";
      }
      break;
    case "A Mama Welles não gosta de briga.":
      if HasChoice(choices, "Beleza. Faz o que você quiser.") {
        return "icon";
      }
      break;

    // Run This Town: the conciliatory report can preserve the regular payment.
    case "Did what I could.":
      if HasChoice(choices, "It is what it is. Gotta live with it.") {
        return "icon";
      }
      break;
    case "Fiz o que dava.":
      if HasChoice(choices, "É vida que segue. Aceita que dói menos.") {
        return "icon";
      }
      break;

    // Raymond Chandler Evening: the sympathetic reply grants the larger payment.
    case "'Cause I knew you were in trouble.":
      if HasChoice(choices, "'Cause I know you got scratch.") {
        return "icon";
      }
      break;
    case "Porque eu sabia que você tava com problema.":
      if HasChoice(choices, "Porque eu sei que você tem grana.") {
        return "icon";
      }
      break;

    // Concrete Cage Trap: use the inhaler found for Tiny Mike before using your own.
    case "[Give inhaler] There.":
      if HasChoice(choices, "[Give your inhaler] There.") {
        return "icon";
      }
      break;
    case "[Entregar inalador.] Toma.":
      if HasChoice(choices, "[Entregar seu inalador.] Toma.") {
        return "icon";
      }
      break;

    // Spy in the Jungle: hear the offer and accept the deal to open an optional job.
    case "Make it quick.":
      if HasChoice(choices, "Too bad. Got a \"job\" to do too.") {
        return "icon";
      }
      break;
    case "Fala logo.":
      if HasChoice(choices, "Uma pena. Tenho um “trabalho” pra fazer também.") {
        return "icon";
      }
      break;
    case "Fine. Deal.":
      if HasChoice(choices, "Unfortunately, I do care.") {
        return "icon";
      }
      break;
    case "Beleza. Fechado.":
      if HasChoice(choices, "Infelizmente eu ligo.") {
        return "icon";
      }
      break;

    // I'll Fly Away: stay until the end to receive the optional rewards.
    case "Sure thing.":
      if HasChoice(choices, "I gotta go.") && HasChoice(choices, "Nothing for me, thanks.") {
        return "icon";
      }
      break;

    // Accept Bill’s payment when he offers it. (node 21)
    case "Nice of ya, thanks.":
      if HasChoice(choices, "Bill, don't be a gonk.") {
        return "icon";
      }
      break;
    case "Legal da sua parte, valeu.":
      if HasChoice(choices, "Bill, larga de bobeira.") {
        return "icon";
      }
      break;

    // The Heist: the optional direct hack grants its own reward. (q005, node 914)
    case "Lemme neutralize him.":
      if HasChoice(choices, "What now?") {
        return "icon";
      }
      break;
    case "Deixa eu neutralizar ele.":
      if HasChoice(choices, "E agora?") {
        return "icon";
      }
      break;

    // Only Pain: hear the explanation and keep the payment option open. (mq005, node 63)
    case "The truth. What did they want from you?":
      if HasChoice(choices, "Nothing. It's your lucky day.") {
        return "icon";
      }
      break;
    case "A verdade. O que eles queriam de você?":
      if HasChoice(choices, "Nada. É o seu dia de sorte.") {
        return "icon";
      }
      break;

    // Only Pain: request payment without attacking. (mq005, node 71)
    case "Hand over your eddies.":
      if HasChoice(choices, "Go on, get outta here.") {
        return "icon";
      }
      break;
    case "Me passa seus edinhos.":
      if HasChoice(choices, "Vai, some daqui.") {
        return "icon";
      }
      break;

    // Only Pain: request the larger payment when the check is available. (mq005, node 159)
    case "Give me everything you've got.":
      if HasChoice(choices, "That'll do.") {
        return "icon";
      }
      break;
    case "Pode vir com tudo o que você tem.":
      if HasChoice(choices, "Vai resolver.") {
        return "icon";
      }
      break;

    // Violence: optional payment route after securing the evidence. (mq019, node 4)
    case "Snoopin' on you, Liam.":
      if HasChoice(choices, "Sorry, wrong room.") {
        return "  ·  Gather the evidence before confronting him.";
      }
      break;
    case "Só de olho em você, Liam.":
      if HasChoice(choices, "Opa, sala errada.") {
        return "  ·  Reúna as provas antes de confrontá-lo.";
      }
      break;

    // Full Disclosure: the dialogue unlocked by Intelligence increases the payout.
    case "What daemons did you use?":
    case "Que daemons você usou?":
      return "icon";

    // Freedom of the Press: de-escalate the conversation with Max.
    case "Nope, I'm not.":
      if HasChoice(choices, "Max, drop the gun!") {
        return "icon";
      }
      break;
    case "Não, não sou.":
      if HasChoice(choices, "Max, larga a arma!") {
        return "icon";
      }
      break;
    case "She just wants to help.":
      if HasChoice(choices, "That gun loaded?") {
        return "icon";
      }
      break;
    case "Ela só quer ajudar.":
      if HasChoice(choices, "Essa arma tá carregada?") {
        return "icon";
      }
      break;
    case "She deserves a chance. Just talk to her.":
      if HasChoice(choices, "This is starting to bore me. Let's go.") {
        return "icon";
      }
      break;
    case "Ela merece uma chance. Fala com ela.":
      if HasChoice(choices, "Tá começando a ficar chato. Vamos embora.") {
        return "icon";
      }
      break;

    // Woman of La Mancha: keep the option to resolve the gig peacefully.
    case "Here to warn you.":
      if HasChoice(choices, "I can tell you who took the job.") {
        return "icon";
      }
      break;
    case "Vim aqui te avisar.":
      if HasChoice(choices, "Posso te contar quem aceitou o trabalho.") {
        return "icon";
      }
      break;
    case "Just wanna help you.":
      if HasChoice(choices, "Yeah, that was a threat.") {
        return "icon";
      }
      break;
    case "Eu só quero te ajudar.":
      if HasChoice(choices, "Sim, foi uma ameaça.") {
        return "icon";
      }
      break;
    // The evasive reply leads to a route that requires the Nomad exit.
    case "Your buddies at the NCPD.":
      if HasChoice(choices, "It doesn't matter.") {
        return "icon";
      }
      break;
    case "Seus camaradas da polícia.":
      if HasChoice(choices, "Não importa.") {
        return "icon";
      }
      break;

    // Roads to Redemption: preserve the chance to intervene after hearing them out.
    case "[Draw weapon] Cuff me. I dare you.":
      return "  ·  Recommended: Protects the client, but starts a fight.";
    case "[Sacar a arma.] Me algema aí. Duvido.":
      return "  ·  Recomendado: Protege a cliente, mas inicia um confronto.";

    // The Pickup: keep negotiation available when Jackie moves to intervene.
    case "[Calm Jackie] Jackie, sit down.":
    case "[Acalmar Jackie.] Jackie, senta.":
      return "icon";

    // The Beast in Me: leave room for the peaceful outcome after the race.
    case "Yeah. Let him go.":
      if HasChoice(choices, "Do what you have to do.") {
        return "  ·  Recommended: Can preserve an extra reward.";
      }
      break;
    case "É. Deixa ele ir.":
      if HasChoice(choices, "Faz o que você tiver que fazer.") {
        return "  ·  Recomendado: Pode preservar uma recompensa extra.";
      }
      break;

    // With a Little Help from My Friends: agree to join the plan.
    case "OK, I'm in.":
      if HasChoice(choices, "Don't wanna get involved.") {
        return "icon";
      }
      break;
    case "Beleza, tô dentro.":
      if HasChoice(choices, "Não quero me envolver.") {
        return "icon";
      }
      break;

    // They Won't Go When I Go: accept the invitation to keep the job open.
    case "Of course.":
      if HasChoice(choices, "No thanks.") {
        return "icon";
      }
      break;
    case "Mas é claro.":
      if HasChoice(choices, "Não, valeu.") {
        return "icon";
      }
      break;

    // Lucretia My Reflection: recommend staying when the player can opt out.
    case "Doin' this 'cause I need to survive.":
      if HasChoice(choices, "You're right. I'm out.") {
        return "  ·  Recommended: Keeps more options open.";
      }
      break;
    case "Tô fazendo isso porque preciso sobreviver.":
      if HasChoice(choices, "Tem razão. Eu tô fora.") {
        return "  ·  Recomendado: Mantém mais opções abertas.";
      }
      break;

    // Sinnerman: keep the chain open before the later decision about payment.
    case "Want me to come... with you?":
      if HasChoice(choices, "I'm not going anywhere.") {
        return "  ·  Recommended: Keeps the questline open.";
      }
      break;
    case "Você quer que eu vá… com vocês?":
      if HasChoice(choices, "Não vou pra lugar nenhum.") || HasChoice(choices, "Eu não vou pra lugar nenhum.") {
        return "  ·  Recomendado: Mantém a sequência de missões aberta.";
      }
      break;
    case "[Get in] So be it, I'll go.":
      return "  ·  Recommended: Keeps the questline open.";
    case "[Entrar.] Tudo bem, eu vou.":
      return "  ·  Recomendado: Mantém a sequência de missões aberta.";

    case "Fixer sent me.":
      if HasChoice(choices, "GPS signal.") {
        return "icon";
      }
      break;

    case "Um canal me mandou.":
      if HasChoice(choices, "Sinal GPS.") {
        return "icon";
      }
      break;

    case "If it doesn't work, give it to me.":
      if HasChoice(choices, "Give it, or I call MaxTac.") {
        return "icon";
      }
      break;

    case "Se não funciona, então me dá.":
      if HasChoice(choices, "Me dá ou eu chamo a MAX-TAC.") {
        return "icon";
      }
      break;

    case "His death would change nothing.":
      if HasChoice(choices, "Do what you want, but give me the drugs.") {
        return "icon";
      }
      break;

    case "A morte dele não muda nada.":
      if HasChoice(choices, "Faz o que você quiser, mas me dá os remédios.") {
        return "icon";
      }
      break;

    case "Other poltician's will make use of his death.":
      if HasChoice(choices, "They'll say you're a psycho.") {
        return "icon";
      }
      break;

    case "Os outros políticos vão só aproveitar a morte dele.":
      if HasChoice(choices, "Vão dizer que você é um psicopata.") {
        return "icon";
      }
      break;

    case "[Get out] Coffee with a rock star? Why not.":
      return "icon";

    case "[Sair.] Café com uma estrela do rock? Por que não?":
      return "icon";

    case "[Take keys] Thank you.":
      return "icon";

    case "[Pegar as chaves.] Agradeço.":
      return "icon";

    case "[Take shard] Maybe. Whaddaya think I wanna do?":
      return "icon";

    case "[Pegar o caco.] Talvez. E o que você acha que eu vou fazer?":
      return "icon";

    case "Why protect that rich asshole?":
      return "icon";

    case "Pra que proteger esse riquinho arrombado?":
      return "icon";

    case "It's worse...":
      if HasChoice(choices, "You were right, an affair...") {
        return "  ·  Recommended: Revealing what you found opens a follow-up.";
      }
      break;

    case "É pior...":
      if HasChoice(choices, "Tava, ele tá tendo um caso...") {
        return "  ·  Recomendado: Contar o que descobriu abre uma continuação.";
      }
      break;

    case "Love your style, really interesting.":
      return "icon";

    case "Adorei seu estilo, muito interessante.":
      return "icon";

    case "Hold on, wanna eavesdrop…":
      return "icon";

    case "Espera, quero ouvir mais…":
      return "icon";

    case "[Search file – Blind_n_Dead]":
      return "icon";

    case "[Pesquisar arquivo – Blind_n_Dead]":
      return "icon";

    case "Take him home, to his family.":
      if HasChoice(choices, "Take him to Vik Vektor's clinic.") {
        return "icon";
      }
      break;

    case "Leva ele pra casa, pra famíla.":
      if HasChoice(choices, "Vamos levá-lo pro Viktor Vektor.") {
        return "icon";
      }
      break;

    case "[Pay with own money] As we agreed.":
      return "  ·  Recommended: Paying this way keeps a later option open.";

    case "[Pagar com o próprio dinheiro.] Conforme o combinado.":
      return "  ·  Recomendado: Pagar assim mantém aberta uma opção mais adiante.";

    case "OK. So where's this hideout?":
    case "Fine. Where's this den?":
      return "  ·  Recommended: The detour can earn you an iconic weapon.";

    case "Tá. E onde fica o esconderijo?":
    case "Então tá. Onde fica esse esconderijo?":
      return "  ·  Recomendado: O desvio pode render uma arma icônica.";

    case "Você não sabe com quem tá mexendo nessa porra.":
      if HasChoice(choices, "[Pagar.] Pega o dinheiro.") {
        return "icon";
      }
      break;

    case "You don't know who you're fucking with.":
      if HasChoice(choices, "[Pay off] Take the money.") {
        return "icon";
      }
      break;

    case "Vou te mostrar como consertar sem as barras.":
      return "icon";

    case "I'll tell you how to fix them without rods.":
      return "icon";

    case "[Put weapon away] Got lucky today.":
      return "  ·  Recommended: Sparing him makes a unique vehicle easier to find.";

    case "[Baixar arma.] É o seu dia de sorte.":
      return "  ·  Recomendado: Poupar abre uma pista para encontrar um veículo único.";

    case "[Stand] Let's try Edgewood Farm.":
      if HasChoice(choices, "[Stand] I vote Poppy Farm.") {
        return "icon";
      }
      break;

    case "[Levantar.] Vamos pra Fazenda de Edgewood.":
      if HasChoice(choices, "[Levantar.] Voto na Fazenda do Poppy.") {
        return "icon";
      }
      break;

    case "I wanna congratulate you.":
      if HasChoice(choices, "Blackmail you, of course.") {
        return "icon";
      }
      break;

    case "Quero te parabenizar.":
      if HasChoice(choices, "Te chantagear, obviamente.") {
        return "icon";
      }
      break;

    case "Give it to me.":
      if HasChoice(choices, "Who killed the preacher's son?") {
        return "icon";
      }
      break;

    case "Me dá logo.":
      if HasChoice(choices, "Quem matou o filho do pregador?") {
        return "icon";
      }
      break;

    case "Actually, was just leaving.":
      if HasChoice(choices, "[Draw weapon] Think I'll be all right.") {
        return "  ·  Recommended: Leaving peacefully keeps a later option open.";
      }
      break;

    case "Na verdade, eu tava de saída.":
      if HasChoice(choices, "[Sacar arma.] Acho que eu vou ficar bem.") {
        return "  ·  Recomendado: Sair em paz mantém aberta uma opção mais adiante.";
      }
      break;

    case "My priority's winning.":
      if HasChoice(choices, "Sorry, Claire, but I can't help.") {
        return "  ·  Recommended: For both cars, remind Claire of her promise by text.";
      }
      break;

    case "A minha prioridade é ganhar.":
      if HasChoice(choices, "Foi mal, Claire, não posso te ajudar.") {
        return "  ·  Recomendado: Para ganhar os dois carros, lembre Claire da promessa por SMS.";
      }
      break;

    case "Okay, I'll still drive. But only to win.":
      return "  ·  Recommended: For both cars, remind Claire of her promise by text.";

    case "Tá, eu dirijo. Mas só pra ganhar.":
      return "  ·  Recomendado: Para ganhar os dois carros, lembre Claire da promessa por SMS.";

    case "How'd Andrew die?":
      return "icon";

    case "Como o Andrew morreu?":
      return "icon";

    case "I visited Andrew's grave.":
      return "icon";

    case "Eu visitei o túmulo do Andrew.":
      return "icon";

    case "Calling the fixer. No fast moves.":
      if HasChoice(choices, "[Shoot Hasan] Sorry it had to end this way.") {
        return "  ·  Recommended: Keeps a peaceful resolution available.";
      }
      break;

    case "Tô ligando pro canal. Sem movimentos bruscos.":
      if HasChoice(choices, "[Atirar no Hasan.] Foi mal ter que acabar assim.") {
        return "  ·  Recomendado: Mantém aberta uma saída pacífica.";
      }
      break;

    case "Grab the implant, but let Hasan go.":
      return "  ·  Recommended: This can open a follow-up with a unique reward.";

    case "Pegue o implante, mas solta o Hasan depois.":
      return "  ·  Recomendado: Pode abrir uma continuação com recompensa única.";

    case "No way.":
      if HasChoice(choices, "Fine.") {
        return "  ·  Recommended: Refusing the payment keeps the questline open.";
      }
      break;

    case "Não mesmo.":
      if HasChoice(choices, "Fechado.") {
        return "  ·  Recomendado: Recusar o pagamento mantém as próximas missões abertas.";
      }
      break;

    case "[Take biomonitor] We have a deal.":
      return "  ·  Recommended: Keeps an optional reward available.";

    case "[Pegar o biomonitor.] Negócio fechado.":
      return "  ·  Recomendado: Mantém uma recompensa opcional disponível.";

    case "[Lower weapon] Hand over your dog tag.":
      if !HasChoice(choices, "You'll call Regina.") {
        return "  ·  Recommended: Sparing him opens an optional job.";
      }
      break;

    case "[Baixar a arma.] Me dá sua plaqueta de identificação.":
      if !HasChoice(choices, "Você vai ligar pra Regina.") {
        return "  ·  Recomendado: Poupar abre uma missão opcional.";
      }
      break;

    // Treating Symptoms: the Corpo question can unlock a later message and job.
    case "An undercover NetWatch agent?":
      if HasChoice(choices, "And my name’s Lizzy Wizzy.") {
        return "  ·  Recommended: Can open a follow-up if you spare the target.";
      }
      break;
    case "Um agente disfarçado da NetWatch?":
      if HasChoice(choices, "E eu sou a Lizzy Wizzy.") {
        return "  ·  Recomendado: Pode abrir uma missão se você poupar o alvo.";
      }
      break;

    case "Fine, finish your op.":
      return "  ·  Recommended: This can unlock a follow-up job.";

    case "Beleza. Termina a sua operação.":
      return "  ·  Recomendado: Pode desbloquear uma missão posterior.";

    case "[Get out] Do what he says.":
      if HasChoice(choices, "[Get out and draw weapon] Stay in the car. I'll deal with them.") {
        return "icon";
      }
      break;

    case "[Sair.] Faz o que ele tá falando.":
      if HasChoice(choices, "[Sair e sacar a arma.] Fica no carro. Eu cuido deles.") {
        return "icon";
      }
      break;

    case "[Take medal] Didn't expect this.":
      return "icon";

    case "[Pegar a medalha.] Não esperava por isso.":
      return "icon";
  }
  return "";
}

private func EDNC_StoryDecisionById(choices: array<String>, text: String) -> String {
  switch TDBID.ToNumber(TDBID.Create(text)) {
    case 83409440909ul:
      if HasChoice(choices, 183123560229ul) {
        return "  ·  Escolha de história";
      }
      break;
    case 66421585056ul:
      if HasChoice(choices, 143807147992ul) {
        return "  ·  Story choice";
      }
      break;
    case 183123560229ul:
      if HasChoice(choices, 83409440909ul) {
        return "  ·  Escolha de história";
      }
      break;
    case 143807147992ul:
      if HasChoice(choices, 66421585056ul) {
        return "  ·  Story choice";
      }
      break;
    case 233344014819ul:
      if HasChoice(choices, 190713642338ul) {
        return "  ·  Escolha de história";
      }
      break;
    case 179697199848ul:
      if HasChoice(choices, 122762361932ul) {
        return "  ·  Story choice";
      }
      break;
    case 190713642338ul:
      if HasChoice(choices, 233344014819ul) {
        return "  ·  Escolha de história";
      }
      break;
    case 122762361932ul:
      if HasChoice(choices, 179697199848ul) {
        return "  ·  Story choice";
      }
      break;
  }
  return "";
}

private func EDNC_StoryDecision(choices: array<String>, text: String) -> String {
  let indexedHint = EDNC_StoryDecisionById(choices, text);
  if NotEquals(indexedHint, "") {
    return indexedHint;
  }
  let route = FirestarterRoute(text);
  if route != 0 {
    for choice in choices {
      let otherRoute = FirestarterRoute(choice);
      if (route == 1 && otherRoute == 2) || (route == 2 && otherRoute == 1) {
        return "  ·  Escolha de história";
      }
      if (route == 3 && otherRoute == 4) || (route == 4 && otherRoute == 3) {
        return "  ·  Story choice";
      }
    }
  }

  switch text {
    // Ironclad: reprogram for the reward or return later.
    case "[Reprogram the robot]":
      if HasChoice(choices, "[Wipe the robot's memory]") {
        return "  ·  Opens a later reward.";
      }
      break;
    case "[Reprogramar o robô.]":
      if HasChoice(choices, "[Apagar a memória do robô.]") {
        return "  ·  Libera uma recompensa depois.";
      }
      break;
    case "[Leave the robot be]":
      if HasChoice(choices, "[Wipe the robot's memory]") {
        return "  ·  Lets you return and reprogram it later.";
      }
      break;
    case "[Deixar o robô em paz.]":
      if HasChoice(choices, "[Apagar a memória do robô.]") {
        return "  ·  Permite voltar e reprogramar depois.";
      }
      break;

    case "Could still call Reed. You forget I have that option?":
      if HasChoice(choices, "Think trusting Arasaka's risky but worth it.") {
        return "  ·  Story choice";
      }
      break;

    case "Ainda posso ligar pro Reed. Esqueceu que ainda tenho essa opção?":
      if HasChoice(choices, "Acho que confiar na Arasaka é arriscado, mas vale.") {
        return "  ·  Escolha de história";
      }
      break;

    case "[Call Reed] Done deal, Johnny, I've decided.":
      if HasChoice(choices, "Damn, you're right. Don't have the heart to to do it.") {
        return "  ·  Story choice";
      }
      break;

    case "[Ligar para o Reed.] Eu já decidi, Johnny. Vou aceitar o acordo.":
      if HasChoice(choices, "Porra, você tem razão. Não tenho coragem de fazer isso.") {
        return "  ·  Escolha de história";
      }
      break;

    // The Killing Moon: the call and direct approach change how the finale unfolds.
    case "[Call Reed] Reed'll take care of you.":
      if HasChoice(choices, "[Pick up Songbird] Time to go, So Mi.") || HasChoice(choices, "[Pick up Songbird] Wake the hell up.") {
        return "  ·  Story choice";
      }
      break;
    case "[Liga para o Reed.] O Reed vai cuidar de você.":
      if HasChoice(choices, "[Pegar a Songbird.] Hora de ir, Song.") || HasChoice(choices, "[Pegar a Songbird.] Acorda, caramba.") {
        return "  ·  Escolha de história";
      }
      break;

    // No Easy Way Out: mq306_03_expo_ripper, choice node 179.
    case "Yeah, throw the fuckin' fight. Safer that way.":
      if HasChoice(choices, "Fuck the Animals. Don't throw it.") {
        return "  ·  Story choice";
      }
      break;
    case "Fuck the Animals. Don't throw it.":
      if HasChoice(choices, "Yeah, throw the fuckin' fight. Safer that way.") {
        return "  ·  Story choice";
      }
      break;
    case "É, entrega essa merda dessa luta. É mais seguro assim.":
      if HasChoice(choices, "Os Animais que se fodam. Não entrega a luta.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Os Animais que se fodam. Não entrega a luta.":
      if HasChoice(choices, "É, entrega essa merda dessa luta. É mais seguro assim.") {
        return "  ·  Escolha de história";
      }
      break;

    // The Killing Moon: alternate captions in the phone and timed decisions.
    case "[Draw weapon] Sorry, man.":
      if HasChoice(choices, "[Holster weapon] All yours, but you'll help me live on.") {
        return "  ·  Story choice";
      }
      break;
    case "[Sacar a arma.] Foi mal, cara.":
      if HasChoice(choices, "[Guardar a arma.] Pode levá-la, mas você vai me ajudar a sobreviver.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Deal.":
      if HasChoice(choices, "[Hang up] No deal, not handin' Songbird over.") {
        return "  ·  Story choice";
      }
      if HasChoice(choices, "She's yours, but I want nothing in return.") {
        return "  ·  Story choice";
      }
      break;
    case "Combinado.":
      if HasChoice(choices, "[Desligar.] Nada feito. Não vou entregar a Songbird.")
        || HasChoice(choices, "Ela é sua, mas não quero nada em troca.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Fechado.":
      if HasChoice(choices, "[Desligar.] Nada feito. Não vou entregar a Songbird.") {
        return "  ·  Escolha de história";
      }
      break;

    // Dazed and Confused: if the extra-reward option is absent, this is still a choice.
    case "Convince him that he's a clone created by the FIA.":
    case "[Send Tool's letter] Here – your lines.":
      return "  ·  Story choice";
    case "Convença ele que ele é um clone criado pela FIA.":
    case "[Mandar para ela a carta do Tool.] Estas são suas falas.":
      return "  ·  Escolha de história";

    // The Heist: q005_14_after_escape, node 952. Where Jackie's body goes decides
    // which version of Heroes you get in Act 2.
    case "Take him home, to his family.":
      if HasChoice(choices, "Take him to Vik Vektor's clinic.") {
        return "  ·  Best: full Heroes – ofrenda, the ARCH, his guns.";
      }
      break;
    case "Leva ele pra casa, pra famíla.":
      if HasChoice(choices, "Vamos levá-lo pro Viktor Vektor.") {
        return "  ·  Melhor: Heróis completo – velório, a ARCH, as armas dele.";
      }
      break;
    case "Take him to Vik Vektor's clinic.":
      if HasChoice(choices, "Take him home, to his family.") {
        return "  ·  Short Heroes: no ofrenda, no Jackie's guns.";
      }
      break;
    case "Vamos levá-lo pro Viktor Vektor.":
      if HasChoice(choices, "Leva ele pra casa, pra famíla.") {
        return "  ·  Heróis curto: sem velório, sem as armas do Jackie.";
      }
      break;

    // Automatic Love: q105_03c_dollhouse_woodman, node 1357. Killing Woodman
    // removes the Ex-Factor revenge branch; his computer gives the same lead.
    case "Sorry, done playing nice.":
      if HasChoice(choices, "I'll pay for info.") {
        return "  ·  Killing him cuts Judy's revenge in Ex-Factor.";
      }
      break;
    case "Foi mal, cansei de pegar leve.":
      if HasChoice(choices, "Eu te pago pelas informações.") {
        return "  ·  Matar ele corta a vingança da Judy no Ex-Factor.";
      }
      break;

    // River: sq021_11_finale, node 163/318. Bowing out costs the romance.
    case "Do whatcha gotta do, but count me out.":
      if HasChoice(choices, "I'll help you.") || HasChoice(choices, "We both will.") {
        return "  ·  Loses the romance with River.";
      }
      break;
    case "Faz o que tiver que fazer, mas não conta comigo.":
      if HasChoice(choices, "Nós dois vamos matá-lo.") || HasChoice(choices, "Nós dois vamos.") {
        return "  ·  Perde o romance com o River.";
      }
      break;

    // The Pickup: the available payment and combat branches have different rewards.
    case "[Shoot Royce] I've had enough.":
    case "[Draw weapon] Fuck you, Royce.":
    case "[Pay with Militech chip] Careful, got a virus on there.":
    case "[Pay with Militech chip] Militech's on your trail.":
    case "[Show Militech shard] Eddies're right here.":
    case "[Take credchip] We got a deal, then.":
      return "  ·  Story choice";
    case "[Atirar no Royce.] Já chega.":
    case "[Sacar arma.] Vai se foder, Royce.":
    case "[Pagar com o chip da Militech.] Cuidado que tem vírus.":
    case "[Pagar com o chip da Militech.] A Militech tá na cola de vocês.":
    case "[Mostrar caco da Militech.] O edinho tá aqui.":
    case "[Pegar chipcard.] Temos um acordo, então.":
      return "  ·  Escolha de história";
    case "[Call Reed] I've decided, Johnny.":
    case "You're right. Can't go through with it.":
    case "[Wait for AV]":
      return "  ·  Story choice";
    case "[Ligar para o Reed.] Eu já decidi, Johnny.":
    case "Tem razão, não dá pra continuar com isso.":
    case "[Esperar o VA.]":
      return "  ·  Escolha de história";
    case "So you had a choice.":
    case "You pathetic piece of shit.":
      return "  ·  Story choice";
    case "Então você teve uma escolha.":
    case "Você é um bostão.":
      return "  ·  Escolha de história";

    // Transmission: peace or combat with the Voodoo Boys determines The Damned entrance.
    case "Actually, was just leaving.":
    case "[Draw weapon] Think I'll be all right.":
    case "Rather just settle the score.":
    case "Waste of time. Want nothing to do with you.":
      return "  ·  Story choice";
    case "Na verdade, eu tava de saída.":
    case "[Sacar arma.] Acho que eu vou ficar bem.":
    case "Quero mesmo é acertar as contas.":
    case "Perda de tempo. Não quero nada com você.":
      return "  ·  Escolha de história";

    // War Pigs: sparing Frank preserves him, confronting him yields the Apparition pistol.
    case "I'm nobody to Abernathy.":
    case "You're pathetic.":
    case "Want you to open your eyes.":
    case "Go ahead, try.":
      if HasChoice(choices, "I'm nobody to Abernathy.") || HasChoice(choices, "Want you to open your eyes.") {
        return "  ·  Story choice";
      }
      break;
    case "Não sou ninguém pra Abernathy.":
    case "Você é um ridículo.":
    case "Quero que você abra os olhos.":
    case "Experimenta pra ver.":
      if HasChoice(choices, "Não sou ninguém pra Abernathy.") || HasChoice(choices, "Quero que você abra os olhos.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Fine. I'll do it.":
    case "I won't do it.":
      if HasChoice(choices, "Not about to even watch.") {
        return "  ·  Story choice";
      }
      break;
    case "Beleza. Deixa comigo.":
    case "Não mesmo.":
      if HasChoice(choices, "Não quero nem ver.") {
        return "  ·  Escolha de história";
      }
      break;
    case "[Sit] Stay strong, you can do it.":
    case "[Sit] You're a true rebel, a true revolutionary.":
    case "[Clasp hands] You go head and pray. I'll be right here.":
    case "[Clasp hands] Fine. I'll pray.":
      return "  ·  Story choice";
    case "[Sentar.] Força. Você dá conta.":
    case "[Sentar.] Você é um verdadeiro rebelde, um revolucionário.":
    case "[Fechar os punhos.] Você reza aí, que eu fico aqui.":
    case "[Fechar os punhos.] Beleza. Eu rezo.":
      return "  ·  Escolha de história";
    case "[Sit] This is crazy, don't do it.":
    case "[Sit] Got pure intentions, but this isn't the way to act on them.":
      return "  ·  Story choice";
    case "[Sentar.] Não faz isso. É idiotice.":
    case "[Sentar.] Você tem boas intenções, mas esse não é o jeito de demonstrar.":
      return "  ·  Escolha de história";
    case "Fine.":
    case "Fine. I can live with that.":
      if HasChoice(choices, "You're not going anywhere.") {
        return "  ·  Taking the deal opens the safe and locked rooms.";
      }
      break;
    case "Fechou.":
    case "Tá bom. Dá pra viver com isso.":
      if HasChoice(choices, "Você não vai a lugar nenhum.") {
        return "  ·  Aceitar o acordo abre o cofre e as salas trancadas.";
      }
      break;
    case "You're not going anywhere.":
      if HasChoice(choices, "Fine.") || HasChoice(choices, "Fine. I can live with that.") {
        return "  ·  Refusing leaves the rooms locked.";
      }
      break;
    case "Você não vai a lugar nenhum.":
      if HasChoice(choices, "Fechou.") || HasChoice(choices, "Tá bom. Dá pra viver com isso.") {
        return "  ·  Recusar mantém as salas trancadas.";
      }
      break;
    case "[Incapacitate agent] Convo's going nowhere.":
    case "[Incapacitate agent] Jabber, jabber, you talk too much.":
    case "A deal? With you? Gotta be kidding.":
      return "  ·  Story choice";
    case "OK, fine.":
      if HasChoice(choices, "[Incapacitate agent] Convo's going nowhere.") || HasChoice(choices, "[Incapacitate agent] Jabber, jabber, you talk too much.") {
        return "  ·  Story choice";
      }
      break;
    case "Twenty percent.":
      if HasChoice(choices, "A deal? With you? Gotta be kidding.") {
        return "  ·  Story choice";
      }
      break;
    case "I don’t believe you. Delete the testimony.":
    case "We'll do the leak, but Tommie gets signed.":
    case "We'll do the leak.":
    case "Heard enough. The data – now.":
    case "Surprise – it's money.":
    case "Could also just put all this to rest.":
    case "Body's Johnny's. I'll go.":
    case "Wanna live out whatever life I got left.":
    case "Goin' with Alt, you live on.":
    case "[Hang up] No deal, not handin' Songbird over.":
    case "Think trusting Arasaka's risky but worth it.":
    case "Gonna ask Panam for help.":
    case "Think you and Rogue should go.":
    case "[Sign contract] I want to live.":
    case "[Refuse to sign] I'm going back to Earth.":
    case "[Reset Delamain's core and preserve its integrity]":
    case "[Force personalities to merge with Delamain]":
    case "[Kill So Mi] OK. I'll do it.":
    case "[Kill So Mi] Fine.":
    case "[Spare So Mi] Won't do it.":
    case "[Spare So Mi] So Mi, I need the FIA's help. So I need you alive.":
    case "[Holster weapon] All yours, but you'll help me live on.":
    case "[Holster weapon] Take her. Don't want nothin' in return.":
    case "[Holster weapon] She's yours, but I want nothing in return.":
    case "[Draw weapon] So Mi's not yours to take.":
    case "[Holster weapon] Deal.":
    case "[Toss pills] I know. Exactly what we're gonna do.":
    case "It's not Holt. You're being brainwashed.":
      return "  ·  Story choice";
    case "Fine. We have a deal.":
      if HasChoice(choices, "I don’t believe you. Delete the testimony.") {
        return "  ·  Story choice";
      }
      break;
    case "I want you behind bars.":
    case "Don't want anything.":
      if HasChoice(choices, "Surprise – it's money.") {
        return "  ·  Story choice";
      }
      break;
    case "Fuck your offer.":
      if HasChoice(choices, "We'll do the leak.") || HasChoice(choices, "We'll do the leak, but Tommie gets signed.") {
        return "  ·  Story choice";
      }
      break;
    case "Don't have much to add.":
      if HasChoice(choices, "It's not Holt. You're being brainwashed.") {
        return "  ·  Story choice";
      }
      break;
    case "[Incapacitar agente.] Essa conversa não vai dar em nada.":
    case "[Incapacitar agente.] Blá-blá-blá... Você fala demais.":
    case "Negociar? Com você? Só pode ser sacanagem.":
      return "  ·  Escolha de história";
    case "Ok, tudo bem.":
      if HasChoice(choices, "[Incapacitar agente.] Essa conversa não vai dar em nada.") || HasChoice(choices, "[Incapacitar agente.] Blá-blá-blá... Você fala demais.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Vinte por cento.":
      if HasChoice(choices, "Negociar? Com você? Só pode ser sacanagem.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Não acredito em você. Apaga o depoimento.":
    case "A gente vaza as informações, mas o Tommie vai ser contratado.":
    case "A gente vai vazar as informações.":
    case "Já ouvi o suficiente. Me dá os dados — agora.":
    case "É grana – surpresa!":
    case "Podia também por um fim em tudo isso.":
    case "O corpo é do Johnny. Eu vou.":
    case "Quero viver o que restou da minha vida.":
    case "Quero viver o resto da vida que tenho.":
    case "Eu vou com a Alt. Você pode viver.":
    case "[Desligar.] Nada feito. Não vou entregar a Songbird.":
    case "Acho que confiar na Arasaka é arriscado, mas vale.":
    case "Vou pedir ajuda pra Panam.":
    case "Acho que você e a Rogue deveriam ir.":
    case "[Assinar o contrato.] Quero viver.":
    case "[Recusar-se a assinar.] Vou voltar pra Terra.":
    case "[Reiniciar núcleo do Delamain e preservar sua integridade.]":
    case "[Forçar as personalidades a se combinarem com o Delamain.]":
    case "[Matar a Song.] Tá. Eu faço.":
    case "[Matar a Song.] Tudo bem.":
    case "[Matar a So Mi.] Tudo bem.":
    case "[Poupar a Song.] Não vai dar.":
    case "[Poupar a Song.] Song, preciso da ajuda da FIA. Então você tem que viver.":
    case "[Poupar a So Mi.] Não vou fazer isso.":
    case "[Poupar a So Mi.] So Mi, preciso da ajuda da FIA... Então você tem que viver.":
    case "[Guardar a arma.] Pode levá-la, mas você vai me ajudar a sobreviver.":
    case "[Guardar a arma.] Pode levá-la. Não quero nada em troca.":
    case "[Guardar arma.] Ela é sua, mas não quero nada em troca.":
    case "[Sacar a arma.] A So Mi não lhe pertence.":
    case "[Guardar arma.] Combinado.":
    case "[Jogar o remédio fora.] Eu sei. E sei exatamente o que a gente deve fazer.":
    case "Não é o Holt. Estão fazendo lavagem cerebral em você.":
      return "  ·  Escolha de história";
    case "Beleza. Negócio fechado.":
      if HasChoice(choices, "Não acredito em você. Apaga o depoimento.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Quero você preso.":
    case "Quero porra nenhuma não.":
      if HasChoice(choices, "É grana – surpresa!") {
        return "  ·  Escolha de história";
      }
      break;
    case "Oferta é o caralho.":
      if HasChoice(choices, "A gente vai vazar as informações.") || HasChoice(choices, "A gente vaza as informações, mas o Tommie vai ser contratado.") {
        return "  ·  Escolha de história";
      }
      break;
    case "Não tenho muito a dizer.":
      if HasChoice(choices, "Não é o Holt. Estão fazendo lavagem cerebral em você.") {
        return "  ·  Escolha de história";
      }
      break;
  }
  return "";
}

private func EDNC_IsOurIcon(part: ref<InteractionChoiceCaptionPart>, id: TweakDBID) -> Bool {
  let icon = part as InteractionChoiceCaptionIconPart;
  return IsDefined(icon) && IsDefined(icon.iconRecord) && Equals(icon.iconRecord.GetID(), id);
}

private func EDNC_WithIcon(caption: InteractionChoiceCaption, icon: ref<ChoiceCaptionIconPart_Record>) -> InteractionChoiceCaption {
  let parts: array<ref<InteractionChoiceCaptionPart>>;
  if IsDefined(icon) {
    let temp: InteractionChoiceCaption;
    InteractionChoiceCaption.AddPartFromRecord(temp, icon);
    if ArraySize(temp.parts) > 0 {
      ArrayPush(parts, temp.parts[0]);
    }
  }
  for part in caption.parts {
    if !EDNC_IsOurIcon(part, t"ChoiceCaptionParts.EDNC_FreeGain") {
      ArrayPush(parts, part);
    }
  }
  caption.parts = parts;
  return caption;
}

// The identity check uses the result of the last casino bet.
@addMethod(DialogHubLogicController)
private func EDNC_RouletteAnswer(choices: array<String>, text: String) -> String {
  let winningAnswer: Bool;
  switch text {
    case "We won a mountain of cash in the end.":
      if !(HasChoice(choices, "We lost it all.")) {
        return "";
      }
      winningAnswer = true;
      break;
    case "Ganhamos muito edinho no final.":
      if !(HasChoice(choices, "Perdemos toda a grana.")) {
        return "";
      }
      winningAnswer = true;
      break;
    case "We lost it all.":
      if !(HasChoice(choices, "We won a mountain of cash in the end.")) {
        return "";
      }
      winningAnswer = false;
      break;
    case "Perdemos toda a grana.":
      if !(HasChoice(choices, "Ganhamos muito edinho no final.")) {
        return "";
      }
      winningAnswer = false;
      break;
    case "We lost everything.":
      if !(HasChoice(choices, "We made a fat stack of cash.") || HasChoice(choices, "We won heaps of eddies.")) {
        return "";
      }
      winningAnswer = false;
      break;
    case "Perdemos tudo.":
      if !(HasChoice(choices, "Fizemos muita grana.") || HasChoice(choices, "Ganhamos pilhas de edinhos.")) {
        return "";
      }
      winningAnswer = false;
      break;
    case "We won heaps of eddies.":
      if !(HasChoice(choices, "We lost everything.")) {
        return "";
      }
      winningAnswer = true;
      break;
    case "Ganhamos pilhas de edinhos.":
      if !(HasChoice(choices, "Perdemos tudo.")) {
        return "";
      }
      winningAnswer = true;
      break;
    case "We made a fat stack of cash.":
      if !(HasChoice(choices, "We lost everything.")) {
        return "";
      }
      winningAnswer = true;
      break;
    case "Fizemos muita grana.":
      if !(HasChoice(choices, "Perdemos tudo.")) {
        return "";
      }
      winningAnswer = true;
      break;
    default:
      return "";
  }

  let quests = GameInstance.GetQuestsSystem(GetGameInstance());
  if IsDefined(quests) && Equals(quests.GetFactStr("q303_casino_bet_won") != 0, winningAnswer) {
    return "icon";
  }
  return "";
}

@wrapMethod(DialogHubLogicController)
private func UpdateDialogHubData() {
  let choices: array<String>;
  for choice in this.m_data.choices {
    ArrayPush(choices, choice.localizedName);
  }

  // Abstain when more than one recommendation matches the same hub.
  let recommendedIndex = -1;
  let recommendation = "";
  let i = 0;
  for text in choices {
    let match = DialogueRecommendation(choices, text);
    if Equals(match, "") {
      match = EDNC_KeepUniqueItem(choices, text);
    }
    if Equals(match, "") {
      match = this.EDNC_RouletteAnswer(choices, text);
    }
    if NotEquals(match, "") {
      if recommendedIndex >= 0 {
        recommendedIndex = -1;
        break;
      }
      recommendedIndex = i;
      recommendation = match;
    }
    i += 1;
  }

  // Strip our previous marker if the same hub data is rendered again.
  let icon = TweakDBInterface.GetChoiceCaptionIconPartRecord(t"ChoiceCaptionParts.EDNC_FreeGain");
  i = 0;
  while i < ArraySize(choices) {
    let choice = this.m_data.choices[i];
    if i == recommendedIndex && Equals(recommendation, "icon") {
      choice.captionParts = EDNC_WithIcon(choice.captionParts, icon);
    } else {
      choice.captionParts = EDNC_WithIcon(choice.captionParts, null);
    }
    this.m_data.choices[i] = choice;
    i += 1;
  }

  wrappedMethod();

  if recommendedIndex >= 0 && recommendedIndex < ArraySize(this.m_itemControllers)
    && NotEquals(recommendation, "icon") && IsDefined(this.m_itemControllers[recommendedIndex]) {
    this.m_itemControllers[recommendedIndex].EDNC_AppendHint(recommendation);
  }

  if recommendedIndex < 0 {
    let count = Min(ArraySize(choices), ArraySize(this.m_itemControllers));
    i = 0;
    while i < count {
      let hint = EDNC_StoryDecision(choices, choices[i]);
      if NotEquals(hint, "") && IsDefined(this.m_itemControllers[i]) {
        this.m_itemControllers[i].EDNC_AppendHint(hint);
      }
      i += 1;
    }
  }
}

@addMethod(DialogChoiceLogicController)
public func EDNC_AppendHint(hint: String) {
  let text = inkTextRef.GetText(this.m_ActiveTextRef);
  if NotEquals(text, "") && !StrEndsWith(text, hint) {
    inkTextRef.SetText(this.m_ActiveTextRef, text + hint);
  }
}

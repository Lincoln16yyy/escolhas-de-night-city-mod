module EscolhasDeNightCity

@wrapMethod(MessangerReplyItemRenderer)
protected func OnJournalEntryUpdated(entry: wref<JournalEntry>, extraData: ref<IScriptable>) {
  wrappedMethod(entry, extraData);

  let choice = entry as JournalPhoneChoiceEntry;
  if !IsDefined(choice) {
    return;
  }

  let text = inkTextRef.GetText(this.m_labelPathRef);
  let hint = EDNC_PhoneReplyHint(text);
  if NotEquals(hint, "") {
    inkTextRef.SetText(this.m_labelPathRef, text + hint);
  }
}

private func EDNC_PhoneReplyHint(text: String) -> String {
  switch text {
    case "Sounds preem. Meet where?":
      return "  ·  Confirms interest in the races";
    case "Boto fé. Onde a gente se encontra?":
      return "  ·  Confirma o interesse nas corridas";
    case "Netrunning's in my blood. The hack, no doubt.":
      return "  ·  Chooses the netrunner gift";
    case "Trilhar rede tá no meu sangue. O hack, sem dúvida.":
      return "  ·  Escolhe o presente de netrunner";
    case "Call me old-fashioned, but I won't stake my life on anything less than good iron":
      return "  ·  Chooses the combat gift";
    case "Pode me chamar de tradicional, mas eu não arriscaria minha vida sem uma boa e velha arma.":
      return "  ·  Escolhe o presente de combate";
    case "New choom of mine had an accident recently. A localnet power surge overloaded his wreath and toasted the circuits.  Guy's been livin his life thinking he's this BD star ever since":
      return "  ·  Gets advice for an optional objective";
    case "Um tchum teve um acidente recentemente. Um pico de energia da rede local sobrecarregou a coroa e fritou os circuitos dele. Desde então, o cara tá achando que é uma estrela de ND":
      return "  ·  Pede conselho para um objetivo opcional";
    case "K I'll be there":
      return "  ·  Accepts the meeting";
    case "Tá, eu apareço lá":
      return "  ·  Aceita o encontro";
    case "A little too rich for me at the moment":
      return "  ·  You can pay and continue later";
    case "Quem me dera ter todo esse dinheiro":
      return "  ·  Você pode pagar e continuar depois";
    case "Shame. Was starting to like you...":
      return "  ·  Keeps the invitation available";
    case "Uma pena. Tava começando a gostar de você...":
      return "  ·  Mantém o convite disponível";
    case "Shame. Wanted to get a closer look at your ink":
      return "  ·  Keeps the invitation available";
    case "Uma pena. Queria tanto ver a sua tatuagem de perto":
      return "  ·  Mantém o convite disponível";
    case "On it":
      return "  ·  Resumes the chase";
    case "Xá comigo.":
      return "  ·  Retoma a perseguição";
    case "Gonk's askin for it… Won't let you down":
      return "  ·  Resumes the chase";
    case "Esse maluco tá pedindo... Vou lá resolver isso.":
      return "  ·  Retoma a perseguição";
    case "Everything's fine – I'm ready. What's the play?":
      return "  ·  Confirms you are ready to meet";
    case "Tá tudo certo e pronto. Qual é a jogada?":
      return "  ·  Confirma que você está pronto para o encontro";
    case "Ok, I'm in":
      return "  ·  Continues the job briefing";
    case "Beleza, tô dentro":
      return "  ·  Continua a conversa sobre o serviço";
    case "Where can I find these Rayfield techs?":
      return "  ·  Continues the job briefing";
    case "Onde eu acho os técnicos da Rayfield?":
      return "  ·  Continua a conversa sobre o serviço";
    case "Can't wait ;)":
      return "  ·  Replies to the event invitation";
    case "Mal posso esperar ;)":
      return "  ·  Responde ao convite do evento";
    case "I'm here. Where are you?":
      return "  ·  Checks where to meet";
    case "Eu tô aqui. Cadê você?":
      return "  ·  Confirma onde é o encontro";
    case "I'll be straight with you. This is a life or death situation. Fully serious":
      return "  ·  Explains why the request is urgent";
    case "Vou falar a real. É uma situação de vida ou morte. Sério mesmo.":
      return "  ·  Explica a urgência do pedido";
    case "OK, this evening then  – Afterlife. I'll be there":
      return "  ·  Confirms the meeting";
    case "Tá, hoje à noite então, na Afterlife. Estarei lá!":
      return "  ·  Confirma o encontro";
    case "Hey Rogue, need your help.":
      return "  ·  Asks for help";
    case "Ei, Rogue. Preciso da sua ajuda.":
      return "  ·  Pede ajuda para o serviço";
    case "Hey, mind if I channel some of your gearhead magic? Got my hands on a Yaiba Semimaru":
      return "  ·  Starts the upgrade job";
    case "Aqui, posso abusar da sua magia tecnológica? Tô com um Yaiba Semimaru aqui comigo.":
      return "  ·  Inicia o serviço de personalização";
    case "Yo, need the advice of a bonafide engine whisperer. You're talkin to the proud new owner of a Semimaru":
      return "  ·  Starts the upgrade job";
    case "Oi, preciso do conselho de quem manja de carros. Adivinha quem tem um Semimaru novinho em folha?":
      return "  ·  Inicia o serviço de personalização";
    case "Data's on the way now. Pulled everything from the system when I found it":
      return "  ·  Sends the data without a fee";
    case "Tô enviando os dados. Tirei tudo do sistema assim que toquei nele.":
      return "  ·  Envia os dados sem pagar";
    case "Say no more - all the 1s and 0s are in your hands. Hope you can do something with em":
      return "  ·  Sends the data without a fee";
    case "É pra já! Te mandei tudo quanto é 0 e 1. Tomara que sirva pra alguma coisa.":
      return "  ·  Envia os dados sem pagar";
    case "Hey, got my hands on a Yaiba Semimaru (crazy right?) Rides like a dream, but the CrystalCoat system's busted. Though an engine whisperer like you might have an idea":
      return "  ·  Starts the upgrade job";
    case "Aí, tem um Yaiba Semimaru aqui comigo (surreal, né?). Flutua nas ruas, mas tá com problema no sistema CrystalCoat. A guru dos motores sabe o que pode ser?":
      return "  ·  Inicia o serviço de personalização";
    case "Hey... hope the dust’s settled for ya. Wanna pick your brain on somethin' – just picked up a Semimaru. Runs like a dream, but the CrystalCoat’s offline":
      return "  ·  Starts the upgrade job";
    case "E aí... Espero que as coisas estejam mais calmas. Queria pedir sua ajuda com uma coisa aqui: acabei de arrumar um Semimaru. Corre que é uma beleza, mas o CrystalCoat não está funcionando.":
      return "  ·  Inicia o serviço de personalização";
    case "Wanna make the transfer myself. Rather be there in person if anything bugs out":
      return "  ·  Continues the transfer in person";
    case "Eu que vou fazer a transferência — prefiro estar pessoalmente caso dê algum xabu":
      return "  ·  Continua a transferência pessoalmente";
    case "I'll come to you and we'll cable you up. Don't wanna jam the connection":
      return "  ·  Continues the transfer in person";
    case "Vou até você pra plugar tudo direito — não quero nenhuma conexão malfeita":
      return "  ·  Continua a transferência pessoalmente";
    case "Got it. Easy enough":
      return "  ·  Wipe the tracking software to keep the car";
    case "Tá, moleza":
      return "  ·  Apague o rastreamento para ficar com o carro";
    case "You don't say... On it":
      return "  ·  Wipe the tracking software to keep the car";
    case "Não brinca… Tô na ativa":
      return "  ·  Apague o rastreamento para ficar com o carro";
    case "I'm here. The roof above Misty's Esoterica.":
      return "  ·  Confirms the pickup point";
    case "Tô aqui. Na cobertura em cima da Esotérica da Misty.":
      return "  ·  Confirma o ponto de embarque";
    case "Hey Mu, found a strange XBD on the street - maxtac takin down some cyberpsycho under the big hologoldfish. Then at the end of the scroll name David Martinez popped up. Mean anythin to you?":
      return "  ·  Starts the search";
    case "E aí, Muamar. Achei uma NDX esquisita na rua… Aparecia a MAX-TAC exterminando um ciberpsicopata embaixo do peixe-dourado holográfico. No fim da neurodança, apareceu o nome David Martinez. Já ouviu falar dele?":
      return "  ·  Inicia a busca";
    case "Reed, sending you data on the \"package\" bein delivered to Los Padres. Courtesy of a benevolent runner. Hope it has what we need":
      return "  ·  Sends the intel needed to plan the ambush";
    case "Reed, tô te mandando os dados do “pacote” que vai ser entregue em Los Padres. Cortesia de um trilha benevolente. Espero que seja o que precisamos":
      return "  ·  Envia os dados para planejar a emboscada";
    case "Reed, sending you data on the \"package\" bein delivered to Los Padres. Courtesy of a benevolent runner. Should have everything we need":
      return "  ·  Sends the intel needed to plan the ambush";
    case "Reed, tô te mandando os dados do “pacote” que vai ser entregue em Los Padres. Cortesia de um trilha benevolente. Deve ter tudo que precisamos":
      return "  ·  Envia os dados para planejar a emboscada";
    case "Reed, sending you data on the \"package\" bein delivered to Los Padres. Courtesy of a runner who owed me one":
      return "  ·  Sends the intel needed to plan the ambush";
    case "Reed, tô te mandando os dados do “pacote” que vai ser entregue em Los Padres. Cortesia de uma trilha que me devia uma":
      return "  ·  Envia os dados para planejar a emboscada";
    case "Reed, sending you data on the \"package\" bein delivered to Los Padres. Courtesy of a runner we can trust":
      return "  ·  Sends the intel needed to plan the ambush";
    case "Reed, tô te mandando os dados do “pacote” que vai ser entregue em Los Padres. Cortesia de uma trilha de confiança":
      return "  ·  Envia os dados para planejar a emboscada";
    case "Transferred the eddies. We'll be shooting at the Brainporium - check the address.":
      return "  ·  Confirms the shoot after payment";
    case "Edinhos transferidos. A gente vai gravar lá no Brainporium — tá aí o endereço.":
      return "  ·  Confirma a gravação após o pagamento";
    case "Hey, got some time to nab a car-snatcher":
      return "  ·  Resumes the job";
    case "Aí, arrumei tempo pra caçar ladrãozinho de carro.":
      return "  ·  Retoma o serviço";
    case "Yo, ready to burn some rubber":
      return "  ·  Resumes the job";
    case "Dane-se, bora cantar pneu.":
      return "  ·  Retoma o serviço";
    case "Time to end this chase for good":
      return "  ·  Resumes the chase";
    case "Hora de acabar com essa merda":
      return "  ·  Retoma a perseguição";
    case "Preem. I'm ready for another round. Ding ding.":
      return "  ·  Resumes the chase";
    case "Show. Conta comigo nessa. Vem ni mim.":
      return "  ·  Retoma a perseguição";
    case "On it. This is personal now.":
      return "  ·  Resumes the chase";
    case "Xá comigo. Agora é pessoal.":
      return "  ·  Retoma a perseguição";
    case "Point me in the right direction - I'll handle the rest":
      return "  ·  Resumes the chase";
    case "Só me falar onde, que eu cuido do resto":
      return "  ·  Retoma a perseguição";
    case "Dunno… it's a once-in-a-lifetime type of car. Plus, Arasaka kinda owes me one":
      return "  ·  Follow the car to keep a chance of getting it";
    case "Sei lá... a gente só vê uma caranga dessas uma vez na vida. E tem mais, Arasaka tá me devendo uma":
      return "  ·  Siga o carro para manter a chance de obtê-lo";
    case "Got a sec? Could use your help":
      return "  ·  Asks for help finding replacements";
    case "Tem um tempinho? Preciso da sua ajuda":
      return "  ·  Pede ajuda para conseguir substitutos";
    case "Got a moment for someone in need?":
      return "  ·  Asks for help finding replacements";
    case "Tem um tempinho pra alguém em apuros?":
      return "  ·  Pede ajuda para conseguir substitutos";
    case "Ahem… Word is the boys over Santo recently confiscated some generators… ;)":
      return "  ·  Follows up on the lead";
    case "Hm… Ao que tudo indica, uns amigos meus em Santo confiscaram uns geradores… ;)":
      return "  ·  Segue a pista para pedir ajuda";
    case "Got a biz request for ya. Need to move some cargo. Can you arrange a transport?":
      return "  ·  Asks for help arranging transport";
    case "Tenho um trabalho pra você. Preciso de transporte pra uma carga. Você consegue?":
      return "  ·  Pede ajuda para conseguir transporte";
    case "Need a favor I'm hopin you can help with. You game?":
      return "  ·  Asks for help arranging transport";
    case "Preciso de um favor e acho que você pode ajudar. Tá dentro?":
      return "  ·  Pede ajuda para conseguir transporte";
    case "Sure. When?":
      return "  ·  Accepts the contest invitation";
    case "Claro. Quando?":
      return "  ·  Aceita o convite para a competição";
    case "Haven't decided what I'll do with it yet.":
      return "  ·  Keep the component to use the offer later";
    case "Não decidi o que fazer ainda.":
      return "  ·  Guarde o componente para aproveitar a oferta depois";
    case "[Transferring data…]":
      return "  ·  Continues the software search";
    case "[Transferindo dados…]":
      return "  ·  Continua a busca pelos módulos";
    case "Sorry... Can I make it up to you next time?":
      return "  ·  Keeps the race series available";
    case "Foi mal... Posso te recompensar na próxima?":
      return "  ·  Mantém a sequência de corridas disponível";
    case "Sorry... Promise I won't disappoint next time...":
      return "  ·  Keeps the race series available";
    case "Foi mal... Prometo que não vou sumir na próxima...":
      return "  ·  Mantém a sequência de corridas disponível";
    case "Thanks for lettin me know. But I gotta ask… what's the word on helping my sitch? Can we meet?":
      return "  ·  Asks to meet about the offer";
    case "Valeu por me avisar. Mas, eu tenho que perguntar… como tá a ajuda da minha situação? Dá pra gente se encontrar?":
      return "  ·  Pede para conversar sobre a oferta";
    case "Actually yeah, I have. Got nothing to lose":
      return "  ·  Reopens the offer";
    case "Na verdade, reconsiderei. Não tenho nada a perder":
      return "  ·  Reabre a oferta";
    case "Can’t say no when it's you askin":
      return "  ·  Keeps the job moving";
    case "Não dá pra negar quando é você.":
      return "  ·  Mantém o serviço em andamento";
    case "Preem car, high-speed thrills... music to my ears. I’m in.":
      return "  ·  Keeps the job moving";
    case "Carro foda, adrenalina no talo... Tudo que pedi na vida. Bora.":
      return "  ·  Mantém o serviço em andamento";
    case "Ashlay… and you are... who, exactly?":
      return "  ·  Keeps the job moving";
    case "Ashlay… e você… é quem, afinal?":
      return "  ·  Mantém o serviço em andamento";
    case "So this is blackmail? An offer? A friendly heads up someone's gunnin for me?":
      return "  ·  Keeps the job moving";
    case "Isso é suborno? Oferta? Um aviso amigável de que tem alguém atrás de mim?":
      return "  ·  Mantém o serviço em andamento";
    case "All right, gimme the detes":
      return "  ·  Keeps the job moving";
    case "Beleza, me passa os detalhes":
      return "  ·  Mantém o serviço em andamento";
    case "Sure, be a gonk not to":
      return "  ·  Keeps the job moving";
    case "Beleza, até porque seria idiotice desperdiçar":
      return "  ·  Mantém o serviço em andamento";
    case "I'll be there":
      return "  ·  Accepts the invitation";
    case "Estarei lá":
      return "  ·  Aceita o convite";
    case "Hands, sending the coords as promised. Road by the abandoned hotel on Pacifica Blvd. Good luck.":
      return "  ·  Send before the ambush for the extra reward";
    case "Hands, tô mandando a localização como prometido. Fica na rua perto do hotel abandonado na avenida Pacifica. Boa sorte.":
      return "  ·  Envie antes da emboscada para receber a recompensa extra";
    case "[Pay €$20,000] Want my gear back.":
      return "  ·  Recovers the gear you left behind";
    case "[Pagar €$20.000.] Quero meu equipamento de volta.":
      return "  ·  Recupera o equipamento deixado para trás";
    case "[Pay €$10,000] Right… Scratch and data comin your way":
    case "[Pay €$10,000] So, that’s that's where we're at, huh? Eds and data inbound":
      return "  ·  Continues the upgrade quest";
    case "[Pagar €$ 10.000] OK… Enviando pagamento e dados":
    case "[Pagar €$10.000] Então chegamos a esse ponto, né? Beleza. Vou mandar a grana e os dados":
      return "  ·  Continua a missão de personalização";
    case "[SEND PICTURE]":
      return "  ·  Recommended: Wear the full outfit";
    case "[ENVIAR FOTO]":
      return "  ·  Recomendado: Vista o conjunto completo";
    case "You can count on me, Cap":
      return "  ·  Recommended";
    case "Conta comigo, capitão":
      return "  ·  Recomendado";
    case "Sure, be happy to join.":
      return "  ·  Recommended";
    case "Claro, seria um prazer.":
      return "  ·  Recomendado";
    case "Sure. Wanna live.":
    case "Know what? Fuck it. Don't wanna die, deal stands.":
      return "  ·  Keeps this ending available";
    case "Pô, eu só quero viver.":
    case "Quer saber? Foda-se. Não quero morrer, o acordo tá de pé.":
      return "  ·  Mantém esta rota de final aberta";
    case "Adventure, you say...? I'm in!":
    case "Know what, fine. Deal me in":
      return "  ·  Recommended";
    case "Aventura, é…? Tô dentro!":
    case "Sabe do quê? Beleza. Tô no jogo!":
      return "  ·  Recomendado";
    case "Hell yeah! Thx for the invite":
    case "A little drink won't hurt":
    case "Be there in a jiffy (or is it giffy...?)":
      return "  ·  Recommended";
    case "Aí falou bonito! Valeu por me convidar":
    case "Uma bebidinha não vai fazer mal":
    case "Chego aí em dois pulos…!":
      return "  ·  Recomendado";
    case "You had me at burnt rubber. I'll do it.":
      return "  ·  Recommended";
    case "“Borracha queimada” foi brabo. Ok, eu corro.":
      return "  ·  Recomendado";
    case "Don't worry about it. Just remember what you promised me.":
      return "  ·  Recommended";
    case "Não se preocupa. Só lembra do que você me prometeu.":
      return "  ·  Recomendado";
    // sms lizzy_wizzy/mq019_01_took_job/02_ch_no_trouble: opt 02v atinge a fase do clube (suspender retomar); opt0/opt1 so mandam a mensagem 03
    case "No promises.":
      return "  ·  Suspends the job (goes on later)";
    case "Não prometo nada.":
      return "  ·  Suspende o serviço (continua depois)";
  }
  return "";
}

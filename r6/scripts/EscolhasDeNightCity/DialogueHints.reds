module EscolhasDeNightCity

private func HasChoice(choices: array<String>, text: String) -> Bool {
  for choice in choices {
    if Equals(choice, text) {
      return true;
    }
  }
  return false;
}

private func DialogueRecommendation(choices: array<String>, text: String) -> String {
  switch text {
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

    case "I read your mail.":
      if HasChoice(choices, "I believe you.") {
        return "icon";
      }
      break;

    case "Eu li seus e-mails.":
      if HasChoice(choices, "Eu acredito em você.") {
        return "icon";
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
        return "icon";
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
      if HasChoice(choices, "Sorry, not for me. Gotta manage on your own.") {
        return "icon";
      }
      break;
    case "Pode contar comigo.":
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
      if HasChoice(choices, "Fuck you.") {
        return "icon";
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
    case "It doesn't matter.":
      if HasChoice(choices, "Your buddies at the NCPD.") {
        return "icon";
      }
      break;
    case "Não importa.":
      if HasChoice(choices, "Seus camaradas da polícia.") {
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

private func EDNC_StoryDecision(choices: array<String>, text: String) -> String {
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
        return "  ·  Story choice";
      }
      break;
    case "Fechou.":
    case "Tá bom. Dá pra viver com isso.":
      if HasChoice(choices, "Você não vai a lugar nenhum.") {
        return "  ·  Escolha de história";
      }
      break;
    case "You're not going anywhere.":
      if HasChoice(choices, "Fine.") || HasChoice(choices, "Fine. I can live with that.") {
        return "  ·  Story choice";
      }
      break;
    case "Você não vai a lugar nenhum.":
      if HasChoice(choices, "Fechou.") || HasChoice(choices, "Tá bom. Dá pra viver com isso.") {
        return "  ·  Escolha de história";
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

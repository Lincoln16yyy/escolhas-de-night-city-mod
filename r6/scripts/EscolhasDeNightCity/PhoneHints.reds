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
  }
  return "";
}

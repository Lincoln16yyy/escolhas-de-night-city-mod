module EscolhasDeNightCity

// Match both choices together. The DLC ships two variants of this exchange.
func FirestarterRoute(text: String) -> Int32 {
  switch text {
    case "[TRAIR O REED.] Estou do teu lado.":
    case "[TRAIR O REED.] Tô contigo.":
      return 1;
    case "[TRAIR A SONGBIRD.] Só mais um minuto.":
    case "[TRAIR A SONGBIRD.] Espera um pouco.":
      return 2;
    case "[BETRAY REED] I'm with you.":
      return 3;
    case "[BETRAY SONGBIRD] One more second.":
    case "[BETRAY SONGBIRD] One more second...":
      return 4;
  }
  return 0;
}

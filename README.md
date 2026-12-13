# Escolhas de Night City

**Mod para Cyberpunk 2077 no PC.** Ele mostra, na tela de escolha, ícones e dicas curtas nas respostas que têm consequência real no jogo: item único, rota de final, vida de NPC, bônus de gig, segredo, ou pulo de jogabilidade manual (luta, perseguição, escolta, trabalho no local, teleporte).

Interface em **português brasileiro e inglês**. Cobre o jogo base e *Phantom Liberty*, em diálogos presenciais e no celular (SMS).

**[⬇ Baixar a versão atual no GitHub](https://github.com/Lincoln16yyy/escolhas-de-night-city-mod/releases/latest)** · [English](#english-quick-start) · [Suporte e bugs](https://github.com/Lincoln16yyy/escolhas-de-night-city-mod/issues)

## O que é

Muitas escolhas em Night City parecem iguais, mas uma pode fechar um final, perder uma arma icônica ou matar um personagem com missão pendente. Este mod marca só essas escolhas — com um ícone e/ou uma dica curta do que está em jogo. Você continua escolhendo cada resposta; o mod só acrescenta indicações à interface.

## O que aparece no jogo

- **Ícone** na resposta recomendada quando há um benefício claro.
- **Dica curta** (ex.: `· Mantém o item único`, `· Keeps this ending available`) quando vale saber o que a escolha preserva.
- **Escolha de história** marcada nas bifurcações mapeadas.
- **Lembretes no rastreador** para objetivos opcionais, prazos e coletas; algumas decisões relevantes também recebem destaque no celular.

## Sem marcação = sem consequência útil

Escolha sem ícone e sem dica não muda nada importante: só o tom da conversa, um presente, um status de romance ou outro detalhe cosmético/stated. O mod **não opina sobre roleplay** — se as duas respostas rendem a mesma coisa, ele fica em silêncio.

Fila de revisão fechada: **0 pendentes**. Ver números e auditoria em [RELATORIO.md](RELATORIO.md) e [CRITERIO.md](CRITERIO.md).

## Requisitos

- Cyberpunk 2077 no PC (jogo base; *Phantom Liberty* recomendado para cobertura completa)
- [redscript](https://github.com/jac3km4/redscript/releases/latest)
- [RED4ext](https://github.com/WopsS/RED4ext/releases/latest)
- [TweakXL](https://github.com/psiberx/cp2077-tweak-xl/releases/latest)

Versões compatíveis com a sua versão do jogo.

## Instalação

1. Instale as dependências acima.
2. Feche o jogo e baixe **Escolhas-de-Night-City-v1.2.0.zip** em [Releases](https://github.com/Lincoln16yyy/escolhas-de-night-city-mod/releases/latest). Use o ZIP com o nome do mod — o GitHub também oferece código-fonte, que **não** é o pacote instalado.
3. Extraia o conteúdo para a **pasta principal do Cyberpunk 2077**, onde ficam as pastas `bin` e `r6`. Estrutura final:

   ```
   Cyberpunk 2077/
     bin/
     r6/
       scripts/EscolhasDeNightCity/   (4 arquivos .reds)
       tweaks/EscolhasDeNightCity/    (free_gain.yaml)
   ```
4. Abra o jogo normalmente.

**Atualizar:** feche o jogo, extraia a nova versão na mesma pasta e substitua os arquivos do mod.

**Desinstalar:** com o jogo fechado, apague `r6/scripts/EscolhasDeNightCity/` e `r6/tweaks/EscolhasDeNightCity/`.

## Xbox / console

Não há versão para console. REDscript é exclusivo do PC.

## Cobertura e suporte

<!-- pendencia:inicio -->Sem marcação = sem consequência confirmada; 0 grupos têm diferenças técnicas não avaliadas (pendentes.csv).<!-- pendencia:fim -->

- [Relatório de cobertura](RELATORIO.md) — números, critério e auditoria
- [Mapa de cobertura](COBERTURA.md) — **contém spoilers**: registra o escopo auditado
- [Critério das dicas](CRITERIO.md) — o que merece marcação e o que não merece
- [Roteiro de teste em jogo](TESTES-EM-JOGO.md) · [Changelog](CHANGELOG.md)

**Problema?** Confira se o ZIP foi extraído na pasta certa e se as dependências correspondem à versão do jogo. Para [relatar um bug](https://github.com/Lincoln16yyy/escolhas-de-night-city-mod/issues/new), inclua a missão, o ponto da conversa, o idioma, a versão do jogo, os mods relacionados e, se houver erro de compilação, o trecho de `r6/logs/redscript_rCURRENT.log`.

### Mods complementares

O projeto foi desenvolvido para complementar os destaques de [romance](https://www.nexusmods.com/cyberpunk2077/mods/36711) e [final secreto](https://www.nexusmods.com/cyberpunk2077/mods/37417) de Xairron. São opcionais e têm cobertura própria nessas rotas.

## Créditos e licença

Feito por **Lincoln16yyy**. Código-fonte em [github.com/Lincoln16yyy/escolhas-de-night-city-mod](https://github.com/Lincoln16yyy/escolhas-de-night-city-mod/blob/main/LICENSE).

Mods de terceiros citados como dependência (REDscript, RED4ext, TweakXL) têm licença própria. Este mod não inclui arquivos do jogo base.

## English quick start

**Escolhas de Night City** (Night City Choices) is a PC mod for Cyberpunk 2077 and *Phantom Liberty* that marks dialogue and phone choices with a real, provable consequence — a unique item, an ending route, an NPC's life, a gig bonus, a secret, or a skip of manual gameplay (combat, chase, escort, on-site work, fast travel). Short hints and icons in **Brazilian Portuguese and English**. No marker means no useful consequence was proven: tone, gifts, romance status or cosmetics only.

Review queue closed (0 pending). Requirements: redscript, RED4ext, TweakXL.

1. Install [redscript](https://github.com/jac3km4/redscript/releases/latest), [RED4ext](https://github.com/WopsS/RED4ext/releases/latest), and [TweakXL](https://github.com/psiberx/cp2077-tweak-xl/releases/latest).
2. Close the game. Download **Escolhas-de-Night-City-v1.2.0.zip** from [Releases](https://github.com/Lincoln16yyy/escolhas-de-night-city-mod/releases/latest) and extract it into the game folder containing `bin` and `r6`.
3. To uninstall, remove `r6/scripts/EscolhasDeNightCity/` and `r6/tweaks/EscolhasDeNightCity/`.

The release was compiled and audited against extracted game data (919 hints, 0 leaks). In-game display has not been tested across all supported scenes and mod setups. [Report an issue](https://github.com/Lincoln16yyy/escolhas-de-night-city-mod/issues/new). PC only — no console version.

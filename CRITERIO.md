# Critério das dicas

O mod não opina sobre roleplay. Uma opção só recebe dica quando a escolha muda
algo tangível depois da conversa: missão futura, item, veículo, loja, dinheiro
ou a vida de um NPC que ainda tem conteúdo pela frente.

## Escopo

Todas as missões: principais, side jobs, gigs de fixer e Phantom Liberty. A
ordem de trabalho é a da história (para o save novo do Corpo poder ser jogado
do início ao fim), mas a meta é o jogo inteiro.

## Peso das consequências

1. **Conteúdo e finais** — abre missão futura, destrava o final secreto
   (*Don't Fear the Reaper*) ou evita que um NPC com quests pendentes morra.
2. **Item único e perdível** — arma icônica, ciberware exclusivo, veículo
   gratuito que some se outra fala for escolhida.
3. **Bônus de fixer** — nos gigs, a rota que cumpre o objetivo opcional
   (furtividade, alvo vivo, sem baixas) e paga a recompensa extra; quando o
   jogo permite dobrar o pagamento sem perder o bônus, essa é a escolha.
4. **Loja ou vendedor** — poupar quem depois vende com desconto ou estoque
   exclusivo vence matar por loot comum.

## Desempate

Se duas opções dão o mesmo item, o mesmo valor ou só mudam o tom da conversa,
**nenhuma recebe dica**. O critério de fechamento é
**sem marcação = nenhuma consequência identificada** pela análise ou
regra aplicável ao menu. Uma escolha sem marcação pode estar na fila
de revisão.

A geração automática exige evidência de uma consequência dos níveis
1 ou 2 e uma correspondência segura entre a escolha e o menu. Casos
sem evidência suficiente ficam em `pendentes.csv`. As regras já
existentes continuam sujeitas aos critérios originais.

Quando os dois lados rendem coisas diferentes (ex.: Ghost Town, caçar Nash ou
não), a dica vai na opção de maior retorno total, e a perda do outro lado fica
registrada aqui e em `COBERTURA.md`.

## De onde vem a consequência

- `quest-audit/chapters/*.html` (231 capítulos locais) — consequências por nó,
  com as fontes citadas (wiki, IGN, game8, PowerPyx) e onde elas divergem.
- `cyberpunk_choice_groups.json` — confirma quais falas dividem a mesma tela,
  para ancorar a dica com `HasChoice` e não vazar para outra cena.
- Dump de legendas — confirma o texto exato em PT e EN. Nunca inventar string.

Se as fontes divergem e não há como decidir pelo peso acima, a opção fica sem
dica e o caso é anotado. Não vale inventar consenso.

## Verificação

```
python3 tools/audit_hints.py --index ../cyberpunk_choice_groups.json
```

O relatório mostra, para cada fala ambígua, quantas cenas ainda passam pela
guarda depois de avaliar os `HasChoice` (com `||` e `&&` como no redscript):

- `VAZA` — a dica pode aparecer fora da cena pretendida: adicionar âncora.
- `MORTA` — a guarda nunca é satisfeita no índice: a dica não aparece em jogo.
- `ok` — uma única cena, ou nenhuma concorrente real.

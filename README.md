# Kit da Central

O visual compartilhado dos apps que abrem em janela própria (Grimório, Ponte, Miragem, Âmbar, Estalo, Oficina, Segredo,
Correio, Afazeres e Bancada): um lugar só para mudar e todos os apps receberem igual.

A ideia é a mesma da Central: um lago à noite, com uma lanterna de papel para cada app. A água é o fundo, o papel é o
texto e **uma cor só**, a da lanterna, marca o que importa em cada app.

| Arquivo | O que é |
|---|---|
| `arasaka_kit/kit.py` | Cores, fontes, estilo Qt e as peças de tela (botões, cartões, títulos, avisos). `LANTERNS` diz o nome e a cor de cada app |
| `arasaka_kit/fx.py` | Movimento: a abertura com a lanterna acendendo, o balanço, a água do rodapé e o botão **Movimento** |
| `arasaka_kit/assets/` | Setas, a lanterna da Central e as fontes Alegreya e Alegreya Sans |

Cada app leva a **própria cópia** desses arquivos, para continuar instalando sem depender deste repositório. Os nomes de
pasta (`arasaka_kit`, `arasaka_daemon`...) e as variáveis `ARASAKA_*` continuam os mesmos, para não quebrar o que já está
instalado.

## Mudar o visual

1. Edite os arquivos em `arasaka_kit/` e faça o commit aqui.
2. Rode `./sync.sh` para copiar para todos os apps em `~/piphin` (ou `./sync.sh <pasta do pacote>` para um só). Apps sem
   lanterna em `LANTERNS` ficam como estão.
3. Em cada app, rode os testes e faça o commit.

O workflow **Testes** de cada app compara a cópia dele com a deste repositório e avisa quando estiver diferente.

A lanterna de cada app (`assets/arasaka-<app>.svg`) sai da Central: `npm run module-icons`.

## Licença das fontes

Alegreya e Alegreya Sans, de Juan Pablo del Peral (Huerta Tipográfica), licença SIL OFL 1.1 (`assets/fonts/OFL.txt`).

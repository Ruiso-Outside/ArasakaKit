# Kit da Central

O visual compartilhado dos apps que abrem em janela própria (Código, Apps do Windows, Máquinas virtuais, Backup, Lançador, Manutenção, Senhas,
Transferência, Tarefas e Montagem de PC): um lugar só para mudar e todos os apps receberem igual.

A ideia é a mesma da Central: quase preto azulado, linhas finas, **um azul só** para o que importa e hierarquia feita pela
tipografia. Sem gradientes, brilhos nem cor própria por app.

| Arquivo | O que é |
|---|---|
| `arasaka_kit/kit.py` | Cores, fontes, estilo Qt e as peças de tela (botões, cartões, títulos, avisos). `NAMES` diz o nome de cada app |
| `arasaka_kit/fx.py` | Movimento: a abertura rápida, o relevo de pontos, o rodapé e o botão **Movimento** |
| `arasaka_kit/assets/` | Setas, o ícone da Central e as fontes Mona Sans e Oswald |

Cada app leva a **própria cópia** desses arquivos, para continuar instalando sem depender deste repositório. Os nomes de
pasta (`arasaka_kit`, `arasaka_daemon`...) e as variáveis `ARASAKA_*` continuam os mesmos, para não quebrar o que já está
instalado.

## Mudar o visual

1. Edite os arquivos em `arasaka_kit/` e faça o commit aqui.
2. Rode `./sync.sh` para copiar para todos os apps em `~/piphin` (ou `./sync.sh <pasta do pacote>` para um só). Apps fora
   de `NAMES` (o Construct, por exemplo) ficam como estão.
3. Em cada app, rode os testes e faça o commit.

O workflow **Testes** de cada app compara a cópia dele com a deste repositório e avisa quando estiver diferente.

O ícone de cada app (`assets/arasaka-<app>.svg`) sai da Central: `npm run module-icons`.

## Licença das fontes

Mona Sans (GitHub) e Oswald (Vernon Adams e colaboradores), licença SIL OFL 1.1 (`assets/fonts/OFL-*.txt`). As cópias aqui são
recortes com o alfabeto latino, em pesos fixos, porque o Qt lê melhor assim.

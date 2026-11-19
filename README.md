# ARASAKA KIT

O visual compartilhado dos apps Arasaka (Daemon, Holo, Bridge, Blackwall e os próximos): um lugar só para
mudar e todos os apps receberem igual.

| Arquivo | O que é |
|---|---|
| `arasaka_kit/fx.py` | Efeitos Cyberpunk: tela de inicialização, CRT, glitch e barra de status |
| `arasaka_kit/kit.py` | Estilo Qt (cores, fontes) e widgets HUD (botões, cartões, rótulos) |
| `arasaka_kit/assets/` | Logo `arasaka.svg` e a fonte `cedge1.ttf` |

Cada app leva a **própria cópia** desses arquivos, para continuar instalando sem depender deste repositório.

## Mudar o visual

1. Edite os arquivos em `arasaka_kit/` e faça o commit aqui.
2. Rode `./sync.sh` para copiar para todos os apps em `~/piphin` (ou `./sync.sh <pasta do pacote>` para um só).
3. Em cada app, rode os testes e faça o commit.

O workflow **Testes** de cada app compara a cópia dele com a deste repositório e avisa quando estiver diferente.

## Licença do visual

Arasaka é marca da CD PROJEKT RED (projeto de fã, sem fins comerciais). A fonte `cedge1` usa a licença
FontStruct Non-Commercial.

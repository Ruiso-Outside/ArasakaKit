#!/usr/bin/env bash
# Kit da Central: copia o visual compartilhado para os apps.
#   ./sync.sh                     atualiza todos os apps encontrados em ~/piphin e ~/ArasakaHolo
#   ./sync.sh <pasta do pacote>   atualiza só esse pacote (ex.: ~/piphin/ArasakaDaemon/arasaka_daemon)
# Copia fx.py, kit.py, as setas e as fontes. Só mexe nos apps que estão em kit.py (NAMES): os outros
# (o Construct, por exemplo) ainda usam o visual antigo e ficam como estão.
# Depois rode os testes do app e faça o commit nele.
set -euo pipefail
KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/arasaka_kit"
targets=("$@")
if [ ${#targets[@]} -eq 0 ]; then
  for d in "$HOME"/piphin/Arasaka*/arasaka_* "$HOME"/ArasakaHolo/arasaka_*; do
    [ -f "$d/fx.py" ] && [ "$d" != "$KIT" ] && targets+=("$d")
  done
fi
for t in "${targets[@]}"; do
  t="${t%/}"
  [ -f "$t/fx.py" ] || { echo "!! $t nao parece um pacote de app (sem fx.py)"; continue; }
  grep -q "\"$(basename "$t")\"" "$KIT/kit.py" || { echo ".. $(basename "$t") nao esta em kit.py (NAMES): ficou como estava"; continue; }
  cp "$KIT/fx.py" "$KIT/kit.py" "$t/"
  mkdir -p "$t/assets/fonts"
  cp "$KIT"/assets/seta-*.svg "$KIT/assets/marca.svg" "$t/assets/"
  cp "$KIT"/assets/fonts/* "$t/assets/fonts/"
  rm -f "$t/assets/arasaka.svg" "$t/assets/cedge1.ttf" "$t"/assets/fonts/Alegreya*.ttf "$t/assets/fonts/OFL.txt"   # visual antigo
  echo "✓ $t"
done

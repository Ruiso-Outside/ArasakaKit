#!/usr/bin/env bash
# ARASAKA KIT // copia o visual compartilhado para os apps.
#   ./sync.sh                     atualiza todos os apps encontrados em ~/piphin e ~/ArasakaHolo
#   ./sync.sh <pasta do pacote>   atualiza só esse pacote (ex.: ~/piphin/ArasakaDaemon/arasaka_daemon)
# Copia fx.py sempre, kit.py só onde o app já usa o kit, e o logo e a fonte para assets/.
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
  [ -f "$t/fx.py" ] || { echo "!! $t nao parece um pacote de app Arasaka (sem fx.py)"; continue; }
  cp "$KIT/fx.py" "$t/fx.py"
  [ -f "$t/kit.py" ] && cp "$KIT/kit.py" "$t/kit.py"
  mkdir -p "$t/assets" && cp "$KIT/assets/arasaka.svg" "$KIT/assets/cedge1.ttf" "$t/assets/"
  echo "■ $t"
done

#!/usr/bin/env bash
# Yeni konu klasörü açar.
# Kullanım (depo kök klasöründeyken):
#   ./scripts/new-topic.sh 40-extra-topic "Konunun Türkçe başlığı"
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Kullanım: ./scripts/new-topic.sh <klasör-adı> [\"başlık\"]"
    exit 1
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIR="$ROOT/$1"
TITLE="${2:-$1}"

if [ -e "$DIR" ]; then
    echo "HATA: $1 zaten var."
    exit 1
fi

mkdir -p "$DIR"/{examples,exercises}
touch "$DIR/examples/.gitkeep" "$DIR/exercises/.gitkeep"
cp "$ROOT/templates/Makefile" "$DIR/Makefile"
sed -e "s|__TITLE__|$TITLE|" -e "s|__SECTION__|Ek konu|" \
    "$ROOT/templates/topic-README.md" > "$DIR/README.md"

echo "Oluşturuldu: $1"
echo "  cd $1 && code examples/ilk.c"

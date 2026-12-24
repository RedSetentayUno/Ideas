#!/bin/bash
# Copia el material del statement de Instagram a la carpeta de comercial.
# Uso: bash copiar-a-comercial.sh            (destino por defecto)
#      DEST=/otra/ruta bash copiar-a-comercial.sh
# Si un archivo ya existe y es distinto, guarda antes una copia .bak-AAAAMMDDhhmm. No borra nada.
set -e
DEST="${DEST:-/Users/juanma/WORKSPACE_CLAUDE/comercial}"
RAMA="claude/statement-manulafuentephoto"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git clone -q -b "$RAMA" https://github.com/RedSetentayUno/Ideas.git "$TMP/ideas"
ORIGEN="$TMP/ideas/COMERCIAL_RED71/instagram/statement"
DESTINO="$DEST/instagram/statement"
mkdir -p "$DESTINO"

for f in "$ORIGEN"/*; do
  b="$(basename "$f")"
  t="$DESTINO/$b"
  if [ -f "$t" ] && ! cmp -s "$f" "$t"; then
    cp "$t" "$t.bak-$(date +%Y%m%d%H%M)"
    echo "Copia de seguridad: $b.bak-..."
  fi
  cp "$f" "$t"
done

echo "Listo. Archivos en $DESTINO:"
ls -1 "$DESTINO"

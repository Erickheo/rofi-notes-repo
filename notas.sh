#!/usr/bin/env bash

NOTAS_FILE="$HOME/Notas.txt"

HORA=$(date +%R)

CONTENIDO=$(rofi -dmenu -p "Escribe tu nota uwu:")

if [ -z "$CONTENIDO" ]; then
    exit 1
fi

echo "[$HORA] - $CONTENIDO" >> "$NOTAS_FILE"

notify-send "Nota guardada :D" "$CONTENIDO"

#!/usr/bin/env bash

NOTAS_FILE="$HOME/Notas.txt"

if [ ! -f "$NOTAS_FILE" ]; then
    notify-send "Error" "Aun no hay notad :b"
    exit 1
fi


tac "$NOTAS_FILE" | rofi -dmenu -p "Tus notas:"

#!/usr/bin/env bash

NOTAS_FILE="$HOME/Notas.txt"


SELECCION=$(cat "$NOTAS_FILE" | rofi -dmenu -p "Eliminar:")

if [ -n "$SELECCION" ]; then
    
    grep -vF "$SELECCION" "$NOTAS_FILE" > "$NOTAS_FILE.tmp"
    
    mv "$NOTAS_FILE.tmp" "$NOTAS_FILE"
    
    notify-send "Eliminado" "La nota se elimino"
fi

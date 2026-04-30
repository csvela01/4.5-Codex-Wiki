#!/usr/bin/env bash
set -euo pipefail

echo "[INFO] Iniciando script de ejecución del prototipo..."

# Este script es una plantilla.
# El estudiante debe ajustarlo según el lenguaje elegido.

if [[ -f "src/main.py" ]]; then
  echo "[INFO] Se detectó src/main.py"
  echo "[INFO] Ejecutando ejemplo en Python..."
  python3 src/main.py
elif [[ -f "src/main.c" ]]; then
  echo "[INFO] Se detectó src/main.c"
  echo "[INFO] Compila manualmente con: gcc src/main.c -o bin/main && ./bin/main"
elif [[ -f "src/main.sh" ]]; then
  echo "[INFO] Se detectó src/main.sh"
  echo "[INFO] Ejecuta manualmente con: bash src/main.sh"
elif [[ -f "src/main.S" ]]; then
  echo "[INFO] Se detectó src/main.S (ARM64 Assembly)"
  echo "[INFO] Ensambla y enlaza con herramientas ARM64 de tu entorno"
else
  echo "[WARN] No se encontró archivo principal en src/."
  echo "[WARN] Crea uno de estos: main.py, main.c, main.sh o main.S"
fi

echo "[INFO] Script finalizado."

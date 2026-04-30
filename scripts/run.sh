#!/usr/bin/env bash
set -euo pipefail

# Script base para ejecución local.
# Adáptalo según tu lenguaje: Python, C, Bash o ARM64.

echo "[INFO] Iniciando verificación básica del proyecto..."

if [[ ! -d "src" ]]; then
  echo "[ERROR] No existe el directorio src/."
  exit 1
fi

if [[ -f "src/main.py" ]]; then
  echo "[INFO] Detectado src/main.py"
  echo "[INFO] Ejecutando ejemplo con Python..."
  python3 src/main.py
elif [[ -f "src/main.c" ]]; then
  echo "[INFO] Detectado src/main.c"
  echo "[INFO] Compila manualmente, por ejemplo: gcc src/main.c -o build/main"
elif [[ -f "src/main.sh" ]]; then
  echo "[INFO] Detectado src/main.sh"
  echo "[INFO] Ejecuta: bash src/main.sh"
elif [[ -f "src/main.s" || -f "src/main.S" ]]; then
  echo "[INFO] Detectado archivo Assembly en src/"
  echo "[INFO] Ensambla y ejecuta con herramientas locales según tu entorno ARM64"
else
  echo "[WARNING] No se encontró archivo principal en src/ (main.py, main.c, main.sh, main.s, main.S)"
fi

echo "[INFO] Proceso finalizado."

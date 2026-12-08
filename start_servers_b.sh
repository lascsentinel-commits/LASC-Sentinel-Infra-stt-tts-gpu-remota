#!/bin/bash
# LASC Sentinel - Iniciador para Laptop B (CPU only)
# Levanta los servidores Base y Tiny en puertos 8003 y 8004

DIR_BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

PYTHON_BIN="python3"
if [ -f "$HOME/whisper_env/bin/python3" ]; then
    PYTHON_BIN="$HOME/whisper_env/bin/python3"
    echo -e "\e[1;32m Usando venv: ~/whisper_env/\e[0m"
fi

echo -e "\e[1;35m========================================\e[0m"
echo -e "\e[1;35m  INICIANDO SERVIDORES LASC (LAPTOP B - CPU)  \e[0m"
echo -e "\e[1;35m========================================\e[0m"

echo -e "\e[1;33m[0/2] Liberando puertos 8003 y 8004...\e[0m"
fuser -k 8003/tcp 2>/dev/null
fuser -k 8004/tcp 2>/dev/null
sleep 1

echo -e "\e[1;36m[1/2] Iniciando Servidor Whisper Base CPU (Puerto 8003)...\e[0m"
$PYTHON_BIN "$DIR_BASE/Penultimate_OLD/Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_6-Local_Base_B/servidor_whisper_base_serv_B.py" &
PID_BASE=$!
sleep 2

echo -e "\e[1;36m[2/2] Iniciando Servidor Whisper Tiny CPU (Puerto 8004)...\e[0m"
$PYTHON_BIN "$DIR_BASE/Penultimate_OLD/Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_7-Local_Tiny_B/servidor_whisper_tiny_serv_B.py" &
PID_TINY=$!

echo -e "\e[1;32m========================================\e[0m"
echo -e "\e[1;32m  SERVIDORES LAPTOP B INICIADOS (CPU)\e[0m"
echo -e "\e[1;32m========================================\e[0m"

trap "echo -e '\e[1;31m\nDeteniendo servidores...\e[0m'; kill $PID_BASE $PID_TINY; exit" SIGINT SIGTERM
wait $PID_BASE $PID_TINY

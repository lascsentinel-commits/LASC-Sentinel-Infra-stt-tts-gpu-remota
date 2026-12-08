#!/bin/bash
DIR_BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "\e[1;35m========================================\e[0m"
echo -e "\e[1;35m  INICIANDO MODELOS ADICIONALES (LAPTOP A)  \e[0m"
echo -e "\e[1;35m========================================\e[0m"

echo -e "\e[1;33m[0/3] Liberando puertos 8002, 8003 y 8004...\e[0m"
fuser -k 8002/tcp 2>/dev/null
fuser -k 8003/tcp 2>/dev/null
fuser -k 8004/tcp 2>/dev/null
sleep 1

echo -e "\e[1;36m[1/3] Iniciando Servidor Whisper Small (Puerto 8002)...\e[0m"
python3 "$DIR_BASE/Penultimate_OLD/Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_2-Local_Small/servidor_whisper_small_serv_A.py" &
PID_SMALL=$!

echo -e "\e[1;36m[2/3] Iniciando Servidor Whisper Base (Puerto 8003)...\e[0m"
python3 "$DIR_BASE/Penultimate_OLD/Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_3-Local_Base/servidor_whisper_base_serv_A.py" &
PID_BASE=$!

echo -e "\e[1;36m[3/3] Iniciando Servidor Whisper Tiny (Puerto 8004)...\e[0m"
python3 "$DIR_BASE/Penultimate_OLD/Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_5-Local_Tiny/servidor_whisper_tiny_serv_A.py" &
PID_TINY=$!

echo -e "\e[1;32m========================================\e[0m"
echo -e "\e[1;32m✅ SERVIDORES EXTRA INICIADOS\e[0m"
echo -e "Presiona Ctrl+C para detener todo."
echo -e "\e[1;32m========================================\e[0m"

trap "echo -e '\e[1;31m\nDeteniendo servidores extra...\e[0m'; kill $PID_SMALL $PID_BASE $PID_TINY; exit" SIGINT SIGTERM
wait $PID_SMALL $PID_BASE $PID_TINY

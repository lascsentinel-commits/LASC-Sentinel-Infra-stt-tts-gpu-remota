#!/bin/bash
# LASC Sentinel - Iniciador Maestro de Servidores (Laptop A)
# Levanta los servidores de voz (TTS y STT) en puertos separados

DIR_BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Dynamically locate cuBLAS and cuDNN libraries from pip packages for faster-whisper
export LD_LIBRARY_PATH=$(python3 -c '
import os
try:
    import nvidia.cublas.lib as cublas
    import nvidia.cudnn.lib as cudnn
    print(os.path.dirname(cublas.__file__) + ":" + os.path.dirname(cudnn.__file__))
except ImportError:
    pass
' 2>/dev/null):$LD_LIBRARY_PATH


echo -e "\e[1;35m========================================\e[0m"
echo -e "\e[1;35m  INICIANDO SERVIDORES LASC (LAPTOP A)  \e[0m"
echo -e "\e[1;35m========================================\e[0m"

echo -e "\e[1;33m[0/3] Liberando puertos 8001, 8005 y 8006...\e[0m"
fuser -k 8001/tcp 2>/dev/null
fuser -k 8005/tcp 2>/dev/null
fuser -k 8006/tcp 2>/dev/null
sleep 1

echo -e "\e[1;36m[1/3] Iniciando Servidor TTS Multi-Motor (Puerto 8006)...\e[0m"
python3 "$DIR_BASE/Penultimate_OLD/TTS_Edge_ElevenLabs_Texto-a-Voz/servidor_tts_api_serv_A.py" &
PID_TTS=$!
sleep 2

echo -e "\e[1;36m[2/3] Iniciando Servidor Whisper Groq API (Puerto 8005)...\e[0m"
python3 "$DIR_BASE/Penultimate_OLD/Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_1-API-API-REST/servidor_whisper_groq_serv_A.py" &
PID_GROQ=$!
sleep 2

echo -e "\e[1;36m[3/3] Iniciando Servidor Whisper Turbo Local GPU (Puerto 8001)...\e[0m"
python3 "$DIR_BASE/Penultimate_OLD/Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_4-Local_API-REST/servidor_whisper_turbo_serv_A.py" &
PID_TURBO=$!

echo -e "\e[1;32m========================================\e[0m"
echo -e "\e[1;32m✅ TODOS LOS SERVIDORES INICIADOS\e[0m"
echo -e "Presiona Ctrl+C para detener todo."
echo -e "\e[1;32m========================================\e[0m"

# Capturar Ctrl+C para matar los procesos hijos
trap "echo -e '\e[1;31m\nDeteniendo servidores...\e[0m'; kill $PID_TTS $PID_GROQ $PID_TURBO; exit" SIGINT SIGTERM

# Esperar a que terminen los procesos (o al Ctrl+C)
wait $PID_TTS $PID_GROQ $PID_TURBO

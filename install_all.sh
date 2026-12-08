#!/bin/bash
# LASC Sentinel - Instalador de Dependencias (Laptop A y B)

echo -e "\e[1;36m========================================\e[0m"
echo -e "\e[1;36m  INSTALADOR LASC WHISPER & TTS  \e[0m"
echo -e "\e[1;36m========================================\e[0m"

echo -e "\e[1;33m[1/3] Actualizando repositorios e instalando dependencias del sistema...\e[0m"
sudo apt-update 2>/dev/null
sudo apt install -y portaudio19-dev python3-pyaudio ffmpeg curl

echo -e "\e[1;33m[2/3] Instalando dependencias de Python para Servidor y Cliente...\e[0m"
# Usamos pip3 explícitamente y con --break-system-packages para Kali
# Primero instalamos PyTorch con soporte para CUDA 12.4
pip3 install torch --index-url https://download.pytorch.org/whl/cu124 --break-system-packages
# Luego instalamos el resto de dependencias incluyendo bibliotecas de CUDA
pip3 install fastapi uvicorn requests pyaudio pyperclip faster-whisper edge-tts python-multipart nvidia-cublas-cu12 nvidia-cudnn-cu12 --break-system-packages


echo -e "\e[1;33m[3/3] Instalando Coqui TTS (opcional, pesado)...\e[0m"
# Coqui TTS a veces da conflictos con librerías, lo instalamos pero omitiendo errores si falla
pip3 install TTS --break-system-packages || echo -e "\e[1;31mNota: Coqui TTS no pudo instalarse (suele requerir versiones específicas de torch). Edge TTS funcionará sin problemas.\e[0m"

echo -e "\e[1;32m========================================\e[0m"
echo -e "\e[1;32m✅ ¡Instalación Completada!\e[0m"
echo -e "En la Laptop A (Servidor GPU), ejecuta: ./start_servers.sh"
echo -e "En la Laptop B (Cliente CPU), ejecuta las GUIs de Python."
echo -e "\e[1;32m========================================\e[0m"

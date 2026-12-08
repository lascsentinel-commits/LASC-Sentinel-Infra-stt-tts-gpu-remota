# LASC SENTINEL - SISTEMA DE VOZ DISTRIBUIDO (STT & TTS)

Esta arquitectura te permite liberar a la **Laptop B (CPU)** del pesado trabajo de inteligencia artificial pasándole todo el cálculo a la **Laptop A (GPU / Servidor)** a través de tu red local (o Tailscale).

## 🚀 PASO 1: Instalación (En AMBAS Laptops)
Abre una terminal en la carpeta `/home/dhamit/Documentos/MYCreIAtedAPPs/` y ejecuta:
```bash
chmod +x install_all.sh
./install_all.sh
```
Esto instalará `faster-whisper`, `fastapi`, `pyaudio`, `edge-tts` y las librerías necesarias.

---

## 💻 PASO 2: Encender el Servidor (Solo en Laptop A)
Abre una terminal en la Laptop A (la que tiene GPU), ve a la carpeta `MYCreIAtedAPPs/` y ejecuta:
```bash
chmod +x start_servers.sh
./start_servers.sh
```
Verás que levanta 3 servicios:
1. **Puerto 8006:** TTS (Texto a voz, Edge-TTS/Coqui).
2. **Puerto 8005:** Whisper API de Groq (Súper rápido).
3. **Puerto 8001:** Whisper Local Turbo (El mejor modelo local, optimizado en `float16` para tus 4GB de VRAM).

> *Nota:* Dejé los de Tiny, Base y Small apagados por defecto en el script para no comerte la memoria. Si alguna vez notas falta de RAM, puedes cambiar el `start_servers.sh` para que corra el archivo `servidor_whisper_small_serv_A.py` en vez del turbo.

---

## 📱 PASO 3: Usar el Cliente (En Laptop B o A)
Con el servidor encendido, ahora puedes ir a tu otra laptop (o abrir otra terminal en la misma).
Ve a las carpetas respectivas y ejecuta:

**Para pasar voz a texto (Transcribir):**
```bash
python3 Transcribe_Whisper_Voz-a-Texto/Transcrib_Whisper_4-Local_API-REST/cliente_whisper_gui_serv_A_B.py
```
*   Verás una GUI negra. 
*   **Importante:** En la casilla de IP, pon la IP local de tu Laptop A (la de Tailscale o la de tu WiFi, ej. `192.168.1.100` o `100.x.x.x`).

**Para pasar texto a voz (TTS):**
```bash
python3 TTS_Edge_ElevenLabs_Texto-a-Voz/cliente_tts_gui_serv_A_B.py
```
*   Pon la misma IP en el servidor.
*   Escribe el texto y elige el motor (Te recomiendo Edge-TTS, ¡es gratis e ilimitado!).

---

## 🧩 Notas sobre Chatterbox y Coqui TTS
*   **Chatterbox (Resemble AI):** Si vas a usarlo, dejé un warning en la interfaz gráfica avisando que tiene 30 minutos de límite al mes. Al ser de pago, necesitas configurarlo tú mismo más adelante modificando `servidor_tts_api_serv_A.py`.
*   **Coqui TTS:** Es muy pesado. Si lo corres a la par con Whisper Turbo, los 4GB de VRAM explotarán. Por eso recomiendo usar **Edge-TTS** que no toca tu GPU y suena excelente (usa la voz neural de Álvaro).

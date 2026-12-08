# 🚀 LASC-Sentinel-Infra-stt-tts-gpu-remota

> **Arquitectura distribuida de Voz (STT Whisper + TTS) y LLMs sobre GPU remota (4 GB VRAM).** *(La investigación de sistemas operativos de ciberseguridad se separó en el repositorio [`OS-SEG`](https://github.com/lascsentinel-commits/OS-SEG)).*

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

---

## 🛡️ Capa de Seguridad y Mantenimiento Automatizado

Este repositorio cuenta con auditoría continua en GitHub Actions (`.github/workflows/security-scan.yml`) usando **únicamente herramientas 100% gratuitas / open-source**:

- **Detección de secretos:** `gitleaks` CLI `v8.30.1` (licencia MIT, sin cuotas ni llaves comerciales).
- **Auditoría de dependencias (CVE):** `google/osv-scanner-action` `v2.7.1` (Apache-2.0) contra la base pública OSV.
- **Análisis estático:** `Bandit`, `Ruff` (reglas de seguridad) y `ShellCheck`, además de `.github/dependabot.yml`.

> **📌 Regla obligatoria de mantenimiento:** Cada vez que se agregue una funcionalidad, módulo o mejora de seguridad, se **debe actualizar también este `README.md`** en el mismo cambio o Pull Request.


---

## 🤝 Cómo Contribuir (Humanos e IA)

¡Las mejoras de la comunidad y las propuestas asistidas por **IA** (Claude, Antigravity, Cursor, Copilot, ChatGPT) son bienvenidas mediante **Fork + Pull Request**!

- Lee la guía paso a paso en [`CONTRIBUTING.md`](./CONTRIBUTING.md).
- Nadie modifica la rama principal directamente: envía tu PR desde un Fork y el Owner lo revisará tras pasar los escáneres gratuitos de seguridad.


---

## 📜 Términos de Uso
El uso de este repositorio está sujeto a [`TERMS_OF_USE.md`](./TERMS_OF_USE.md).

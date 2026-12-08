# GIPSIK 3 - Comandos de referencia rápida

## Modelos LLM locales (Ollama en Serv A <IP_SERVIDOR_GPU>)

| Flag | Modelo | Parámetros | VRAM | Tok/s | Uso |
|---|---|---|---|---|---|
| `--llm=phi3` | phi3:3.8b Q4_0 | **3.8B** | ~2.2GB | 36 | Más rápido, respuestas simples |
| `--llm=ollama` | llama3.2:3b Q4_K_M | **3.2B** | ~2GB | 16 | Default - balance |
| `--llm=q3` | qwen2.5:7b Q3_K_M | **7.6B** | ~3.2GB | 8.3 | Calidad buena |
| `--llm=q4` | qwen2.5:7b Q4_K_S | **7.6B** | ~3.8GB | 7.5 | Máxima calidad |

## GIPSIK 3 - Agente Unificado

```bash
# Modo terminal (por defecto):
cd ~/Documentos/MYCreIAtedAPPs/GipSik-Unifier
python3 cli.py --llm=phi3 "dime la hora"                # 3.8B params (~2s)
python3 cli.py --llm=ollama "analiza este código"       # 3.2B params (~6s)
python3 cli.py --llm=q3 "planifica esta tarea"          # 7.6B params (~12s)
python3 cli.py --llm=q4 "revisa este script"            # 7.6B params (~14s)

# Modo GUI:
python3 cli.py --gui

# Modo API server:
python3 cli.py --api         # http://localhost:8765
```

## Bot WhatsApp

```bash
cd ~/Documentos/MYCreIAtedAPPs/Penultimate_OLD/BOT_WSP_Business

# Con Ollama (recomendado para chat rápido):
node TEST_BOT_MIX_IA_v156.js --llm=phi3          # 3.8B, ~2s respuesta
node TEST_BOT_MIX_IA_v156.js --llm=ollama        # 3.2B, ~6s respuesta
node TEST_BOT_MIX_IA_v156.js                     # Auto (Gemini→Groq→Ollama)
```

## STT + TTS (Servidores en Serv A)

```bash
# Serv A - servidores principales:
cd ~/Documentos/MYCreIAtedAPPs
./start_servers.sh      # TTS (8006) + Groq API (8005) + Whisper Turbo (8001)

# Serv A - modelos adicionales:
./start_extra_models.sh # Whisper Small (8002) + Base (8003) + Tiny (8004)

# Laptop B - servidores CPU:
./start_servers_b.sh    # Whisper Base (8003) + Tiny (8004) en CPU

# Detener todos:
./stop_servers.sh
```

## Open Design Skills (155 skills de diseño)
```bash
cd ~/Documentos/MYCreIAtedAPPs/open-design/apps/daemon
node dist/cli.js --no-open &   # Iniciar daemon (puerto 7456)

cd ~/Documentos/MYCreIAtedAPPs/GipSik-Unifier
python3 api/skills/od_skill.py start    # o usa el wrapper
python3 api/skills/od_skill.py list     # listar skills disponibles
python3 api/skills/od_skill.py list 3d  # filtrar por tema
```

## Sync entre laptops

```bash
# Manual (Laptop B → Serv A):
cd ~/Documentos/MYCreIAtedAPPs
./transfer_parallel.sh

# Automático continuo (instalar inotify-tools primero):
sudo apt install inotify-tools
./auto_sync.sh
```

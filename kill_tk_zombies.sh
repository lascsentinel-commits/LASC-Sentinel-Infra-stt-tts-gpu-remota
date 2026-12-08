#!/bin/bash
# Mata procesos Tkinter zombie (ventanas congeladas, incluso suspendidos con Ctrl+Z)
# Estado "T" = stopped/suspended, necesita kill -9 directo

echo "🔍 Buscando ventanas Tkinter zombie..."

ps aux | grep -i "python.*tk\|python.*voz\|python.*gui\|python.*ventana\|python.*mp3_converter\|python.*cliente_\|python.*app_unificada" | grep -v grep | grep -v kill_tk

if [ "$1" = "-k" ]; then
    echo ""
    echo "🛑 Matando TODO proceso Tkinter zombie (incluso detenidos)..."
    
    PIDS=$(ps aux | grep -i "python.*mp3_converter\|python.*voz\|python.*ventana\|python.*tts_gui\|python.*whisper_gui\|python.*app_unificada\|python.*cliente_tts\|python.*cliente_whisper" | grep -v grep | awk '{print $2}')
    
    if [ -z "$PIDS" ]; then
        echo "   Nada que matar."
    else
        for pid in $PIDS; do
            echo "   kill -9 $pid"
            kill -9 $pid 2>/dev/null
        done
        echo "✅ Procesos eliminados."
    fi
fi

echo ""
echo "Si quedan ventanas, usa:"
echo "  kill -9 PID     (reemplaza PID con el numero del proceso)"

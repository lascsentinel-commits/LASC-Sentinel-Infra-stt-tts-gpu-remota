#!/bin/bash
# Auto-sync: detecta cambios en MYCreIAtedAPPs y los sube a GitHub + Serv A
# Requiere: inotify-tools (sudo apt install inotify-tools)
# Modo uso: ./auto_sync.sh          # sync continuo
#           ./auto_sync.sh --once   # sync único y sale

WATCH_DIR="/home/dhamit/Documentos/MYCreIAtedAPPs"
SYNC_INTERVAL=30
ONCE=false

[ "$1" = "--once" ] && ONCE=true

echo "👁️  Vigilando: $WATCH_DIR"
echo "⏱️  Intervalo: ${SYNC_INTERVAL}s"
echo "📤 Destinos: GitHub + Serv A (${GPU_USER:-usuario}@${GPU_HOST:-192.168.1.100})"

do_sync() {
    echo "── $(date '+%H:%M:%S') ──"

    # 1. Git commit + push
    cd "$WATCH_DIR"
    if git status --porcelain 2>/dev/null | grep -q .; then
        git add -A 2>/dev/null
        git commit -m "auto-sync $(date '+%Y-%m-%d %H:%M')" 2>/dev/null
        git push origin main 2>/dev/null && echo "   ✅ GitHub" || echo "   ⚠️  GitHub falló (sin internet?)"
    fi

    # 2. Rsync a Serv A (solo .py .js .json .sh .md)
    rsync -rlptD --compress --delete \
        --include='*/' --include='*.py' --include='*.js' --include='*.json' --include='*.sh' --include='*.md' \
        --exclude='node_modules' --exclude='__pycache__' --exclude='.git' --exclude='.wwebjs_auth' --exclude='env_*' --exclude='Penultimate_OLD' \
        "$WATCH_DIR/" "${GPU_USER:-usuario}@${GPU_HOST:-192.168.1.100}:~/Documentos/MYCreIAtedAPPs/" 2>&1 | grep -v "speedup is" | grep -v "sending incremental"
    echo "   ✅ Serv A"
}

# Primer sync inmediato
do_sync
$ONCE && exit 0

# Bucle con inotifywait (si está instalado)
if command -v inotifywait &>/dev/null; then
    echo "👁️  inotifywait detectado - modo vigilancia continua"
    while true; do
        inotifywait -q -r -e modify,create,delete,move "$WATCH_DIR" \
            --exclude '(__pycache__|node_modules|\.git|\.wwebjs_auth|env_)' \
            --timeout $((SYNC_INTERVAL * 1000)) >/dev/null 2>&1
        do_sync
    done
else
    echo "⏱️  inotifywait no instalado - modo polling cada ${SYNC_INTERVAL}s"
    echo "   Instalar: sudo apt install inotify-tools"
    while true; do
        sleep "$SYNC_INTERVAL"
        do_sync
    done
fi

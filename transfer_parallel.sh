#!/bin/bash
# Transfiere SOLO los archivos modificados a Laptop A (Servidor)
# Usa rsync incremental - solo copia lo que cambió
# Ejecutar desde Laptop B. No requiere sudo.

DEST="${GPU_USER:-usuario}@${GPU_HOST:-192.168.1.100}:~/Documentos/MYCreIAtedAPPs/"

# Carpetas principales
FOLDERS="
  GipSik-Unifier
  ALARMA_LASC-S_+voz
  BOT_WSP_Business
  ServiceTechV198
  CupoVisiónViajera
  Dhamit_LOCALNETPOS
  dockerhub-nessus
  INTEGRA-LLM-ZABBIX-OSTICKET-CMDB
  INVENT_PROYEC_Elgueta
  MP3_CONVERT-AUTO_MANAGE
  PAG_WEB_solo_catalogo
  Penultimate_OLD
  open-design
"

# Scripts raíz
ROOT_FILES="
  start_servers.sh
  start_servers_b.sh
  start_extra_models.sh
  stop_servers.sh
  install_all.sh
  kill_tk_zombies.sh
  README_DISTRIBUTED.md
  transfer_parallel.sh
"

echo "=========================================="
echo "📤 Transfiriendo a Laptop A ($DEST)"
echo "=========================================="

# Enviar scripts raíz
echo "📄 Scripts raíz..."
rsync -rlptD --compress $ROOT_FILES "$DEST" 2>&1 | grep -v "speedup is"

# Enviar cada carpeta en paralelo
for folder in $FOLDERS; do
    if [ -d "$folder" ]; then
        (
            echo "📦 $folder..."
            rsync -rlptD --compress --delete --exclude='node_modules' --exclude='.wwebjs_auth' --exclude='__pycache__' --exclude='env_*' "$folder" "$DEST" 2>&1 | grep -v "speedup is"
        ) &
    fi
done

wait
echo "🎉 Transferencia completada a $DEST"

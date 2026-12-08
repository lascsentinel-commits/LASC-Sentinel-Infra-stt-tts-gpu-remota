#!/bin/bash
echo -e "\e[1;31mDeteniendo todos los servidores de LASC Sentinel...\e[0m"
fuser -k 8001/tcp 2>/dev/null
fuser -k 8002/tcp 2>/dev/null
fuser -k 8003/tcp 2>/dev/null
fuser -k 8004/tcp 2>/dev/null
fuser -k 8005/tcp 2>/dev/null
fuser -k 8006/tcp 2>/dev/null
echo -e "\e[1;32m✅ Todos los puertos han sido liberados y los servidores apagados.\e[0m"

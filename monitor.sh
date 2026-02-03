#!/bin/bash

# --- CONFIGURARE ---
# Pune din nou link-ul tău de Discord aici!
DISCORD_WEBHOOK="PUNE_LINKUL_TAU_AICI"

# Praguri (Setate realist)
DISK_THRESHOLD=85
MEM_THRESHOLD=90

send_discord_alert() {
    local message=$1
    curl -H "Content-Type: application/json" \
         -X POST \
         -d "{\"content\": \"$message\"}" \
         $DISCORD_WEBHOOK > /dev/null 2>&1
}

echo "🚀 Monitorizarea a inceput..."

# --- BUCLA INFINITĂ ---
while true; do
    # 1. COLECTARE DATE
    DISK_USAGE=$(df -h | grep '/$' | awk '{print $5}' | sed 's/%//')
    
    MEM_TOTAL=$(free -m | awk '/^Mem:/{print $2}')
    MEM_USED=$(free -m | awk '/^Mem:/{print $3}')
    MEM_PERCENT=$(( 100 * MEM_USED / MEM_TOTAL ))
    
    # 2. LOGGING (Ca să vedem că e viu)
    echo "[$(date)] Verificare... Disk: ${DISK_USAGE}% | RAM: ${MEM_PERCENT}%"

    # 3. VERIFICARE PRAGURI
    if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
        echo "⚠️  ALERTA DISK!"
        send_discord_alert "🔥 **ALERTA** Disk-ul e plin: ${DISK_USAGE}%"
    fi

    if [ "$MEM_PERCENT" -ge "$MEM_THRESHOLD" ]; then
        echo "⚠️  ALERTA RAM!"
        send_discord_alert "⚠️ **ALERTA** Memoria e plina: ${MEM_PERCENT}%"
    fi

    # 4. PAUZĂ (5 Minute = 300 secunde)
    # Poți pune 10 secunde dacă vrei să testezi rapid acum.
    sleep 300
done

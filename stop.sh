#!/bin/bash
# ============================================
# FODIO TERRAIN BESSIKOI - Script d'arret
# ============================================

echo "Arret de FODIO TERRAIN BESSIKOI..."

# Find process running server.js
PIDS=$(pgrep -f "node server.js" 2>/dev/null || true)

if [ -z "$PIDS" ]; then
    echo "[INFO] Aucun processus serveur trouve."
    exit 0
fi

for PID in $PIDS; do
    # Check if it's our server
    CMD=$(cat /proc/$PID/cmdline 2>/dev/null | tr '\0' ' ' || true)
    if echo "$CMD" | grep -q "server.js"; then
        kill $PID 2>/dev/null
        echo "[OK] Processus $PID arrete"
    fi
done

sleep 2

# Force kill if still running
PIDS=$(pgrep -f "node server.js" 2>/dev/null || true)
for PID in $PIDS; do
    kill -9 $PID 2>/dev/null
    echo "[OK] Processus $PID force (SIGKILL)"
done

echo "[OK] FODIO TERRAIN BESSIKOI est arrete."

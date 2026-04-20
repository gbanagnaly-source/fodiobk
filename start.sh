#!/bin/bash
# ============================================
# FODIO TERRAIN BESSIKOI - Script de demarrage
# ============================================
set -e

APP_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$APP_DIR"

echo ""
echo "============================================"
echo "   FODIO TERRAIN BESSIKOI"
echo "   Application de Gestion de Terrains"
echo "============================================"
echo ""

# Verify node is available
if ! command -v node &>/dev/null; then
    echo "[ERREUR] Node.js n'est pas installe."
    echo "  Installez Node.js 18+ : https://nodejs.org/"
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "[ERREUR] Node.js version $NODE_VERSION trop ancienne. Minimum requis : 18"
    exit 1
fi
echo "[OK] Node.js $(node -v) detecte"

# Check database
if [ ! -f "db/custom.db" ]; then
    mkdir -p db
    echo "[INFO] Initialisation de la base de donnees..."
    touch db/custom.db
fi

# Check port 3000 availability
if lsof -i :3000 &>/dev/null || ss -tlnp 2>/dev/null | grep -q ':3000'; then
    echo "[AVERTISSEMENT] Le port 3000 est deja utilise."
    echo "  Voulez-vous arreter l'ancien processus ? (o/n)"
    read -r reponse
    if [ "$reponse" = "o" ] || [ "$reponse" = "O" ] || [ "$reponse" = "y" ] || [ "$reponse" = "Y" ]; then
        OLD_PID=$(lsof -t -i :3000 2>/dev/null || ss -tlnp 2>/dev/null | grep ':3000' | grep -oP 'pid=\K[0-9]+' | head -1)
        if [ -n "$OLD_PID" ]; then
            kill $OLD_PID 2>/dev/null
            sleep 2
            echo "[OK] Ancien processus arrete"
        fi
    else
        echo "[INFO] Utilisation du port 3001..."
        export PORT=3001
    fi
fi

PORT=${PORT:-3000}

echo "[INFO] Demarrage du serveur sur le port $PORT..."
echo "============================================"
echo ""

DATABASE_URL="file:$(pwd)/db/custom.db" NODE_ENV=production node server.js

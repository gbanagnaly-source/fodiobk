# ============================================
# FODIO TERRAIN BESSIKOI - Guide de deploiement
# ============================================

## Prerequis
  - Node.js 18 ou superieur (https://nodejs.org/)
  - Aucune autre dependance n'est requise

## Installation et demarrage

  1. Extraire l'archive :
     $ unzip fodio-terrain-bessikoi.zip

  2. Entrer dans le repertoire :
     $ cd fodio-terrain-bessikoi

  3. Demarrer l'application :
     $ chmod +x start.sh
     $ ./start.sh

  4. Ouvrir le navigateur :
     http://localhost:3000

## Arret du serveur
     $ chmod +x stop.sh
     $ ./stop.sh

## Demarrage en arriere-plan (optionnel)
     $ nohup ./start.sh > server.log 2>&1 &

## Reverse Proxy avec Caddy (HTTPS)

  Un fichier Caddyfile est inclus dans ce repertoire.

  1. Copier le Caddyfile :
     $ sudo cp Caddyfile /etc/caddy/Caddyfile

  2. Modifier le domaine dans le Caddyfile :
     Remplacer ":81" par votre domaine (ex: terrain.exemple.com)

  3. Recharger Caddy :
     $ sudo caddy reload

## Base de donnees

  L'application utilise SQLite (fichier db/custom.db).
  La base est automatiquement creee au premier demarrage.
  Les donnees principales sont synchronisees avec Google Sheets.

## Variables d'environnement

  DATABASE_URL=file:./db/custom.db  (configure automatiquement)
  PORT=3000                        (modifiable si besoin)

## Structure

  server.js        Serveur Next.js standalone
  start.sh         Script de demarrage
  stop.sh          Script d'arret
  Caddyfile        Config Caddy (reverse proxy)
  .env             Variables d'environnement
  prisma/          Schema de la base de donnees
  db/custom.db     Base SQLite locale
  public/          Fichiers statiques (logo)
  node_modules/    Dependances (pre-installees)
  .next/           Build de production (pre-compile)

## Support technique

  FODIO TERRAIN BESSIKOI - v1.0
  Application de Gestion de Terrains

#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="/home/ukuikic1/ukuiki"
PUBLIC_DIR="/home/ukuikic1/public_html"
NODE_ENV_DIR="/home/ukuikic1/nodevenv/ukuiki/20"

echo "=================================="
echo "       UKUIKI DEPLOYMENT"
echo "=================================="

source "$NODE_ENV_DIR/bin/activate"
cd "$PROJECT_DIR"

echo "[1/4] Mengambil kode terbaru dari GitHub..."
git fetch origin
git reset --hard origin/main

echo "[2/4] Menginstall dependencies..."
npm ci

echo "[3/4] Building aplikasi..."
npm run build

echo "[4/4] Menerbitkan website..."
rsync -avh --exclude='/.htaccess' dist/ "$PUBLIC_DIR/"

echo "=================================="
echo " DEPLOYMENT BERHASIL!"
echo " Website: https://ukuiki.com"
echo "=================================="

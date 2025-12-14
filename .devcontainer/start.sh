#!/usr/bin/env bash
set -euo pipefail

ROOT="/workspaces/${PWD##*/}"

# ---- API ----
cd "$ROOT/respond-api/respond-api"
dotnet restore

# Bind BOTH https:7220 and http:5167
# https://0.0.0.0:7220;
dotnet watch run --urls "http://0.0.0.0:5167" &
API_PID=$!

# ---- Vite ----
cd "$ROOT/respond-client"
npm install
npm run dev -- --host 0.0.0.0 --port 5173 &
WEB_PID=$!

trap "kill $API_PID $WEB_PID" SIGINT SIGTERM
wait

# chmod +x .devcontainer/start.sh

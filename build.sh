#!/usr/bin/env sh
# Arma index.html juntando la cabecera (datos compartidos), la app y el login.
# Uso: sh build.sh
set -e
cd "$(dirname "$0")"
{
  cat src/head.html
  cat src/app.html
  cat src/login.html
} > index.html
echo "index.html listo"

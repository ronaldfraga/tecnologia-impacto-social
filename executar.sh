#!/usr/bin/env bash
# Uso: ./executar.sh prato-cheio|eco-ponto|fauna-viva [--demo]
set -e
case "$1" in
  prato-cheio) MAIN=br.faesa.pratocheio.Main ;;
  eco-ponto)   MAIN=br.faesa.ecoponto.Main ;;
  fauna-viva)  MAIN=br.faesa.faunaviva.Main ;;
  *) echo "Uso: ./executar.sh prato-cheio|eco-ponto|fauna-viva [--demo]"; exit 1 ;;
esac
cd "$(dirname "$0")/$1"
mkdir -p out
javac -encoding UTF-8 -d out $(find src -name '*.java')
java -Dfile.encoding=UTF-8 -Dstdout.encoding=UTF-8 -cp out "$MAIN" "$2"

#!/bin/bash
# Prueba la versión Java (Linux): compila y ejecuta búsquedas reales.
set -eu
cd "$(dirname "$0")/.."
fallos=0
comprobar() { # descripcion, patron esperado, salida
  if printf '%s' "$3" | grep -qi -- "$2"; then echo "OK  $1"; else echo "FALLO $1 (se esperaba: $2)"; printf '%s\n' "$3" | head -20; fallos=$((fallos+1)); fi
}
./java/compilar.sh
comprobar "busca alcalde sin tilde/apellido" "José Luis Martínez-Almeida" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Almeida)"
comprobar "busca el 010" "91 529 82 10" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar 010)"
comprobar "busca alcalde por cargo" "José Luis Martínez-Almeida" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Alcalde)"
comprobar "busca por area sin acentos" "Borja Carabante" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar urbanismo)"
comprobar "busca distrito" "Chamartín" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Chamartin)"
comprobar "sin resultados no rompe" "sin resultados" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar xyznoexiste)"
comprobar "listar todo incluye centralita" "91 588 00 00" "$(java -jar java/buscador.jar --csv datos/contactos.csv --listar)"
comprobar "salida JSON valida" '"nombre":"José Luis Martínez-Almeida' "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Almeida --json | tr -d '\n')"
comprobar "modo interactivo (buscar y salir)" "Inmaculada Sanz" "$(printf '1\nInmaculada Sanz\n0\n' | java -jar java/buscador.jar --csv datos/contactos.csv)"
cd java && javac -encoding UTF-8 -d /tmp/clases-test-madrid ../java/src/PaginasAmarillasMadrid.java && java -cp /tmp/clases-test-madrid PaginasAmarillasMadrid --ayuda >/dev/null && echo "OK  arranque por clase + --ayuda"
[ "$fallos" -eq 0 ] && echo "TODO OK (Java)" || { echo "FALLOS: $fallos"; exit 1; }

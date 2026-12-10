#!/bin/bash
# Prueba la versión .NET (compilable también en Linux). En Windows: probar.bat
set -eu
cd "$(dirname "$0")/.."
PROJ=windows-dotnet/PaginasAmarillasMadridWindows/PaginasAmarillasMadridWindows.csproj
fallos=0
comprobar() {
  if printf '%s' "$3" | grep -qi -- "$2"; then echo "OK  $1"; else echo "FALLO $1 (se esperaba: $2)"; printf '%s\n' "$3" | head -20; fallos=$((fallos+1)); fi
}
dotnet build "$PROJ" -c Release -v q --nologo >/tmp/dotnet-build-madrid.log 2>&1 || { cat /tmp/dotnet-build-madrid.log; exit 1; }
DLL=$(find windows-dotnet/PaginasAmarillasMadridWindows/bin/Release -name 'PaginasAmarillasMadrid.dll' | head -1)
comprobar "busca alcalde sin tilde" "José Luis Martínez-Almeida" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Almeida)"
comprobar "busca el 010" "91 529 82 10" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar 010)"
comprobar "busca alcalde por cargo" "José Luis Martínez-Almeida" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Alcalde)"
comprobar "busca por area sin acentos" "Borja Carabante" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar urbanismo)"
comprobar "busca distrito" "Chamartín" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Chamartin)"
comprobar "sin resultados no rompe" "sin resultados" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar xyznoexiste)"
comprobar "listar todo incluye centralita" "91 588 00 00" "$(dotnet "$DLL" --csv datos/contactos.csv --listar)"
comprobar "salida JSON" '"nombre":"José Luis Martínez-Almeida' "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Almeida --json | tr -d '\n')"
comprobar "modo interactivo (buscar y salir)" "Inmaculada Sanz" "$(printf '1\nInmaculada Sanz\n0\n' | dotnet "$DLL" --csv datos/contactos.csv)"
[ "$fallos" -eq 0 ] && echo "TODO OK (.NET)" || { echo "FALLOS: $fallos"; exit 1; }

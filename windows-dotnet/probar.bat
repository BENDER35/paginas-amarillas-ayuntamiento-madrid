@echo off
REM Prueba la version Windows (.NET): compila y ejecuta busquedas reales.
setlocal
cd /d "%~dp0"
dotnet build PaginasAmarillasMadridWindows\PaginasAmarillasMadridWindows.csproj -c Release -v q --nologo || exit /b 1
set DLL=PaginasAmarillasMadridWindows\bin\Release\net8.0\PaginasAmarillasMadrid.dll
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Almeida | findstr /I "Almeida" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar 010 | findstr "91 529 82 10" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Alcalde | findstr "Almeida" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --listar | findstr "91 588 00 00" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Almeida --json | findstr "Almeida" || exit /b 1
echo TODO OK (.NET Windows)
endlocal

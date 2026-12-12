# 📒 Páginas Amarillas del Ayuntamiento de Madrid

Buscador de **datos de contacto y personas de referencia del Ayuntamiento de Madrid**
(Alcaldía, Áreas de Gobierno, Atención Ciudadana 010, los 21 distritos, servicios y áreas).

> 🌐 Idiomas / Languages / Hizkuntzak / Llingües: [Español](README.md) ·
> [English](README_english.md) · [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Guía didáctica paso a paso: [Español](docs/GUIA_espanol.md) ·
> [English](docs/GUIA_english.md) · [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 Espejo GitHub ↔ GitLab: ver [docs/MIRROR.md](docs/MIRROR.md)

## ¿Qué incluye?

| Contenido | Detalle |
|---|---|
| 👤 **Personas de referencia** | Alcalde **José Luis Martínez-Almeida Navasqüés**, vicealcaldesa **Inmaculada Sanz Otero** y delegados/as de las Áreas de Gobierno (Hacienda y Personal, Urbanismo/Medio Ambiente/Movilidad, Cultura/Turismo/Deporte, Economía/Innovación/Empleo, Políticas Sociales/Familia/Igualdad y Vivienda), con su cargo |
| ☎️ **Teléfonos clave** | Atención Ciudadana **010** (desde Madrid) / **91 529 82 10** (desde fuera), centralita del Palacio de Cibeles **91 588 00 00**, emergencias **112** |
| 🏛️ **Servicios y distritos** | Sede Electrónica (`sede.madrid.es`), Transparencia, Policía Municipal (092), Bomberos (080), Datos Abiertos y las **Juntas Municipales de los 21 distritos** (Centro, Arganzuela, Retiro… Barajas) |
| 🔎 **Búsqueda** | Por nombre (con o sin tildes), cargo, área, distrito, teléfono o palabra clave; modo interactivo y por comandos; salida JSON |

**45 entradas** en la base de datos. Los datos proceden de la web oficial
**[www.madrid.es](https://www.madrid.es/)** y de referencias públicas del gobierno municipal
2023/2027 (Alcaldía, Vicealcaldía y Áreas de Gobierno). Cuando un teléfono directo no está
publicado, la ficha lo indica y remite a la centralita/010: **no se han inventado números
ni correos personales**. Confirma siempre los datos en la web municipal antes de usarlos
en un trámite, porque los cargos pueden remodelarse.

## Versiones

| Plataforma | Tecnología | Cómo se ejecuta |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, sin dependencias) | `java -jar java/buscador.jar --buscar urbanismo` |
| 🪟 **Windows** | .NET 8 (consola) | `PaginasAmarillasMadrid.exe --buscar urbanismo` |

Ambas versiones comparten los mismos datos (`datos/contactos.csv`, separador `;`) y
las mismas opciones. Se pueden probar también en el otro sistema (Java es
multiplataforma y el proyecto .NET compila en Linux).

## Uso rápido

```bash
# Sin argumentos: menú interactivo (buscar / listar todo / personas / salir)
java -jar java/buscador.jar

# Búsquedas directas (sin tilde también funciona: «chamartin»)
java -jar java/buscador.jar --buscar Almeida
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "urbanismo"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Almeida --json
java -jar java/buscador.jar --csv datos/contactos.csv --listar   # otro archivo de datos
```

En Windows, los mismos comandos con `PaginasAmarillasMadrid.exe`
(ver `windows-dotnet\ejecutar-windows.bat`).

## Compilar y probar

```bash
./probar-todo.sh          # datos + Java + .NET (toda la batería)
./java/compilar.sh        # genera java/buscador.jar
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windows (PowerShell/cmd):

```bat
windows-dotnet\compilar-windows.bat   :: publica publish\PaginasAmarillasMadrid.exe
windows-dotnet\probar.bat             :: batería de pruebas .NET
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Estructura

```
datos/contactos.csv                 ← base de datos (45 entradas, fuente citada en cada fila)
java/src/PaginasAmarillasMadrid.java · java/compilar.sh · java/probar.sh
windows-dotnet/PaginasAmarillasMadridWindows/Program.cs (+ .csproj)
windows-dotnet/*.bat                ← compilar / probar / ejecutar en Windows
herramientas/validar-datos.py       ← validación de la base de datos
probar-todo.sh · scripts/           ← batería completa, empaquetado y espejo
docs/GUIA_*.md · docs/MIRROR.md     ← guía didáctica (4 idiomas) y espejo bidireccional
.github/workflows/ · .gitlab-ci.yml ← CI y espejo automático GitHub ↔ GitLab
```

## Descarga (release)

La pestaña **Releases** incluye un ZIP con el `.jar` de Java, el `.exe` de Windows,
los datos y la documentación. También puedes empaquetarlo tú:

```bash
./scripts/empaquetar-release.sh   # genera paginas-amarillas-ayuntamiento-madrid-v1.0.0.zip
```

## Aviso

Proyecto informativo sin afiliación oficial con el Ayuntamiento de Madrid.
Las personas y teléfonos corresponden al gobierno municipal publicado en madrid.es
(2023/2027); pueden cambiar: ante la duda, llama al **010** o entra en
[www.madrid.es](https://www.madrid.es/). En una emergencia, llama al **112**.

## Licencia

MIT — ver `LICENSE`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`probar-todo.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-madrid.cmd` / `windows/paginas-amarillas-ayuntamiento-madrid.ps1`, o el proyecto .NET: `windows-dotnet/PaginasAmarillasMadridWindows/PaginasAmarillasMadridWindows.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-madrid.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-madrid.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-madrid.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-madrid.sh` | `bash termux/paginas-amarillas-ayuntamiento-madrid.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-madrid.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-madrid.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-madrid · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-madrid
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->

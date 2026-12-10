# 📒 Yellow Pages of the Madrid City Council

Search tool for **contact details and key people of the Ayuntamiento de Madrid**
(Mayor's office, Government Areas, Citizen Helpline 010, the 21 districts, services and areas).

> 🌐 Languages: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Step-by-step tutorial: [Español](docs/GUIA_espanol.md) · [English](docs/GUIA_english.md) ·
> [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 GitHub ↔ GitLab mirror: see [docs/MIRROR.md](docs/MIRROR.md)

## What's inside

| Content | Detail |
|---|---|
| 👤 **Key people** | Mayor **José Luis Martínez-Almeida Navasqüés**, Deputy Mayor **Inmaculada Sanz Otero** and the Government Area delegates (Finance & Staff, Urban Planning/Environment/Mobility, Culture/Tourism/Sport, Economy/Innovation/Employment, Social Policy/Family/Equality and Housing), with their roles |
| ☎️ **Key phones** | Citizen Helpline **010** (from Madrid) / **91 529 82 10** (from outside), Cibeles Palace switchboard **91 588 00 00**, emergencies **112** |
| 🏛️ **Services & districts** | Electronic Office (`sede.madrid.es`), Transparency, Municipal Police (092), Fire Brigade (080), Open Data and the **21 District Boards** (Centro, Arganzuela, Retiro… Barajas) |
| 🔎 **Search** | By name (with or without accents), role, area, district, phone or keyword; interactive and command-line modes; JSON output |

**45 entries** in the database. Data comes from the official website
**[www.madrid.es](https://www.madrid.es/)** and public references of the 2023/2027 municipal
government. Where no direct phone is published, the record says so and points to the
switchboard/010: **no numbers or personal emails have been invented**. Always confirm
details on the municipal website before using them for a procedure, as roles can change.

## Versions

| Platform | Technology | How to run |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, no dependencies) | `java -jar java/buscador.jar --buscar urbanismo` |
| 🪟 **Windows** | .NET 8 (console) | `PaginasAmarillasMadrid.exe --buscar urbanismo` |

Both versions share the same data (`datos/contactos.csv`, `;` separator) and the same
options. Each can also be tested on the other system.

## Quick use

```bash
java -jar java/buscador.jar            # interactive menu
java -jar java/buscador.jar --buscar Almeida
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "urbanismo"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Almeida --json
```

On Windows, the same commands with `PaginasAmarillasMadrid.exe`.

## Build and test

```bash
./probar-todo.sh
./java/compilar.sh
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windows:

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Download (release)

The **Releases** tab includes a ZIP with the Java `.jar`, the Windows `.exe`, the data
and the documentation. You can also pack it yourself:

```bash
./scripts/empaquetar-release.sh
```

## Notice

Informational project with no official affiliation with the Madrid City Council.
People and phones reflect the municipal government published on madrid.es (2023/2027);
they may change: when in doubt, call **010** or visit [www.madrid.es](https://www.madrid.es/).
In an emergency, call **112**.

## Licence

MIT — see `LICENSE`.

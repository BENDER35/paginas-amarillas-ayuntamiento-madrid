# 📖 Tutorial Guide — Yellow Pages of the Madrid City Council

A step-by-step guide for people who have never programmed or never used a terminal.
By the end you will run the search tool on Linux (Java) and Windows (.NET), run searches,
understand the data and add your own records to the CSV.

**Contents:** 1. What this is · 2. Requirements · 3. Unzipping · 4. Linux (Java) ·
5. Windows (.NET) · 6. First searches (exercises) · 7. How to read a record ·
8. Adding or fixing data · 9. Building and testing · 10. Common problems · 11. Glossary

---

## 1. What this is

It is a Madrid City Council “phone book” as a program:

- It contains **45 records**: 8 key people (the Mayor, the Deputy Mayor and the Government
  Area delegates and the Housing delegate), key services such as the **010** helpline and
  the Cibeles Palace switchboard, the **21 districts** and the municipal areas.
- Each record shows name, role/area, phone, email (if published), address, web, hours,
  notes and the **official source** (the madrid.es page the data came from).
- There are two twin programs: one in **Java for Linux** and one in **.NET for Windows**.
  Both read the same data file, `datos/contactos.csv`.

> ⚠️ Where no direct phone is published on the municipal website, the record says so
> (“use switchboard/010”). We do not invent numbers. People reflect the 2023/2027 municipal
> government published on madrid.es; roles can be reshuffled, so always confirm currency
> on the official website.

## 2. Requirements

| You need | To | How to check |
|---|---|---|
| **Java 11 or newer** | Run the Linux version (`buscador.jar`) | In a terminal: `java -version` |
| **.NET 8** (runtime or SDK) | Run/build the Windows version | In cmd/PowerShell: `dotnet --version` |
| **Python 3** (optional) | Validate the database | `python3 --version` |

Without Java/.NET the program will not start, just like opening a PDF without a reader.
Install them from <https://adoptium.net> (Java) or <https://dotnet.microsoft.com/download>
(.NET 8). The Windows release ZIP is built with `--self-contained false` and needs the
.NET 8 runtime; you can rebuild it self-contained (see §9).

## 3. Unzipping

1. Download the ZIP from the **Releases** tab (or use the project as-is).
2. Right-click → *Extract here* (or `unzip paginas-amarillas-ayuntamiento-madrid-v1.0.0.zip`).
3. You will find `java/`, `windows/`, `datos/`, `docs/` and this guide.

**Important:** the program looks for its data in the `datos/` folder next to it.
Do not move the `.jar`/`.exe` alone without its `datos/contactos.csv`, or it will say
“data file not found”. Move everything together, or pass `--csv datos/contactos.csv`.

## 4. Linux (Java)

Open a terminal in the project folder (right-click → *Open Terminal here*):

```bash
java -jar java/buscador.jar            # interactive menu
java -jar java/buscador.jar --ayuda    # command help
```

In the interactive menu choose `1` to search, `2` to list everything,
`3` to see only key people and `0` to exit.

## 5. Windows (.NET)

1. From the release ZIP: go to `windows/publish/` and run `PaginasAmarillasMadrid.exe`
   with its `datos/` folder beside it.
2. From source (with the .NET SDK installed):

```bat
cd windows-dotnet
compilar-windows.bat
ejecutar-windows.bat --buscar 010
probar.bat
```

Any command works the same in Windows: `PaginasAmarillasMadrid.exe --listar`,
`--buscar urbanismo`, `--buscar Almeida --json`…

## 6. First searches (exercises)

On Linux prefix each order with `java -jar java/buscador.jar`:

| Exercise | Command | What you should see |
|---|---|---|
| 1. The Mayor | `--buscar Alcalde` | José Luis Martínez-Almeida Navasqüés and the Mayor's office record |
| 2. By surname, no accent | `--buscar Almeida` | Record [P01] for the Mayor |
| 3. Citizen phone | `--buscar 010` | 010, 91 529 82 10 and the 91 588 00 00 switchboard |
| 4. By area | `--buscar urbanismo` | Borja Carabante Muntada and Urban Planning, Environment and Mobility |
| 5. A district, no accent | `--buscar Chamartin` | District 5 Board – Chamartín |
| 6. Everything | `--listar` | All 45 entries |
| 7. For other programs | `--buscar Almeida --json` | One JSON line with the record fields |

Search tricks:

- **Accents and case do not matter:** `CHAMARTÍN`, `chamartin` and `Chamartin` match the same.
- **All words must appear:** “urbanismo movilidad” requires both; “urbanismo xyz” finds nothing.
- It searches name, role, area, phone, email, address, web and notes at once.

## 7. How to read a record

```
• [P04] Borja Carabante Muntada  (persona)
  Cargo/área : Delegado de Urbanismo, Medio Ambiente y Movilidad
  Teléfono   : 91 588 00 00 (centralita) / 010
  Dirección  : Plaza de Cibeles 1, 28014 Madrid
  Web        : https://www.madrid.es/
  Notas      : Delegado del Área de Gobierno… desde 2019. Sin teléfono directo…
  Fuente     : https://www.madrid.es/
```

- `[P04]` is the record **code** (P=person, S=service, D=district, A=area).
- **Phone:** `91 588 00 00` alone means the switchboard: call and ask to be put through.
  **010** is the citizen information line.
- **Source:** copy that address into your browser to check the updated data.

## 8. Adding or fixing data

1. Open `datos/contactos.csv` in a text editor (not just Excel: it may mangle the format).
   Each line is a record; the separator is `;`.
2. Copy an existing line, change the `id` (e.g. `P09`) and fill in:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo` must be `persona`, `servicio` or `distrito`.
   - Do not use `;` inside a field (it breaks the columns): use commas.
   - In the address you may separate street parts with `|` (shown as a comma).
3. Validate: `python3 herramientas/validar-datos.py` (it should say “OK”).

If a role changes, fix both the person's record **and** the area record (the area's
`notas` name the reference person).

## 9. Building and testing

Linux:

```bash
./probar-todo.sh
./java/compilar.sh
./windows-dotnet/probar.sh
```

Windows:

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
```

For a self-contained `.exe` (no .NET install needed), in `windows-dotnet`:

```bat
dotnet publish PaginasAmarillasMadridWindows\PaginasAmarillasMadridWindows.csproj -c Release -r win-x64 --self-contained true -o publish-autocontenido
```

## 10. Common problems

| Problem | Fix |
|---|---|
| “Data file not found” | Run from the project root or pass `--csv datos/contactos.csv`; keep the `.jar`/`.exe` with its `datos/` folder |
| `java: command not found` | Install a JDK 11+ (https://adoptium.net) and open a new terminal |
| `dotnet: command not found` / `.exe` fails | Install the .NET 8 runtime/SDK or rebuild self-contained (§9) |
| A search finds nothing | Try without accents, fewer words, or `--listar` to see available terms |
| Odd characters on Windows | The .NET console uses UTF-8 automatically; avoid pasting accented text in old PowerShell searches |
| A record is outdated | Check madrid.es and fix the CSV (§8) |

## 11. Glossary

- **010 / Línea Madrid**: citizen information helpline (010 from Madrid; 91 529 82 10 from outside).
- **Government Area**: a large municipal department led by a delegate councillor.
- **District / District Board**: territorial division of the city (there are 21) and its nearest participation body.
- **Cibeles Palace**: seat of Madrid City Council (1 Plaza de Cibeles).
- **CSV**: plain text with `;`-separated columns — this program's “database”.
- **JAR / EXE**: executable files for Java and Windows (.NET).
- **JSON**: text format for other programs to read results (`--json`).

---

For the GitHub ↔ GitLab mirror, see [MIRROR.md](MIRROR.md).
In doubt about a detail, always check the official site: <https://www.madrid.es/> and, in an emergency, **112**.

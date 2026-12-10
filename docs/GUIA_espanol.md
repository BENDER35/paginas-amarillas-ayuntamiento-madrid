# 📖 Guía didáctica — Páginas Amarillas del Ayuntamiento de Madrid

Guía paso a paso, pensada para quien nunca ha programado o nunca ha usado la terminal.
Al terminar sabrás ejecutar el buscador en Linux (Java) y en Windows (.NET), hacer
búsquedas, entender los datos y añadir tus propias fichas al CSV.

**Índice:** 1. Qué es esto · 2. Requisitos · 3. Descomprimir · 4. Linux (Java) ·
5. Windows (.NET) · 6. Primeras búsquedas (ejercicios) · 7. Cómo leer una ficha ·
8. Añadir o corregir datos · 9. Compilar y probar · 10. Problemas habituales · 11. Glosario

---

## 1. Qué es esto

Es una «agenda telefónica» del Ayuntamiento de Madrid en formato programa:

- Contiene **45 fichas**: 8 personas de referencia (el Alcalde, la Vicealcaldesa y los
  delegados/as de las Áreas de Gobierno y de Vivienda), servicios clave como el **010** y
  la centralita del Palacio de Cibeles, los **21 distritos** y las áreas municipales.
- Cada ficha indica nombre, cargo/área, teléfono, correo (si está publicado), dirección,
  web, horario, notas y **la fuente oficial** (la página de madrid.es de donde salió el dato).
- Hay dos programas gemelos: uno en **Java para Linux** y otro en **.NET para Windows**.
  Los dos leen el mismo archivo de datos `datos/contactos.csv`.

> ⚠️ Si un teléfono directo no está publicado en la web municipal, la ficha lo dice
> («usar centralita/010»). No inventamos números: es mejor un dato honesto que uno falso.
> Las personas corresponden al gobierno municipal 2023/2027 publicado en madrid.es;
> los cargos pueden remodelarse, así que confirma siempre la vigencia en la web oficial.

## 2. Requisitos

| Necesitas | Para qué | Cómo saber si lo tienes |
|---|---|---|
| **Java 11 o superior** | Ejecutar la versión Linux (`buscador.jar`) | En una terminal: `java -version` |
| **.NET 8** (runtime o SDK) | Ejecutar/compilar la versión Windows | En cmd/PowerShell: `dotnet --version` |
| **Python 3** (opcional) | Validar la base de datos | `python3 --version` |

Sin Java/.NET el programa no arranca: es como intentar abrir un PDF sin lector.
Si no los tienes, instálalos desde <https://adoptium.net> (Java) o
<https://dotnet.microsoft.com/download> (.NET 8). La release ZIP de Windows compilada
con `--self-contained false` necesita el runtime .NET 8; puedes recompilarla como
autocontenida (ver §9) para no necesitarlo.

## 3. Descomprimir

1. Descarga el ZIP de la pestaña **Releases** (o usa el proyecto tal cual).
2. Haz clic derecho → *Extraer aquí* (o `unzip paginas-amarillas-ayuntamiento-madrid-v1.0.0.zip`).
3. Entrarás en una carpeta con `java/`, `windows/`, `datos/`, `docs/` y esta guía.

**Importante:** el programa busca sus datos en la carpeta `datos/` junto a él.
No muevas el `.jar`/`.exe` solo a otra carpeta sin su `datos/contactos.csv`,
o te dirá «No se encuentra el archivo de datos». Si mueves todo junto, funciona.
En el ZIP de la release, el `.exe` de Windows ya lleva su carpeta `datos/` dentro
de `windows/publish/` preparada tras compilar; en Linux se pasa `--csv` si hace falta.

## 4. Linux (Java)

Abre una terminal dentro de la carpeta del proyecto (botón derecho → *Abrir terminal aquí*):

```bash
java -jar java/buscador.jar            # menú interactivo
java -jar java/buscador.jar --ayuda    # ayuda de comandos
```

En el menú interactivo elige `1` para buscar, `2` para listar todo,
`3` para ver solo las personas de referencia y `0` para salir.

> Nota: si ejecutas desde la raíz del proyecto y no encuentra los datos, usa
> `java -jar java/buscador.jar --csv datos/contactos.csv`.

## 5. Windows (.NET)

1. Si tienes el ZIP de la release: entra en `windows/publish/` y ejecuta
   `PaginasAmarillasMadrid.exe` con su carpeta `datos/` al lado.
2. Desde el código fuente (con el SDK de .NET instalado):

```bat
cd windows-dotnet
compilar-windows.bat          :: genera publish\PaginasAmarillasMadrid.exe + datos
ejecutar-windows.bat --buscar 010
probar.bat                    :: batería de pruebas (debe decir TODO OK)
```

En la terminal de Windows cualquier orden de este proyecto funciona igual:
`PaginasAmarillasMadrid.exe --listar`, `--buscar urbanismo`, `--buscar Almeida --json`…

## 6. Primeras búsquedas (ejercicios)

Prueba estas órdenes y observa el resultado (en Linux antepon `java -jar java/buscador.jar`):

| Ejercicio | Orden | Qué deberías ver |
|---|---|---|
| 1. El Alcalde | `--buscar Alcalde` | José Luis Martínez-Almeida Navasqüés y la ficha de Alcaldía |
| 2. Por apellido, sin tilde | `--buscar Almeida` | La ficha [P01] del Alcalde |
| 3. El teléfono ciudadano | `--buscar 010` | 010, 91 529 82 10 y la centralita 91 588 00 00 |
| 4. Por área | `--buscar urbanismo` | Borja Carabante Muntada y el área de Urbanismo, Medio Ambiente y Movilidad |
| 5. Un distrito, sin tilde | `--buscar Chamartin` | Junta Municipal del Distrito 5 - Chamartín |
| 6. Todo | `--listar` | Las 45 entradas |
| 7. Para otros programas | `--buscar Almeida --json` | Una línea JSON con los campos de la ficha |

Trucos de búsqueda:

- **No importa el acento ni las mayúsculas:** `CHAMARTÍN`, `chamartin` y `Chamartin` encuentran lo mismo.
- **Todas las palabras deben aparecer:** «urbanismo movilidad» exige ambas; «urbanismo xyz» no devuelve nada.
- Busca en nombre, cargo, área, teléfono, correo, dirección, web y notas a la vez.

## 7. Cómo leer una ficha

```
• [P04] Borja Carabante Muntada  (persona)
  Cargo/área : Delegado de Urbanismo, Medio Ambiente y Movilidad
  Teléfono   : 91 588 00 00 (centralita) / 010
  Dirección  : Plaza de Cibeles 1, 28014 Madrid
  Web        : https://www.madrid.es/
  Notas      : Delegado del Área de Gobierno… desde 2019. Sin teléfono directo…
  Fuente     : https://www.madrid.es/
```

- `[P04]` es el **código** de la ficha (P=persona, S=servicio, D=distrito, A=área).
- **Teléfono**: si dice `91 588 00 00` a secas, es la centralita: llama y pide que te
  deriven a esa delegación/persona. El **010** es el teléfono de información ciudadana.
- **Fuente**: copia esa dirección en el navegador para comprobar el dato actualizado.

## 8. Añadir o corregir datos

1. Abre `datos/contactos.csv` con un editor de texto (no con Excel a secas: puede
   cambiar el formato). Cada línea es una ficha; el separador es `;`.
2. Copia una línea existente, cambia el `id` (p. ej. `P09`) y rellena los campos:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo` debe ser `persona`, `servicio` o `distrito`.
   - No uses `;` dentro de un campo (rompería las columnas): usa comas.
   - En la dirección puedes separar calles con `|` (se muestra como coma).
3. Valida tu cambio: `python3 herramientas/validar-datos.py` (debe decir «OK»).

Si un cargo cambia (remodelación municipal), corrige a la vez la ficha de la persona
**y** la del área (en `notas` se cita a la persona de referencia).

## 9. Compilar y probar

Linux:

```bash
./probar-todo.sh        # datos + Java + .NET (toda la batería; debe decir TODO OK)
./java/compilar.sh      # solo Java → java/buscador.jar
./windows-dotnet/probar.sh   # solo .NET (compila también en Linux)
```

Windows:

```bat
windows-dotnet\compilar-windows.bat   :: publica el .exe en windows-dotnet\publish\
windows-dotnet\probar.bat             :: batería .NET
```

Para un `.exe` que no necesite .NET instalado (autocontenido), en `windows-dotnet`:

```bat
dotnet publish PaginasAmarillasMadridWindows\PaginasAmarillasMadridWindows.csproj -c Release -r win-x64 --self-contained true -o publish-autocontenido
```

## 10. Problemas habituales

| Problema | Solución |
|---|---|
| «No se encuentra el archivo de datos» | Ejecuta desde la raíz del proyecto o pasa `--csv datos/contactos.csv`; no separes el `.jar`/`.exe` de su carpeta `datos/` |
| `java: command not found` | Instala un JDK 11+ (https://adoptium.net) y abre una terminal nueva |
| `dotnet: command not found` / error al abrir el `.exe` | Instala el runtime/SDK de .NET 8 o recompila como autocontenido (§9) |
| Una búsqueda no devuelve nada | Prueba sin tilde, con menos palabras o con `--listar` para ver qué términos existen |
| Tildes raras en Windows | La consola .NET se pone en UTF-8 sola; si usas PowerShell antiguo, evita copiar/pegar acentos en la búsqueda |
| El dato de una ficha ya no vale | Compruébalo en madrid.es y corrige el CSV (§8); la ficha honesta avisa de «confirmar vigencia» |

## 11. Glosario

- **010 / Línea Madrid**: teléfono de atención e información ciudadana del Ayuntamiento
  (010 desde Madrid; 91 529 82 10 desde fuera).
- **Área de Gobierno**: gran departamento municipal dirigido por un/a concejal/a delegado/a;
  por debajo hay direcciones generales y servicios.
- **Distrito / Junta Municipal**: división territorial de la ciudad (hay 21) y su órgano
  de participación y atención ciudadana más cercano.
- **Palacio de Cibeles**: sede del Ayuntamiento de Madrid (plaza de Cibeles, 1).
- **CSV**: texto plano con columnas separadas por `;`. Es la «base de datos» de este programa.
- **JAR / EXE**: archivos ejecutables de Java y de Windows (.NET) respectivamente.
- **JSON**: formato de texto para que otros programas lean los resultados (`--json`).

---

¿Quieres el detalle del espejo GitHub ↔ GitLab? Lee [MIRROR.md](MIRROR.md).
¿Dudas con un dato? Consulta siempre la web oficial: <https://www.madrid.es/> y, en una emergencia, **112**.

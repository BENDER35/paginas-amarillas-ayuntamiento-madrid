# 📖 Guía didáutica — Páxines Amarilles del Conceyu de Madrid

Guía pasu a pasu, pensada pa quien nunca programó o nunca usó la terminal.
Al terminar vas saber executar el buscador en Linux (Java) y en Windows (.NET), facer
busques, entender los datos y añadir les tos fiches al CSV.

**Índiz:** 1. Qué ye esto · 2. Requisitos · 3. Descomprimir · 4. Linux (Java) ·
5. Windows (.NET) · 6. Primeres busques (exercicios) · 7. Cómo lleese una ficha ·
8. Añadir o correxir datos · 9. Compilar y probar · 10. Problemes habituales · 11. Glosariu

---

## 1. Qué ye esto

Ye una «axenda telefónica» del Conceyu de Madrid en formatu programa:

- Contién **45 fiches**: 8 persones de referencia (l'Alcalde, la Vicealcaldesa y los
  delegaos/es de les Árees de Gobiernu y de Vivienda), servicios clave como'l **010** y
  la centralina del Palaciu Cibeles, los **21 distritos** y les árees municipales.
- Cada ficha indica nome, cargu/área, teléfono, corréu (si ta publicáu), direición,
  web, horariu, notes y **la fonte oficial** (la páxina de madrid.es de onde salió'l datu).
- Hai dos programes ximielgos: unu en **Java pa Linux** y otru en **.NET pa Windows**.
  Dambos lleen el mesmu archivu de datos `datos/contactos.csv`.

> ⚠️ Si un teléfono direutu nun ta publicáu na web municipal, la ficha dízlo
> («usar centralina/010»). Nun inventamos númberos: ye meyor un datu honesta que unu falsu.
> Les persones correspuenden al gobiernu municipal 2023/2027 publicáu en madrid.es;
> los cargos puen remodelase, asina que confirma siempre la vixencia na web oficial.

## 2. Requisitos

| Necesites | Pa qué | Cómo saber si lo tienes |
|---|---|---|
| **Java 11 o superior** | Executar la versión Linux (`buscador.jar`) | Nuna terminal: `java -version` |
| **.NET 8** (runtime o SDK) | Executar/compilar la versión Windows | En cmd/PowerShell: `dotnet --version` |
| **Python 3** (opcional) | Validar la base de datos | `python3 --version` |

Ensin Java/.NET el programa nun arranca: ye como intentar abrir un PDF ensin llector.
Si nun los tienes, instálalos dende <https://adoptium.net> (Java) o
<https://dotnet.microsoft.com/download> (.NET 8). La release ZIP de Windows compilada
con `--self-contained false` necesita'l runtime .NET 8; pues recompilala como
autocontenida (mira §9) pa nun precisalu.

## 3. Descomprimir

1. Descarga'l ZIP de la pestaña **Releases** (o usa'l proyeutu tal cual).
2. Clic derechu → *Sacá equí* (o `unzip paginas-amarillas-ayuntamiento-madrid-v1.0.0.zip`).
3. Vas entrar nuna carpeta con `java/`, `windows/`, `datos/`, `docs/` y esta guía.

**Importante:** el programa busca los sos datos na carpeta `datos/` xunto a él.
Nun muevas el `.jar`/`.exe` solo a otra carpeta ensin el so `datos/contactos.csv`,
o te dirá «Nun s'alcuentra l'archivu de datos». Si mueves too xuntu, funciona.
Nel ZIP de la release, el `.exe` de Windows ya lleva la so carpeta `datos/` dientro
de `windows/publish/` preparada tres compilar; en Linux pásase `--csv` si fai falta.

## 4. Linux (Java)

Abre una terminal dientro de la carpeta del proyeutu (clic derechu → *Abrir terminal equí*):

```bash
java -jar java/buscador.jar            # menú interactivu
java -jar java/buscador.jar --ayuda    # ayuda de comandos
```

Nel menú interactivu escoyi `1` pa buscar, `2` pa listar too,
`3` pa ver solo les persones de referencia y `0` pa salir.

> Nota: si executas dende la raíz del proyeutu y nun alcuentra los datos, usa
> `java -jar java/buscador.jar --csv datos/contactos.csv`.

## 5. Windows (.NET)

1. Si tienes el ZIP de la release: entra en `windows/publish/` y executa
   `PaginasAmarillasMadrid.exe` col so carpeta `datos/` al llau.
2. Dende'l códigu fonte (col SDK de .NET instaláu):

```bat
cd windows-dotnet
compilar-windows.bat          :: xenera publish\PaginasAmarillasMadrid.exe + datos
ejecutar-windows.bat --buscar 010
probar.bat                    :: batería de pruebes (debe dicir TODO OK)
```

Na terminal de Windows cualquier orde d'esti proyeutu funciona igual:
`PaginasAmarillasMadrid.exe --listar`, `--buscar urbanismo`, `--buscar Almeida --json`…

## 6. Primeres busques (exercicios)

Prueba estes órdenes y mira'l resultáu (en Linux antepon `java -jar java/buscador.jar`):

| Exerciciu | Orde | Qué deberíes ver |
|---|---|---|
| 1. L'Alcalde | `--buscar Alcalde` | José Luis Martínez-Almeida Navasqüés y la ficha d'Alcaldía |
| 2. Por apellíu, ensin tilde | `--buscar Almeida` | La ficha [P01] del Alcalde |
| 3. El teléfono ciudadanu | `--buscar 010` | 010, 91 529 82 10 y la centralina 91 588 00 00 |
| 4. Por área | `--buscar urbanismo` | Borja Carabante Muntada y l'área d'Urbanismu, Mediu Ambiente y Movilidá |
| 5. Un distritu, ensin tilde | `--buscar Chamartin` | Xunta Municipal del Distritu 5 - Chamartín |
| 6. Too | `--listar` | Les 45 entraes |
| 7. Pa otros programes | `--buscar Almeida --json` | Una llinia JSON colos campos de la ficha |

Trucos de busca:

- **Nun importa'l acentu nin les mayúscules:** `CHAMARTÍN`, `chamartin` y `Chamartin` alcuentren lo mesmu.
- **_Toes les palabres deben apaecer:** «urbanismo movilidad» esixe dambes; «urbanismo xyz» nun devuelve nada.
- Busca en nome, cargu, área, teléfono, corréu, direición, web y notes a la vez.

## 7. Cómo lleese una ficha

```
• [P04] Borja Carabante Muntada  (persona)
  Cargo/área : Delegado de Urbanismo, Medio Ambiente y Movilidad
  Teléfono   : 91 588 00 00 (centralita) / 010
  Dirección  : Plaza de Cibeles 1, 28014 Madrid
  Web        : https://www.madrid.es/
  Notas      : Delegado del Área de Gobierno… desde 2019. Sin teléfono directo…
  Fuente     : https://www.madrid.es/
```

- `[P04]` ye'l **códigu** de la ficha (P=persona, S=serviciu, D=distritu, A=área).
- **Teléfono**: si diz `91 588 00 00` a secues, ye la centralina: llama y pedi que te
  deriven a esa delegación/persona. El **010** ye'l teléfono d'información ciudadana.
- **Fonte**: copia esa direición nel navegador pa comprobar el datu anováu.

## 8. Añadir o correxir datos

1. Abre `datos/contactos.csv` con un editor de testu (non con Excel a secues: puede
   camudar el formatu). Cada llinia ye una ficha; el separador ye `;`.
2. Copia una llinia existente, camuda'l `id` (p. ex. `P09`) y rellena los campos:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo` debe ser `persona`, `servicio` o `distrito`.
   - Nun uses `;` dientro d'un campu (rompería les columnes): usa comes.
   - Na direición pues separar cais con `|` (muéstrase como coma).
3. Valida'l cambiu: `python3 herramientas/validar-datos.py` (debe dicir «OK»).

Si un cargu camuda (remodelación municipal), correxi a la vez la ficha de la persona
**y** la del área (en `notas` cítase a la persona de referencia).

## 9. Compilar y probar

Linux:

```bash
./probar-todo.sh        # datos + Java + .NET (debe dicir TODO OK)
./java/compilar.sh      # solo Java → java/buscador.jar
./windows-dotnet/probar.sh   # solo .NET (compila tamién en Linux)
```

Windows:

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
```

Pa un `.exe` qu nun necesite .NET instaláu (autoconteníu), en `windows-dotnet`:

```bat
dotnet publish PaginasAmarillasMadridWindows\PaginasAmarillasMadridWindows.csproj -c Release -r win-x64 --self-contained true -o publish-autocontenido
```

## 10. Problemes habituales

| Problema | Solución |
|---|---|
| «Nun s'alcuentra l'archivu de datos» | Executa dende la raíz del proyeutu o pasa `--csv datos/contactos.csv`; nun separes el `.jar`/`.exe` de la so carpeta `datos/` |
| `java: command not found` | Instala un JDK 11+ (https://adoptium.net) y abre una terminal nueva |
| `dotnet: command not found` / error al abrir el `.exe` | Instala'l runtime/SDK de .NET 8 o recompila como autoconteníu (§9) |
| Una busca nun devuelve nada | Prueba ensin tilde, con menos palabres o con `--listar` pa ver qué términos existen |
| Tildes rares en Windows | La consola .NET ponse en UTF-8 sola; si usa PowerShell antiguu, evita pegar acentos na busca |
| El datu d'una ficha ya nun val | Compruébalo en madrid.es y correxi'l CSV (§8) |

## 11. Glosariu

- **010 / Línea Madrid**: teléfono d'atención ya información ciudadana del Conceyu
  (010 dende Madrid; 91 529 82 10 dende fuera).
- **Área de Gobiernu**: gran departamentu municipal dirixíu por un conceyal delegáu.
- **Distritu / Xunta Municipal**: división territorial de la ciudá (hai 21) y el so órganu
  de participación y atención ciudadana más cercanu.
- **Palaciu Cibeles**: sede del Conceyu de Madrid (plaza de Cibeles, 1).
- **CSV**: testu planu con columnes separaes por `;`. Ye la «base de datos» d'esti programa.
- **JAR / EXE**: archivos executables de Java y de Windows (.NET) respeutivamente.
- **JSON**: formatu de testu pa que otros programes lean los resultaos (`--json`).

---

¿Quies el detalle del espeyu GitHub ↔ GitLab? Llee [MIRROR.md](MIRROR.md).
¿Duldes con un datu? Consulta siempre la web oficial: <https://www.madrid.es/> y, nuna emerxencia, **112**.

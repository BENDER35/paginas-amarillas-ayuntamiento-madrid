# 📖 Gida didaktikoa — Madrilgo Udalaren Orri Horiak

Urratsez urratseko gida, inoiz programatu ez duenarentzat edo terminala erabili ez duenarentzat pentsatua.
Afinenean jakingo duzu bilatzailea Linuxen (Java) eta Windowsen (.NET) exekutatzen, bilaketak egiten,
datuak ulertzen eta zure fitxak CSVra gehitzen.

**Aurkibidea:** 1. Zer den hau · 2. Baldintzak · 3. Deskonprimitu · 4. Linux (Java) ·
5. Windows (.NET) · 6. Lehen bilaketak (ariketak) · 7. Fitxa bat irakurtzea ·
8. Datuak gehitu/zuzendu · 9. Konpilatu eta probatu · 10. Arazo arruntak · 11. Glosarioa

---

## 1. Zer den hau

Madrilgo Udalaren «telefono-agenda» bat da, programa formatuan:

- **45 fitxa** ditu: 8 erreferentziazko pertsona (Alkatea, Alkateordea eta Gobernu Arloetako
  ordezkarriak eta Etxebizitzakoa), zerbitzu gakoak (**010** eta Cibeles Jauregiko centralita),
  **21 barrutiak** eta udal arloak.
- Fitxa bakoitzak izena, kargua/arloa, telefonoa, posta (argitaratuta badago), helbidea, weba,
  ordutegia, oharrak eta **iturri ofiziala** (datu hori atera den madrid.es orrialdea) adierazten ditu.
- Bi programa biki daude: **Java Linuxerako** eta **.NET Windowsarentzat**. Biek datu-fitxategi
  bera irakurtzen dute: `datos/contactos.csv`.

> ⚠️ Zuzeneko telefonorik udalaren webgunean argitaratzen ez bada, fitxak hala dio
> («erabili centralita/010»). Ez dugu zenbakirik asmatzen. Pertsonak madrid.es-en argitaratutako
> 2023/2027 gobernu municipalaren arabera daude; karguak alda daitezke, beraz egiaztatu beti
> indarraldia webgune ofizialean.

## 2. Baldintzak

| Behar duzu | Zertarako | Nola jakin duzun |
|---|---|---|
| **Java 11 edo berriagoa** | Linux bertsioa exekutatzeko (`buscador.jar`) | Terminal batean: `java -version` |
| **.NET 8** (runtime edo SDK) | Windows bertsioa exekutatzeko/konpilatzeko | cmd/PowerShellen: `dotnet --version` |
| **Python 3** (aukerakoa) | Datu-basea balioztatzeko | `python3 --version` |

Java/.NET gabe programa ez da abiatzen: PDF bat irakurgailurik gabe irekitzen saiatzea bezala da.
Instalatu itzazu <https://adoptium.net>-tik (Java) edo <https://dotnet.microsoft.com/download>-tik
(.NET 8). Windows release ZIPa `--self-contained false`rekin konpilatuta dago eta .NET 8 runtimea
behar du; autoraberakoa bezala berreraiki dezakezu (ikusi 9. atala).

## 3. Deskonprimitu

1. Deskargatu ZIPa **Releases** fitxatik (edo erabili proiektua dagoen bezala).
2. Eskuineko klik → *Atera hemen* (edo `unzip paginas-amarillas-ayuntamiento-madrid-v1.0.0.zip`).
3. `java/`, `windows/`, `datos/`, `docs/` karpetak eta gida hau aurkituko dituzu.

**Garrantzitsua:** programak bere datuak bere ondoan dagoen `datos/` karpetan bilatzen ditu.
Ez mugitu `.jar`/`.exe`a bakarrik bere `datos/contactos.csv` gabe, edo «Ez da datu-fitxategia
aurkitu» esango dizu. Mugitu dena batera, edo pasa `--csv datos/contactos.csv`.

## 4. Linux (Java)

Ireki terminal bat proiektuaren karpetan (eskuineko klik → *Ireki terminala hemen*):

```bash
java -jar java/buscador.jar            # menu interaktiboa
java -jar java/buscador.jar --ayuda    # komandoen laguntza
```

Menu interaktiboan aukeratu `1` bilatzeko, `2` dena zerrendatzeko, `3` erreferentziazko
pertsonak bakarrik ikusteko eta `0` irteteko.

## 5. Windows (.NET)

1. Release ZIPetik: sartu `windows/publish/` karpetan eta exekutatu `PaginasAmarillasMadrid.exe`
   bere `datos/` karpetarekin ondoan.
2. Iturburutik (instalaturiko .NET SDKarekin):

```bat
cd windows-dotnet
compilar-windows.bat
ejecutar-windows.bat --buscar 010
probar.bat
```

Windowsen komando berdinak funtzionatzen dute: `PaginasAmarillasMadrid.exe --listar`,
`--buscar urbanismo`, `--buscar Almeida --json`…

## 6. Lehen bilaketak (ariketak)

Linuxen agindu bakoitzari aurretik jarri `java -jar java/buscador.jar`:

| Ariketa | Agindua | Zer ikusi beharko zenuke |
|---|---|---|
| 1. Alkatea | `--buscar Alcalde` | José Luis Martínez-Almeida Navasqüés eta Alkate-taldearen fitxa |
| 2. Abizenaz, azenturik gabe | `--buscar Almeida` | [P01] fitxa, Alkatearena |
| 3. Herritarren telefonoa | `--buscar 010` | 010, 91 529 82 10 eta 91 588 00 00 centralita |
| 4. Arloaren arabera | `--buscar urbanismo` | Borja Carabante Muntada eta Hirigintza, Ingurumena eta Mugikortasuna arloa |
| 5. Barruti bat, azenturik gabe | `--buscar Chamartin` | 5. barrutia – Chamartín |
| 6. Dena | `--listar` | 45 sarrerak |
| 7. Beste programentzat | `--buscar Almeida --json` | JSON lerro bat fitxaren eremuekin |

Bilaketa-trukuak:

- **Azentuak eta maiuskulak ez dira axola:** `CHAMARTÍN`, `chamartin` eta `Chamartin` berdin aurkitzen dute.
- **Hitz guztiek agertu behar dute:** «urbanismo movilidad»-k biak eskatzen ditu; «urbanismo xyz»-k ez du ezer ematen.
- Izena, kargua, arloa, telefonoa, posta, helbidea, weba eta oharrak batera bilatzen ditu.

## 7. Fitxa bat irakurtzea

```
• [P04] Borja Carabante Muntada  (persona)
  Cargo/área : Delegado de Urbanismo, Medio Ambiente y Movilidad
  Teléfono   : 91 588 00 00 (centralita) / 010
  Dirección  : Plaza de Cibeles 1, 28014 Madrid
  Web        : https://www.madrid.es/
  Notas      : Delegado del Área de Gobierno… desde 2019. Sin teléfono directo…
  Fuente     : https://www.madrid.es/
```

- `[P04]` fitxaren **kodea** da (P=pertsona, S=zerbitzua, D=barrutia, A=arloa).
- **Telefonoa:** `91 588 00 00` bakarrik badio, centralita da: deitu eta eskatu zuzendariarengana
  pasatzeko. **010** herritarren informazio-telefonoa da.
- **Iturria:** kopiatu helbide hori nabigatzailean datu eguneratua egiaztatzeko.

## 8. Datuak gehitzea edo zuzentzea

1. Ireki `datos/contactos.csv` testu-editore batekin (ez Excelarekin bakarrik: formatua alda dezake).
   Lerro bakoitza fitxa bat da; bereizlea `;` da.
2. Kopiatu dagoen lerro bat, aldatu `id`a (adib. `P09`) eta bete eremuak:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo` `persona`, `servicio` edo `distrito` izan behar da.
   - Ez erabili `;` eremu baten barruan (zutabeak hautsiko lituzke): erabili komak.
   - Helbidean kale-zatiak `|`rekin bereiz ditzakezu (koma bezala erakusten da).
3. Balioztatu aldaketa: `python3 herramientas/validar-datos.py` («OK» esan behar du).

Kargu bat aldatzen bada, zuzendu pertsonaren fitxa **eta** arloarena (arloaren `notas`etan
aipatzen da erreferentziazko pertsona).

## 9. Konpilatu eta probatu

Linuxen:

```bash
./probar-todo.sh
./java/compilar.sh
./windows-dotnet/probar.sh
```

Windowsen:

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
```

.NET instalaziorik behar ez duen `.exe` baterako (autocontenido), `windows-dotnet` karpetan:

```bat
dotnet publish PaginasAmarillasMadridWindows\PaginasAmarillasMadridWindows.csproj -c Release -r win-x64 --self-contained true -o publish-autocontenido
```

## 10. Arazo arruntak

| Arazoa | Irtenbidea |
|---|---|
| «Ez da datu-fitxategia aurkitu» | Exekutatu proiektuaren erroan edo pasa `--csv datos/contactos.csv`; ez bereizi `.jar`/`.exe`a bere `datos/` karpetatik |
| `java: command not found` | Instalatu JDK 11+ bat (https://adoptium.net) eta ireki terminal berri bat |
| `dotnet: command not found` / `.exe`k huts egiten du | Instalatu .NET 8 runtime/SDKa edo berreraiki autocontenido bezala (9. atala) |
| Bilaketa batek ez du ezer ematen | Saiatu azenturik gabe, hitz gutxiagorekin, edo `--listar`rekin zein termino dauden ikusteko |
| Karaktere arraroak Windowsen | .NET kontsola UTF-8an jartzen da berez; PowerShell zaharrean saihestu azentuak itsatsi bilaketetan |
| Fitxa baten datua zaharkitua dago | Egiaztatu madrid.es-en eta zuzendu CSVa (8. atala) |

## 11. Glosarioa

- **010 / Línea Madrid**: Udalaren herritarren arreta eta informazio telefonoa (010 Madriletik; 91 529 82 10 kanpotik).
- **Gobernu Arloa**: ordezkari zinegotzi batek zuzenduriko udal sail handia.
- **Barrutia / Barruti Batzordea**: hiriaren lurralde zatiketa (21 daude) eta bere parte-hartze organo hurbilena.
- **Cibeles Jauregia**: Madrilgo Udalaren egoitza (Cibeles plaza, 1).
- **CSV**: `;`rekin bereiziriko zutabeak dituen testu laua. Programa honen «datu-basea» da.
- **JAR / EXE**: Java eta Windows (.NET) exekutagarriak.
- **JSON**: beste programek emaitzak irakur ditzaten testu-formatua (`--json`).

---

GitHub ↔ GitLab ispiluaren xehetasunerako, irakurri [MIRROR.md](MIRROR.md).
Datu batekin zalantzarik baduzu, kontsultatu beti webgune ofiziala: <https://www.madrid.es/> eta, larrialdietan, **112**.

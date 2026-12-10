# 📒 Madrilgo Udalaren Orri Horiak

Madrilgo Udalaren **harremanetarako datuak eta erreferentziazko pertsonak** bilatzeko tresna
(Alkate-taldea, Gobernu Arloak, 010 Herritarren Arreta, 21 barrutiak, zerbitzuak eta arloak).

> 🌐 Hizkuntzak: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Urratsez urratseko gida: [Español](docs/GUIA_espanol.md) · [English](docs/GUIA_english.md) ·
> [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 GitHub ↔ GitLab ispilu: ikusi [docs/MIRROR.md](docs/MIRROR.md)

## Edukia

| Edukia | Xehetasuna |
|---|---|
| 👤 **Erreferentziazko pertsonak** | Alkatea, **José Luis Martínez-Almeida Navasqüés**, alkateordea, **Inmaculada Sanz Otero**, eta Gobernu Arloetako ordezkarriak (Ogasuna eta Langileak, Hirigintza/Ingurumena/Mugikortasuna, Kultura/Turismoa/Kirola, Ekonomia/Berrikuntza/Enplegua, Gizarte Politikak/Familia/Berdintasuna eta Etxebizitza), beren karguekin |
| ☎️ **Telefono gakoak** | Herritarren Arreta **010** (Madriletik) / **91 529 82 10** (kanpotik), Cibeles Jauregiko centralita **91 588 00 00**, larrialdiak **112** |
| 🏛️ **Zerbitzuak eta barrutiak** | Egoitza Elektronikoa (`sede.madrid.es`), Gardentasuna, Udaltzaingoa (092), Suhiltzaileak (080), Datu Irekiak eta **21 barrutietako Batzordeak** (Centro, Arganzuela, Retiro… Barajas) |
| 🔎 **Bilaketa** | Izenaren, karguaren, arloaren, barrutiaren, telefonoaren edo gako-hitzaren arabera (azenturik gabe ere bai); modu interaktiboa eta komandoak; JSON irteera |

Datu-basean **45 sarrera**. Datuak webgune ofizialetik (**[www.madrid.es](https://www.madrid.es/)**)
eta 2023/2027 gobernu municipalaren erreferentzia publikoetatik datoz. Zuzeneko telefonorik
argitaratzen ez denean, fitxak hala dio eta centralitari/010ari heltzen zaio: **ez da zenbaki
ezta posta pertsonalik asmatu**. Egiaztatu beti datuak udalaren webgunean tramite baterako
erabili aurretik, karguak alda bitezkeelako.

## Bertsioak

| Plataforma | Teknologia | Nola exekutatu |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, mendekotasunik gabe) | `java -jar java/buscador.jar --buscar urbanismo` |
| 🪟 **Windows** | .NET 8 (kontsola) | `PaginasAmarillasMadrid.exe --buscar urbanismo` |

Bi bertsioek datu berak partekatzen dituzte (`datos/contactos.csv`, `;` bereizle) eta aukera
berak. Bakoitza beste sisteman ere proba daiteke.

## Erabilera azkarra

```bash
java -jar java/buscador.jar            # menu interaktiboa
java -jar java/buscador.jar --buscar Almeida
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar Chamartin
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Almeida --json
```

Windowsen, komando berak `PaginasAmarillasMadrid.exe`rekin.

## Konpilatu eta probatu

```bash
./probar-todo.sh
./java/compilar.sh
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windowsen:

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Deskarga (release)

**Releases** fitxak ZIP bat dakar Java `.jar`, Windows `.exe`, datuak eta dokumentazioarekin.
Zuk zeuk ere paketatu dezakezu:

```bash
./scripts/empaquetar-release.sh
```

## Oharra

Proiektu informatiboa, Madrilgo Udalarekin lotura ofizialik gabea. Pertsonak eta telefonoak
madrid.es-en argitaratutako gobernu municipalaren arabera daude (2023/2027); alda daitezke:
zalantzarik izanez gero, deitu **010** zenbakira edo sartu [www.madrid.es](https://www.madrid.es/).
Larrialdietan, deitu **112** zenbakira.

## Lizentzia

MIT — ikusi `LICENSE`.

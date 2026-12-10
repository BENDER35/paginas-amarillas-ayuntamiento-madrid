# 📒 Páxines Amarilles del Conceyu de Madrid

Ferramienta pa buscar **datos de contautu y persones de referencia del Conceyu de Madrid**
(Alcaldía, Árees de Gobiernu, Atención Ciudadana 010, los 21 distritos, servicios y árees).

> 🌐 Llingües: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Guía didáutica paso a pasu: [Español](docs/GUIA_espanol.md) · [English](docs/GUIA_english.md) ·
> [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 Espeyu GitHub ↔ GitLab: mira [docs/MIRROR.md](docs/MIRROR.md)

## Qué inclúi

| Conteníu | Detalle |
|---|---|
| 👤 **Persones de referencia** | Alcalde, **José Luis Martínez-Almeida Navasqüés**, vicealcaldesa, **Inmaculada Sanz Otero**, y delegaos/es de les Árees de Gobiernu (Facienda y Personal, Urbanismu/Mediu Ambiente/Movilidá, Cultura/Turismu/Deporte, Economía/Innovación/Emplegu, Polítiques Sociales/Familia/Igualdá y Vivienda), col so cargu |
| ☎️ **Teléfonos clave** | Atención Ciudadana **010** (dende Madrid) / **91 529 82 10** (dende fuera), centralina del Palaciu Cibeles **91 588 00 00**, emerxencies **112** |
| 🏛️ **Servicios y distritos** | Sede Electrónica (`sede.madrid.es`), Tresparencia, Policía Municipal (092), Bomberos (080), Datos Abiertos y les **Xuntes Municipales de los 21 distritos** (Centro, Arganzuela, Retiro… Barajas) |
| 🔎 **Busca** | Por nome (con o ensin tildes), cargu, área, distritu, teléfono o pallabra clave; mou interactivu y por comandos; salida JSON |

**45 entraes** na base de datos. Los datos vienen de la web oficial
**[www.madrid.es](https://www.madrid.es/)** y de referencies públiques del gobiernu municipal
2023/2027. Cuando nun hai teléfono direutu publicáu, la ficha dízlo y remite a la
centralina/010: **nun s'inventaron númberos nin correos personales**. Confirma siempre los
datos na web municipal antes d'usarlos nun trámite, porque los cargos pueden camudar.

## Versiones

| Plataforma | Teunoloxía | Cómo s'executa |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, ensin dependencies) | `java -jar java/buscador.jar --buscar urbanismo` |
| 🪟 **Windows** | .NET 8 (consola) | `PaginasAmarillasMadrid.exe --buscar urbanismo` |

Dambes versiones comparten los mesmos datos (`datos/contactos.csv`, separador `;`) y les
mesmes opciones. Cada una puede probase tamién nel otru sistema.

## Usu rápidu

```bash
java -jar java/buscador.jar            # menú interactivu
java -jar java/buscador.jar --buscar Almeida
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar Chamartin
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Almeida --json
```

En Windows, los mesmos comandos con `PaginasAmarillasMadrid.exe`.

## Compilar y probar

```bash
./probar-todo.sh
./java/compilar.sh
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

En Windows:

```bat
windows-dotnet\compilar-windows.bat
windows-dotnet\probar.bat
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Descarga (release)

La pestaña **Releases** inclúi un ZIP col `.jar` de Java, el `.exe` de Windows, los datos
y la documentación. Tamién pues empaquetalu tu:

```bash
./scripts/empaquetar-release.sh
```

## Avisu

Proyeutu informativu ensin afiliación oficial col Conceyu de Madrid. Les persones y
teléfonos correspuenden al gobiernu municipal publicáu en madrid.es (2023/2027); puen
camudar: ante la dulda, llama al **010** o entra en [www.madrid.es](https://www.madrid.es/).
Nuna emerxencia, llama al **112**.

## Llicencia

MIT — mira `LICENSE`.

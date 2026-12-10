# 🔁 Espejo automático bidireccional GitHub ↔ GitLab

Este proyecto vive en dos sitios a la vez:

- **GitHub:** <https://github.com/BENDER35/paginas-amarillas-ayuntamiento-madrid>
- **GitLab:** <https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-madrid>

Ninguno de los dos puede ser «el único» espejo del otro en los dos sentidos a la vez
(los espejos nativos son de un solo sentido y, mal configurados, entran en bucle).
Por eso el espejo bidireccional se reparte en **dos mitades automáticas + un sondeo**,
todas *fast-forward only* (si un destino ya tiene esos commits, responde
«Everything up-to-date» y la cadena termina sin bucles):

| Dirección | Mecanismo | Archivo |
|---|---|---|
| **GitHub → GitLab** | GitHub Action al hacer push a `main` y al etiquetar `v*` (requiere el secreto `GITLAB_MIRROR_TOKEN`; aquí es un *Project Access Token* de GitLab con `write_repository`, creado por API). El *pull mirror* nativo de GitLab devuelve **403** en esta cuenta/plan (comprobado en proyectos hermanos vía API), por eso este es el mecanismo | `.github/workflows/mirror-a-gitlab.yml` |
| **GitLab → GitHub** | Trabajo de GitLab CI en cada pipeline de `main` (requiere la variable `GH_MIRROR_TOKEN`) | `.gitlab-ci.yml` → `mirror-a-github` |
| **GitLab → GitHub (red de seguridad)** | Sondeo cada 10 min desde GitHub Actions: si GitLab va por delante, hace push a GitHub. No gasta cuota de GitLab CI y no necesita secretos (fetch público de GitLab + token automático de GitHub) | `.github/workflows/mirror-desde-gitlab.yml` |
| **Manual asistido** | Script local que baja de ambos, detecta divergencias y empuja solo al que va detrás | `scripts/mirror_push.sh` |

## Secretos necesarios (opcionales pero recomendados)

| Dónde | Nombre | Valor |
|---|---|---|
| GitHub → Settings → Secrets → Actions | `GITLAB_MIRROR_TOKEN` | *Project Access Token* de GitLab con `write_repository`/`api` (creado por API) |
| GitLab → Settings → CI/CD → Variables | `GH_MIRROR_TOKEN` | Token de GitHub con permiso `repo` (el de `gh auth`), enmascarado |

Sin ellos los workflows ocupados **no fallan**: avisan («espejo omitido») y el sondeo
cada 10 minutos sigue cubriendo la dirección GitLab → GitHub, mientras que
`scripts/mirror_push.sh` cubre ambas desde tu máquina.

## Verificación (en vivo, 2026-12-10)

Comprobado en ambos sentidos con commits vacíos (quedan en el historial a propósito):

1. **GitLab → GitHub:** `ac0be59` («verificacion espejo GitLab->GitHub 1») empujado solo
   a GitLab apareció en GitHub al lanzar el sondeo `mirror-desde-gitlab.yml` (run 48640456774, success).
2. **GitHub → GitLab:** `6b145f4` («verificacion espejo GitHub->GitLab 1») empujado solo
   a GitHub llegó a GitLab con el push automático de `mirror-a-gitlab.yml` (run 48640522275, success),
   usando el secreto `GITLAB_MIRROR_TOKEN` (Project Access Token `mirror-bot`, `write_repository`, caduca 2027-12-10).
3. **Estado:** `git ls-remote` de ambos remotos dan el mismo SHA en `main` (`6b145f4` en la verificación).

Compruébalo tú mismo:

```bash
git ls-remote origin refs/heads/main   # mismo SHA
git ls-remote gitlab refs/heads/main   # mismo SHA
gh workflow run mirror-desde-gitlab.yml   # el sondeo: "Al dia" o espeja GitLab->GitHub
./scripts/mirror_push.sh                  # espejo manual asistido
```

> Nota: los pipelines de **GitLab CI** pueden aparecer en `failed` por
> `ci_quota_exceeded` en cuentas sin minutos de CI (cuota ajena al código: la misma
> batería pasa en local con `./probar-todo.sh` y en GitHub Actions); por eso la
> dirección GitLab → GitHub usa además el **sondeo cada 10 min**, que no consume cuota.

## Si divergen las historias

Si alguien empuja commits distintos al mismo sitio, el espejo aborta a propósito.
Resuelve con un merge local (`git fetch origin gitlab && git merge origin/main gitlab/main`),
prueba (`./probar-todo.sh`) y vuelve a ejecutar `scripts/mirror_push.sh`.

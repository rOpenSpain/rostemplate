
<!-- index.md is generated from index.Rmd. Please edit that file -->

# rostemplate <img src="man/figures/logo.png" align="right" width="120" alt="rostemplate package logo"/>

<!-- badges: start -->

[![Part of
rOpenSpain](https://ropenspain.github.io/rostemplate/reference/figures/ropenspain-badge.svg)](https://ropenspain.es/)
[![r-universe](https://ropenspain.r-universe.dev/badges/rostemplate)](https://ropenspain.r-universe.dev/rostemplate)
[![R-CMD-check](https://github.com/ropenspain/rostemplate/workflows/R-CMD-check/badge.svg)](https://github.com/ropenspain/rostemplate/actions)
[![codecov](https://codecov.io/gh/ropenspain/rostemplate/branch/main/graph/badge.svg)](https://app.codecov.io/gh/ropenspain/rostemplate)
[![Project status: Concept – Minimal or no implementation has been done
yet, or the repository is only intended to be a limited example, demo or
proof of
concept.](https://www.repostatus.org/badges/latest/concept.svg)](https://www.repostatus.org/#concept)

<!-- badges: end -->

Este paquete proporciona una plantilla **pkgdown** adaptada al sitio web
de [rOpenSpain](https://ropenspain.es/).

Esta plantilla es privada y de uso exclusivo para los paquetes de
**rOpenSpain**. No la uses para otros paquetes.

## Introducción

La plantilla de **pkgdown** se basa en la que emplea la comunidad
[rOpenSpain](https://ropenspain.es/), que a su vez es una adaptación de
la plantilla
[**Universal**](https://devcows.github.io/hugo-universal-theme/) creada
por [DevCows](https://github.com/devcows) con la variación de color
**violet**.

## Configuración previa

En la raíz del proyecto debe existir un archivo `_pkgdown.yml` con al
menos las siguientes líneas:

<div class="code-with-filename">

<div class="code-with-filename-file">

<pre><strong>_pkgdown.yml</strong></pre>

``` yaml
template:
  bootstrap: 5
  package: rostemplate
```

</div>

</div>

Para conocer otras opciones de `_pkgdown.yml`, consulta la [guía de
configuración de
**pkgdown**](https://pkgdown.r-lib.org/articles/pkgdown.html).

Además, es necesario añadir al archivo `.Rbuildignore` las siguientes
líneas:

<div class="code-with-filename">

<div class="code-with-filename-file">

<pre><strong>.Rbuildignore</strong></pre>

``` default
^\.github$
^docs$
^_pkgdown\.yml$
^_pkgdown\.yaml$
```

</div>

</div>

## Uso de la plantilla

Esta sección detalla diferentes opciones para generar un sitio
**pkgdown** con el formato definido por esta plantilla. El resultado es
un sitio estático compuesto por archivos HTML, CSS y otros recursos
basados en el paquete de **R** correspondiente.

### Con flujos de trabajo de GitHub Actions

Los dos flujos de trabajo de **GitHub Actions** se pueden ejecutar
manualmente y se activan al enviar etiquetas al repositorio. El flujo de
`gh-pages` también se activa al enviar cambios a las ramas `main` o
`master`.

Los flujos de trabajo son archivos con extensión `.yaml`. El flujo
[rostemplate-docs.yaml](https://github.com/ropenspain/rostemplate/blob/main/inst/yaml/rostemplate-docs.yaml)
crea el sitio **pkgdown** en la carpeta `./docs`, mientras que
[rostemplate-gh-pages.yaml](https://github.com/ropenspain/rostemplate/blob/main/inst/yaml/rostemplate-gh-pages.yaml)
crea el sitio **pkgdown** en la rama `gh-pages`.

Para configurar esta opción, crea la carpeta `.github/workflows` en el
repositorio y copia en ella el flujo de trabajo deseado.

#### Alternativa usando las funciones de rostemplate

También puedes instalar el flujo que prefieras con una de las dos
funciones de **rostemplate**. Ambas crean la carpeta `.github/workflows`
si no existe y copian en ella el archivo del flujo de trabajo. Inclúyelo
en el *commit*.

Las dos funciones actualizan `.Rbuildignore` para excluir archivos y
carpetas de la compilación del paquete. También añaden `*.html`,
`R-version` y `depends.Rds` a `.github/.gitignore`.

``` r
# Instalación vía r-universe
install.packages(
  "rostemplate",
  repos = c("https://ropenspain.r-universe.dev", "https://cloud.r-project.org")
)

# O usando pak.
pak::pak("ropenspain/rostemplate")

# Publicar en la rama gh-pages
rostemplate::ros_actions_pkgdown_branch()

# Publicar en la carpeta docs
rostemplate::ros_actions_pkgdown_docs()
```

Para cambiar cuándo se actualiza el sitio, sustituye el bloque `on` por
uno de los dos ejemplos siguientes. Ambos omiten la ejecución manual y
la activación al enviar etiquetas.

<div class="code-with-filename">

<div class="code-with-filename-file">

<pre><strong>rostemplate-gh-pages.yaml</strong></pre>

``` yaml
# Actualiza el sitio al enviar cambios a main o master.
on:
  push:
    branches:
      - main
      - master
```

``` yaml
# Actualiza el sitio al enviar cambios en _pkgdown.yml.
on:
  push:
    paths:
      - '_pkgdown.yml'
```

</div>

</div>

Consulta la documentación de GitHub sobre los [eventos que activan los
flujos de
trabajo](https://docs.github.com/es/free-pro-team@latest/actions/reference/events-that-trigger-workflows).

### Generación manual con RStudio

El sitio estático se puede generar igualmente desde una sesión local en
**RStudio**. Para ello, es necesario instalar este paquete:

``` r
install.packages(
  "rostemplate",
  repos = c("https://ropenspain.r-universe.dev", "https://cloud.r-project.org")
)
```

Una vez instalado, debes ejecutar este código:

``` r
rostemplate::ros_build()
```

La función `rostemplate::ros_build()` crea o actualiza `.Rbuildignore`
antes de pedirte que confirmes la configuración de `_pkgdown.yml`. Si
confirmas, ejecuta `pkgdown::build_site()` para generar el sitio.

Una vez generado el sitio, es necesario actualizar el repositorio remoto
en **GitHub** mediante un *commit* y un *push*.

## GitHub Pages

Una vez generado el sitio estático y subido al repositorio en
**GitHub**, el último paso es activar el sitio web a través de los
*Settings* del repositorio (*Settings* \> **GitHub Pages**) y
seleccionar el origen deseado (`gh-pages`, `main/docs`, etc.).

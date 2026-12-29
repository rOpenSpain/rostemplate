# Genera tu sitio [pkgdown](https://CRAN.R-project.org/package=pkgdown) de forma local

Esta función envuelve
[`pkgdown::build_site()`](https://pkgdown.r-lib.org/reference/build_site.html).

## Uso

``` r
ros_build(pkg = ".", ...)
```

## Argumentos

- pkg:

  Ruta a la raíz del paquete.

- ...:

  Argumentos adicionales que se pasan a
  [`pkgdown::build_site()`](https://pkgdown.r-lib.org/reference/build_site.html).

## Valor

Devuelve [NULL](https://rdrr.io/r/base/NULL.html) de forma invisible. Se
llama por sus efectos secundarios.

## Detalles

Esta función crea o actualiza `.Rbuildignore` antes de pedirte que
confirmes la configuración de `_pkgdown.yml`. Si confirmas, ejecuta
[`pkgdown::build_site()`](https://pkgdown.r-lib.org/reference/build_site.html).
Por defecto, el sitio se genera en la carpeta `docs`.

A diferencia de
[`ros_actions_pkgdown_branch()`](https://ropenspain.github.io/rostemplate/reference/ros_actions_pkgdown_branch.md),
este proceso se ejecuta de forma local.

## Ver también

[`pkgdown::build_site()`](https://pkgdown.r-lib.org/reference/build_site.html)
para las opciones de generación,
[`ros_actions_pkgdown_docs()`](https://ropenspain.github.io/rostemplate/reference/ros_actions_pkgdown_docs.md)
y
[`ros_actions_pkgdown_branch()`](https://ropenspain.github.io/rostemplate/reference/ros_actions_pkgdown_branch.md)
para generar y publicar el sitio mediante GitHub Actions.

Sitios pkgdown:
[`ros_actions_pkgdown_branch()`](https://ropenspain.github.io/rostemplate/reference/ros_actions_pkgdown_branch.md),
[`ros_actions_pkgdown_docs()`](https://ropenspain.github.io/rostemplate/reference/ros_actions_pkgdown_docs.md)

## Ejemplos

``` r
if (FALSE) { # interactive()
ros_build()
}
```

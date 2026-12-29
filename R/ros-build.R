#' Genera tu sitio \CRANpkg{pkgdown} de forma local
#'
#' Esta función envuelve [pkgdown::build_site()].
#'
#' @details
#' Esta función crea o actualiza `.Rbuildignore` antes de pedirte que confirmes
#' la configuración de `_pkgdown.yml`. Si confirmas, ejecuta
#' [pkgdown::build_site()]. Por defecto, el sitio se genera en la carpeta
#' `docs`.
#'
#' A diferencia de [ros_actions_pkgdown_branch()], este proceso se ejecuta de
#' forma local.
#'
#' @inheritParams ros_actions_pkgdown_docs pkg
#' @param ... Argumentos adicionales que se pasan a [pkgdown::build_site()].
#'
#' @inherit ros_actions_pkgdown_docs return
#'
#' @seealso [pkgdown::build_site()] para las opciones de generación,
#'   [ros_actions_pkgdown_docs()] y [ros_actions_pkgdown_branch()] para generar
#'   y publicar el sitio mediante GitHub Actions.
#'
#' @family pkgdown
#' @encoding UTF-8
#' @export
#'
#' @examplesIf interactive()
#' ros_build()
ros_build <- function(pkg = ".", ...) {
  # Comprueba que .Rbuildignore exista.

  rbuildignore <- file.path(pkg, ".Rbuildignore")
  if (!file.exists(rbuildignore)) {
    file.create(rbuildignore)
  }

  # Añade las rutas de pkgdown a .Rbuildignore.
  usethis::write_union(
    rbuildignore,
    c(
      "^docs$",
      "^_pkgdown\\.yml$",
      "^_pkgdown\\.yaml$",
      "^\\.github$",
      "^pkgdown$"
    )
  )

  sel <- menu(
    c("S\u00ed", "No"),
    title = paste0(
      "\u00bfHas incluido \n\ntemplate:\n  bootstrap: 5\n  package: ",
      "rostemplate\n\nen el archivo _pkgdown.yml?"
    )
  )
  if (sel != 1) {
    cli::cli_abort("Ejecuci\u00f3n detenida.", call = NULL)
  }

  ros_pkgdown_build_site(pkg = pkg, ...)
  invisible()
}

#' Genera el sitio con [pkgdown::build_site()]
#'
#' Permite sustituir la llamada a \CRANpkg{pkgdown} en las pruebas.
#'
#' @inheritParams ros_build
#' @noRd
ros_pkgdown_build_site <- function(pkg = ".", ...) {
  pkgdown::build_site(pkg = pkg, ...) # nocov
}

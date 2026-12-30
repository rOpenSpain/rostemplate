# Viñetas de Quarto

**pkgdown** usa **Quarto** para generar el HTML y luego aplica sus
propios estilos CSS y scripts de JavaScript. **pkgdown** puede tardar en
incorporar las novedades de **Quarto**. Si encuentras algún problema que
no se mencione aquí, [abre una
incidencia](https://github.com/r-lib/pkgdown/issues) para que el equipo
pueda revisarlo.

## Funcionamiento

**pkgdown** convierte la carpeta de artículos en un proyecto de
**Quarto** al añadir temporalmente un archivo `_quarto.yml`. Puedes
crear tu propio archivo para configurar todos los artículos de
**Quarto**. Si la carpeta contiene archivos `.qmd` y `.Rmd`, incluye
este bloque YAML para que **R Markdown** siga procesando los archivos
`.Rmd`.

``` yaml
project:
  render: ['*.qmd']
```

### GitHub Actions

La acción `setup-r-dependencies` instala **Quarto**
[automáticamente](https://github.com/r-lib/actions/tree/v2-branch/setup-r-dependencies#usage)
en **GitHub Actions** si el repositorio contiene algún archivo `.qmd`.
Consulta el parámetro `install-quarto` para obtener más información.

## Limitaciones

- Los recuadros de `test/quarto-features.qmd` usan HTML explícito para
  comprobar los estilos de la plantilla. No prueban la conversión de
  recuadros nativos de **Quarto**.

- **pkgdown** espera que uses el [formato de viñeta de
  **Quarto**](https://quarto-dev.github.io/quarto-r/articles/hello.html)
  o un formato HTML con
  [`minimal: true`](https://quarto.org/docs/output-formats/html-basics.html#minimal-html).
  Solo se admiten viñetas HTML.

- Para cambiar los colores de los diagramas de **Mermaid**, usa CSS
  propio en lugar de los temas de **Mermaid** de **Quarto**. Consulta la
  [documentación de
  **Quarto**](https://quarto.org/docs/authoring/diagrams.html#customizing-mermaid).

- **pkgdown** transmite el valor de `lang` a **Quarto**, aunque los
  idiomas disponibles no coinciden del todo. Para añadir tus propias
  traducciones, consulta la [documentación de
  **Quarto**](https://quarto.org/docs/authoring/language.html).

## Funciones compatibles

Los siguientes ejemplos permiten comprobar varias funciones de
**Quarto**.

### Formato en línea

- VERSALITAS

- Esta es una referencia a una nota al pie.[^1]

### Código

``` r

1 + 1
#> [1] 2
2 + 2
#> [1] 4

plot(1:3)
```

![Diagrama de dispersión de los valores del 1 al 3 frente a su índice.
Ambos ejes van de 1 a 3. Los puntos forman una diagonal
ascendente.](test-quarto_files/figure-html/unnamed-chunk-1-1.png)

### Figuras

![Boceto en blanco y negro de un cachorro de pitbull sentado de frente,
con la cabeza inclinada, las orejas caídas y los ojos
grandes.](pitbull.jpg)

\(a\) Boceto de un cachorro de pitbull

![Boceto en blanco y negro de un cachorro de shar pei sentado de frente,
con pliegues profundos en la frente, las mejillas, el pecho y las
patas.](shar-pei.jpg)

\(b\) Boceto de un cachorro de shar pei

Figura 1: Dos cachorros

### Ecuaciones

\frac{\partial \mathrm C}{ \partial \mathrm t } + \frac{1}{2}\sigma^{2}
\mathrm S^{2} \frac{\partial^{2} \mathrm C}{\partial \mathrm S^2} +
\mathrm r \mathrm S \frac{\partial \mathrm C}{\partial \mathrm S}\\ =
\mathrm r \mathrm C \tag{1}

### Referencias cruzadas

En la [Figura 1](#fig-puppies) puedes ver dos cachorros.

El modelo de Black-Scholes ([Ecuación 1](#eq-black-scholes)) describe el
comportamiento de los derivados financieros, en particular de las
opciones.

## Lista de comprobación

Anotaciones de código

Grupos de pestañas

Citas

Listas de tareas

Figuras

Ecuaciones

Referencias cruzadas

Notas al pie

Estilos de recuadros en HTML

[^1]: Esta es la nota al pie.

# Presentación de resultados

Esta viñeta muestra cómo presenta **pkgdown** distintos tipos de
resultados.

## Notas al pie

Este párrafo muestra una referencia a una nota al pie.[^1]

## Figuras

``` r

plot(1:10)
```

![Diagrama de dispersión de los valores del 1 al 10 frente a su índice.
Ambos ejes van de 1 a 10. Los puntos forman una diagonal
ascendente.](rendering_files/figure-html/unnamed-chunk-2-1.png)

## Archivos externos

``` r

x <- readLines("test.txt")
x
#> [1] "a" "b" "c" "d"
```

![Primer plano de lonchas de beicon crudo con franjas de carne y
grasa.](bacon.jpg)

Primer plano de lonchas de beicon crudo con franjas de carne y grasa.

## Etiqueta `details`

Este texto solo aparece al desplegar el bloque.

Varios párrafos

Primer párrafo.

Segundo párrafo.

Código de R

``` r

1 + 2
#> [1] 3
```

## Tablas

| col 1 | col 2 | col 3 | col 4 |
|:---|:---|:--:|:--:|
| Brillo | Brillo total, reflectancia total, intensidad espectral | y = x^2 | prueba |

## Fórmulas

f(x) = \dfrac{1}{\sqrt{2\pi\sigma^2}} e^{-\frac{(x-\mu^2)}{2\sigma^2}}

Ecuaciones en línea: y=x^2.

## Búsqueda

La búsqueda debería resaltar este texto.

Este texto también.

## Botones

Principal

Secundario

Éxito

Peligro

Advertencia

Información

Claro

Oscuro

## Código

### Ancho de línea

``` r

positions <- seq_len(getOption("width"))
marks <- rep("-", length(positions))
marks[positions %% 5 == 0] <- "+"
marks[positions %% 10 == 0] <- (positions[positions %% 10 == 0] %/% 10) %% 10
cat(marks, "\n", sep = "")
#> ----+----1----+----2----+----3----+----4----+----5----+----6----+----7----+----8
cat(positions %% 10, "\n", sep = "")
#> 12345678901234567890123456789012345678901234567890123456789012345678901234567890

cat(rep("x ", 100), sep = "")
#> x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x x
cat(rep("xy", 100), sep = "")
#> xyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxyxy
```

### Código con resaltado

Código válido de **R** en `\preformatted{}`:

    mean(a + 1)

Código de **R** en un bloque `R`:

``` r

mean(a + 1)
```

Código de **R** en un bloque `r`:

``` r

mean(a + 1)
```

YAML

``` yaml
yaml: [a, 1]
```

### Código sin resaltado

Código de otro lenguaje en `\preformatted{}`:

    yaml: [a, b, c]

### Bloques `pre`

Prueba de los márgenes y los botones de copia en pantallas pequeñas.

``` r

txt <- "Sin contenedor. Comprueba el botón de copia."
```

Dentro de un elemento `<section>` (por ejemplo, `section > div > pre`).

``` r

txt <- "Dentro de section"
```

> Esta cita contiene suficiente texto para comprobar si el ancho del
> bloque de código coincide con el del párrafo.
>
> ``` r
>
> txt <- "Dentro de blockquote. Se conservan los márgenes."
> ```
>
> Continuación…

- Este elemento de la lista contiene suficiente texto para comprobar si
  el ancho del bloque de código coincide con el del párrafo.

  ``` r

  txt <- "Dentro de li. Se conservan los márgenes."
  ```

- Otro elemento.

  1.  Lista anidada.

  2.  Elemento de segundo nivel con suficiente texto para comprobar el
      ancho del bloque de código y su alineación con el párrafo.

      ``` r

      txt <- "Dentro de li. Se conservan los márgenes."
      ```

  3.  Continuación de la lista anidada.

Bloque `<pre>` dentro de un elemento `<details>`.

``` r

txt <- "Dentro de details"
```

### Resultados de consola con estilos

``` r

cat(cli::col_red("Texto en rojo"), "\n")
#> Texto en rojo
cat(cli::col_blue("Texto en azul\n"), "\n")
#> Texto en azul
#> 

message(cli::col_green("Texto en verde"))
#> Texto en verde

warning(cli::style_bold("Texto en negrita"))
#> Warning: Texto en negrita
```

Un poco de texto.

``` r

stop(cli::style_italic("Texto en cursiva"), call. = FALSE)
#> Error:
#> ! Texto en cursiva
```

Algo más de texto.

## Citas textuales

> Ejemplo de cita de una sola línea.

> Una cita en bloque con pie de **Bootstrap** 5.

Alguien famoso en Título de la fuente

Sin sangría  
 Sangría de un espacio  
  Sangría de dos espacios  
   Sangría de tres espacios

## Sección sin numerar

Esta sección debería mostrarse sin numeración.

## Grupos de pestañas

### Pestañas con botones redondeados

- Pestaña 1
- Pestaña 2

Contenido de la pestaña.

``` r

1 + 1
```

El siguiente encabezado debería decir «Genial».

##### Genial

Más contenido de la pestaña.

Más contenido de la pestaña.

### Pestañas sin botones redondeados

- Pestaña 1
- Pestaña 2

Más contenido de la pestaña.

``` r

plot(1:42)
```

![Diagrama de dispersión de los valores del 1 al 42 frente a su índice.
Ambos ejes van de 1 a 42. Los puntos forman una diagonal
ascendente.](rendering_files/figure-html/unnamed-chunk-8-1.png)

Esta pestaña debería estar activa.

### Pestañas con transición gradual

- Inglés
- Francés
- Alemán

Hello!

Bonjour!

Guten Tag.

## Encabezados anidados

### Encabezado de nivel 3

#### Encabezado de nivel 4

##### Encabezado de nivel 5

## Palabras muy largas

En el móvil, esta palabra debería dividirse en varias líneas para evitar
el desplazamiento horizontal.

Ggggggggggggaaaaaaaaaaaaaaatttttttttttttoooooooooosssssssssss

[^1]: Ejemplo de **nota al pie**.

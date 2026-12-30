# Ejemplo de ggplot2

Ejemplo de un gráfico creado con **ggplot2**.

``` r

library(ggplot2)

# Cuenta las filas o suma los pesos.
g <- ggplot(mpg, aes(class))
# Número de vehículos de cada clase.
g + geom_bar()
```

![Gráfico de barras del conjunto de datos mpg. El eje horizontal indica
la clase de vehículo y el vertical, el número de vehículos. Los SUV son
los más frecuentes, con 62 vehículos, y los biplazas, los menos
frecuentes, con 5. ](ggplot2_files/figure-html/setup-1.png)

Número de vehículos por clase.

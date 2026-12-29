# Ejemplo de leaflet

``` r

library(leaflet)

data(quakes)
outline <- quakes[chull(quakes$long, quakes$lat), ]

leaflet(quakes, elementId = "example-leaflet") |>
  # Capas base
  addTiles(group = "OSM (predeterminada)") |>
  addProviderTiles(providers$Esri.WorldImagery, group = "World Imagery (satélite)") |>
  # Capas superpuestas
  addCircles(
    ~long,
    ~lat,
    ~ 10^mag / 5,
    stroke = FALSE,
    group = "Terremotos",
    fillColor = "tomato"
  ) |>
  addPolygons(
    data = outline,
    lng = ~long,
    lat = ~lat,
    fill = FALSE,
    weight = 2,
    color = "#FFFFCC",
    group = "Contorno"
  ) |>
  addMarkers(~long, ~lat, popup = ~ as.character(mag), label = ~ as.character(mag), group = "Marcadores") |>
  # Control de capas
  addLayersControl(
    baseGroups = c(
      "OSM (predeterminada)",
      "World Imagery (satélite)"
    ),
    overlayGroups = c("Terremotos", "Contorno", "Marcadores"),
    options = layersControlOptions(collapsed = FALSE)
  )
```

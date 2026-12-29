# Prueba de resaltado de sintaxis

Así resalta **pkgdown** la sintaxis del código de **R**.

``` r

library("knitr")
library("rmarkdown")


library(sf)
library(jsonlite)
library(rnaturalearth)
library(dplyr)


df <- fromJSON("https://raw.githubusercontent.com/dieghernan/Country-Codes-and-International-Organizations/master/outputs/Countrycodesfull.json")
# Identifica la sigla de la Commonwealth.
orgsdb <- read.csv("https://raw.githubusercontent.com/dieghernan/Country-Codes-and-International-Organizations/master/outputs/CountrycodesOrgs.csv") |>
  distinct(org_id, org_name)

kable(
  orgsdb[grep("Common", orgsdb$org_name, fixed = TRUE), ],
  format = "markdown"
)


ISO_memcol <- function(df,
                       orgtosearch) {
  ind <- match(orgtosearch, unlist(df[1, "org_id"]))
  or <- lapply(seq_length(nrow(df)), function(x) {
    unlist(df[x, "org_member"])[ind]
  })
  or <- data.frame(matrix(unlist(or)), stringsAsFactors = FALSE)
  names(or) <- orgtosearch
  df2 <- as.data.frame(cbind(df, or, stringsAsFactors = FALSE))
  return(df2)
}
df_org <- ISO_memcol(df, "C")


df_org |>
  count(C) |>
  kable(format = "markdown")

df_org |>
  filter(!is.na(C)) |>
  select(
    ISO_3166_3,
    NAME.EN,
    C
  ) |>
  head() |>
  kable(format = "markdown")


testmap <- ne_countries(50,
  "countries",
  returnclass = "sf"
) |>
  select(ISO_3166_3 = adm0_a3) |>
  full_join(df_org)

# Añade también los países pequeños.
tiny <- ne_countries(50,
  "tiny_countries",
  returnclass = "sf"
) |>
  select(ISO_3166_3 = adm0_a3) |>
  full_join(df_org)

# Identifica los territorios dependientes.
ISOCommon <- df_org |>
  filter(!is.na(C)) |>
  select(
    ISO_3166_3.sov = ISO_3166_3,
    C_sov = C
  )
tiny <- left_join(tiny, ISOCommon)
tiny$C <- coalesce(tiny$C, tiny$C_sov)


# Aplica la proyección al mapa.
testmap_rob <- st_transform(testmap, "+proj=robin")
tiny_rob <- st_transform(tiny, "+proj=robin")

# Calcula el rectángulo envolvente.
bbox <- st_linestring(rbind(
  c(-180, 90),
  c(180, 90),
  c(180, -90),
  c(-180, -90),
  c(-180, 90)
)) |>
  st_segmentize(5) |>
  st_cast("POLYGON") |>
  st_sfc(crs = 4326) |>
  st_transform(crs = "+proj=robin")

# Dibuja el mapa.
par(mar = c(0, 0, 0, 0), bg = NA)
plot(bbox,
  col = "#FFFFFF",
  border = "#AAAAAA",
  lwd = 1.5
)
plot(
  st_geometry(testmap_rob),
  col = "#B9B9B9",
  border = "#FFFFFF",
  lwd = 0.1,
  add = TRUE
)

testmap_c_rob <- testmap_rob |>
  filter(!is.na(C))

plot(
  st_geometry(testmap_c_rob),
  col = "#346733",
  border = "#FFFFFF",
  lwd = 0.1,
  add = TRUE
)

# Añade todos los países pequeños.
plot(
  st_geometry(tiny_rob),
  col = "#000000",
  bg = "#B9B9B9",
  add = TRUE,
  pch = 21
)
# Añade los territorios pequeños dependientes.
tiny_dependent_rob <- tiny_rob |>
  filter(!is.na(C)) |>
  filter(!is.na(ISO_3166_3.sov))

plot(
  st_geometry(tiny_dependent_rob),
  bg = "#C6DEBD",
  col = "#000000",
  pch = 21,
  add = TRUE
)
# Añade los países pequeños independientes.
tiny_independent_rob <- tiny_rob |>
  filter(!is.na(C)) |>
  filter(is.na(ISO_3166_3.sov))

plot(
  st_geometry(tiny_independent_rob),
  bg = "#346733",
  col = "#000000",
  pch = 21,
  add = TRUE
)
plot(bbox,
  col = NA,
  border = "#AAAAAA",
  lwd = 1.5,
  add = TRUE
)
```

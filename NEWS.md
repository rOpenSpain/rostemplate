# rostemplate (versión de desarrollo)

- El artículo de descargas usa el catálogo de rOpenSpain y separa las estadísticas de paquetes activos del historial de archivados. Los períodos son seguros a final de mes y dejan un margen de actualización. Los archivados quedan fuera de los totales y los badges principales. Los datos remotos se guardan en caché con avisos explícitos cuando se reutilizan, y la tabla de Posit muestra metadatos en lugar de recuentos de descargas sin verificar.
- Los metadatos y los roles de autor tienen contraste suficiente en ambos modos. Los enlaces del contenido y del pie de página permanecen subrayados, el foco de teclado es visible y se mejora el contraste de **diffviewer** (#38).
- Los bloques de código contienen las líneas largas y conservan los colores de los tokens enlazados. El diseño móvil unifica el espaciado del código y mantiene los controles de navegación en una fila sin desbordar la barra lateral (#38).
- El elemento activo de la barra de navegación usa el fondo violeta y la franja superior oscura del sitio de rOpenSpain.
- Los mensajes dirigidos al usuario usan **cli** y se han revisado y traducido al español.
- Nuevo modo oscuro.
- `ros_actions_check_cron()`, `ros_actions_pkgdown_branch()` y `ros_actions_pkgdown_docs()` corrigen la instalación de flujos de trabajo.
- `ros_build()` respeta el argumento `pkg`.
- `ros_metro_madrid_pal()` añade una nueva paleta de colores.

# rostemplate 0.2.0

**Importante:** la configuración mínima en `_pkgdown.yml` ha de ser:

``` yaml
template:
  bootstrap: 5
  package: rostemplate
```

Otros cambios:

- Adaptación a **Bootstrap** 5 con la nueva versión de **pkgdown**.
- Añade paletas de colores.
- Documentación en español.

# rostemplate 0.0.4

- Actualiza el logo y los favicons, creados con **hexSticker**.
- Actualiza los flujos de trabajo de **GitHub Actions**.
- Renombra las funciones principales.
- Usa el paquete **testthat**.

# rostemplate 0.0.3

- Añade `ros_badge_ropenspain()`:
  [![rOS-badge](https://ropenspain.github.io/rostemplate/reference/figures/ropenspain-badge.svg)](https://ropenspain.es/)

# rostemplate 0.0.2

- Traslada el paquete a [**rOpenSpain**](https://github.com/rOpenSpain/rostemplate).

# rostemplate 0.0.1

- Primera versión estable.

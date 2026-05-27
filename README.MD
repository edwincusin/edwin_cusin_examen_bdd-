# LINK DEL VIDEO: https://institutomovilis-my.sharepoint.com/personal/eg_cusin_movilis_edu_ec/_layouts/15/stream.aspx?id=%2Fpersonal%2Feg%5Fcusin%5Fmovilis%5Fedu%5Fec%2FDocuments%2FVIDEOSMOVILIS%2FPARTE2%2Emp4&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&ga=1&referrer=StreamWebApp%2EWeb&referrerScenario=AddressBarCopied%2Eview%2E8bc803cb%2D060f%2D4dd0%2Db2a8%2D8c17aacff65e


# Modificaciones Realizadas

## Archivos Modificados

### 1. Base de Datos
Se modificó la tabla `vuelos` para agregar la nueva columna `destino`.

### 2. Entidad Java (`Vuelo.java`)
Se añadió el atributo:

```java
@Column(name = "destino", length = 100)
private String destino;

# #adicional los get y set de cada uno,

## y en los endpoits de los json agreagr el campo destino al insertar y al modificar.

SE GUARDA EN LA VERSION 2 DE LA COLECCION DE JSON
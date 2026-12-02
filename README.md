# aptologia (Lua)

Catálogo de los **datos abiertos de vivienda en Colombia** de [Aptología](https://www.aptologia.com/datos) (CC BY 4.0) y un parser CSV sin dependencias. Cada dataset trae la URL exacta de su página y de cada CSV en aptologia.com.

```lua
local ap = require("aptologia")
local d = ap.get("indice-arriendo")
print(d.url)                         -- https://www.aptologia.com/indice-arriendo
print(ap.csv_url(d.slug, d.files[1].name))
local rows = ap.parse_csv(csv_text)  -- texto descargado de esa URL
print(ap.cite(d.slug))
```

API: `datasets()`, `get(slug)`, `search(q)`, `csv_url(slug, archivo)`, `cite(slug)`, `parse_csv(texto)`.

Código MIT; datos CC BY 4.0 («Fuente: Aptología» con enlace a la página del dataset). Metodología: <https://www.aptologia.com/datos/metodologia>.

## Datasets

| Dataset | slug | CSV |
|---|---|---|
| [Índice Aptología de arriendo](https://www.aptologia.com/indice-arriendo) | `indice-arriendo` | 46 |
| [Rankings de barrios](https://www.aptologia.com/rankings-barrios) | `rankings-barrios` | 280 |
| [Precio justo: venta por m² por barrio](https://www.aptologia.com/cuanto-cobrar-de-arriendo) | `precio-justo` | 43 |
| [Arriendo con mascotas](https://www.aptologia.com/estudios/temas/prima-mascotas) | `tema-prima-mascotas` | 25 |
| [Arriendo amoblado](https://www.aptologia.com/estudios/temas/prima-amoblado) | `tema-prima-amoblado` | 28 |
| [Arriendo con parqueadero](https://www.aptologia.com/estudios/temas/prima-parqueadero) | `tema-prima-parqueadero` | 19 |
| [Arriendo en piso alto](https://www.aptologia.com/estudios/temas/prima-piso-alto) | `tema-prima-piso-alto` | 21 |
| [Arriendo con balcón](https://www.aptologia.com/estudios/temas/prima-balcon) | `tema-prima-balcon` | 43 |
| [Arriendo directo con el dueño](https://www.aptologia.com/estudios/temas/dueno-directo) | `tema-dueno-directo` | 9 |
| [Cuota de administración](https://www.aptologia.com/estudios/temas/administracion) | `tema-administracion` | 32 |
| [Arriendo por m² según tamaño](https://www.aptologia.com/estudios/temas/arriendo-m2-tamano) | `tema-arriendo-m2-tamano` | 50 |
| [Bajas de precio en arriendo](https://www.aptologia.com/estudios/temas/bajas-precio-arriendo) | `tema-bajas-precio-arriendo` | 29 |
| [Bajas de precio en venta](https://www.aptologia.com/estudios/temas/bajas-precio-venta) | `tema-bajas-precio-venta` | 42 |
| [Cuánto ganar para arrendar](https://www.aptologia.com/estudios/temas/ingreso-para-arrendar) | `tema-ingreso-para-arrendar` | 75 |
| [Apartaestudio frente a apartamento](https://www.aptologia.com/estudios/temas/apartaestudio-vs-apartamento) | `tema-apartaestudio-vs-apartamento` | 25 |
| [Precio de venta por m² según antigüedad](https://www.aptologia.com/estudios/temas/venta-m2-antiguedad) | `tema-venta-m2-antiguedad` | 24 |
| [Brecha de asequibilidad](https://www.aptologia.com/estudios/temas/brecha-asequibilidad) | `tema-brecha-asequibilidad` | 5 |
| [Oferta frente a demanda](https://www.aptologia.com/estudios/temas/oferta-vs-demanda) | `tema-oferta-vs-demanda` | 5 |
| [Valor del suelo (catastro)](https://www.aptologia.com/estudios/catastro/valor-suelo-m2/colombia) | `catastro-suelo` | 4 |
| [Avalúo catastral (catastro)](https://www.aptologia.com/estudios/catastro/avaluo-mediano/bogota) | `catastro-avaluo` | 5 |
| [Altura de las construcciones (catastro)](https://www.aptologia.com/estudios/catastro/pisos-ponderados/bogota) | `catastro-altura` | 7 |
| [Predios y construcciones (catastro)](https://www.aptologia.com/estudios/catastro/predios/colombia) | `catastro-predios` | 5 |
| [Vivienda y densidad (catastro)](https://www.aptologia.com/estudios/catastro/pct-propiedad-horizontal/bogota) | `catastro-vivienda` | 2 |
| [Antigüedad y construcción nueva (catastro)](https://www.aptologia.com/estudios/catastro/pct-construido-desde-2015/bogota) | `catastro-antiguedad` | 4 |
| [Usos del suelo (catastro)](https://www.aptologia.com/estudios/catastro/pct-predios-residenciales/colombia) | `catastro-usos` | 3 |
| [Estrato (catastro)](https://www.aptologia.com/estudios/catastro/pct-predios-estrato-1/bogota) | `catastro-estrato` | 6 |
| [Construcción informal (catastro)](https://www.aptologia.com/estudios/catastro/pct-construcciones-informales/colombia) | `catastro-informalidad` | 3 |
| [Arriendo frente al catastro (catastro)](https://www.aptologia.com/estudios/catastro/arriendo-mediano/colombia) | `catastro-mercado` | 8 |
| [Precio de venta frente al catastro (catastro)](https://www.aptologia.com/estudios/catastro/precio-venta-m2/colombia) | `catastro-venta` | 5 |
| [Ficha completa del catastro de Bogotá](https://www.aptologia.com/estudios/catastro/datos/bogota) | `catastro-ficha-bogota` | 1 |
| [Ficha completa del catastro de Medellín](https://www.aptologia.com/estudios/catastro/datos/medellin) | `catastro-ficha-medellin` | 1 |
| [Los 20 barrios con los edificios más nuevos de Bogotá](https://www.aptologia.com/estudios/catastro/informe/barrios-con-los-edificios-mas-nuevos-de-bogota-2026) | `informe-barrios-con-los-edificios-mas-nuevos-de-bogota-2026` | 1 |
| [Los 20 barrios más antiguos de Bogotá: dónde se construyó antes de 1970](https://www.aptologia.com/estudios/catastro/informe/barrios-mas-antiguos-de-bogota-2026) | `informe-barrios-mas-antiguos-de-bogota-2026` | 1 |
| [Dónde se construye más en Bogotá: los 20 barrios con más predios nuevos desde 2015](https://www.aptologia.com/estudios/catastro/informe/donde-se-construye-mas-en-bogota-2026) | `informe-donde-se-construye-mas-en-bogota-2026` | 1 |
| [Cuánto se construye cada año en Bogotá (1990-2025)](https://www.aptologia.com/estudios/catastro/informe/cuanto-se-construye-cada-ano-en-bogota-2026) | `informe-cuanto-se-construye-cada-ano-en-bogota-2026` | 1 |
| [Los 20 municipios con el metro cuadrado de suelo más caro de Colombia](https://www.aptologia.com/estudios/catastro/informe/municipios-con-el-suelo-mas-caro-de-colombia-2026) | `informe-municipios-con-el-suelo-mas-caro-de-colombia-2026` | 1 |
| [Los 20 municipios de Colombia con más edificios de 10 pisos o más](https://www.aptologia.com/estudios/catastro/informe/municipios-con-mas-edificios-altos-de-colombia-2026) | `informe-municipios-con-mas-edificios-altos-de-colombia-2026` | 1 |
| [Los 20 barrios más densos de Bogotá: viviendas por hectárea](https://www.aptologia.com/estudios/catastro/informe/barrios-mas-densos-de-bogota-2026) | `informe-barrios-mas-densos-de-bogota-2026` | 1 |
| [Los 20 barrios más densos de Medellín: viviendas por hectárea](https://www.aptologia.com/estudios/catastro/informe/barrios-mas-densos-de-medellin-2026) | `informe-barrios-mas-densos-de-medellin-2026` | 1 |
| [Los 20 barrios con el suelo más caro de Medellín](https://www.aptologia.com/estudios/catastro/informe/barrios-con-el-suelo-mas-caro-de-medellin-2026) | `informe-barrios-con-el-suelo-mas-caro-de-medellin-2026` | 1 |
| [Los 20 barrios de Bogotá donde se pide más sobre el avalúo catastral](https://www.aptologia.com/estudios/catastro/informe/barrios-de-bogota-donde-se-pide-mas-sobre-el-avaluo-2026) | `informe-barrios-de-bogota-donde-se-pide-mas-sobre-el-avaluo-2026` | 1 |
| [Los 20 municipios de Colombia con más construcción informal](https://www.aptologia.com/estudios/catastro/informe/municipios-con-mas-construccion-informal-2026) | `informe-municipios-con-mas-construccion-informal-2026` | 1 |
| [Precios del arriendo por barrio](https://www.aptologia.com/precios-de-arriendo/bogota) | `precios-arriendo` | 4 |
| [Avisos de arriendo repetidos entre portales inmobiliarios en Colombia](https://www.aptologia.com/estudios/avisos-repetidos) | `estudio-avisos-repetidos` | 2 |
| [Mismo barrio, mismas alcobas, otro precio: dispersión del arriendo en Colombia](https://www.aptologia.com/estudios/mismo-barrio-otro-precio) | `estudio-mismo-barrio-otro-precio` | 1 |
| [Precio del arriendo por estrato socioeconómico en Colombia](https://www.aptologia.com/estudios/precio-por-estrato) | `estudio-precio-por-estrato` | 1 |
| [Precios redondos en los arriendos de Colombia](https://www.aptologia.com/estudios/precios-redondos) | `estudio-precios-redondos` | 2 |
| [Rotación semanal de los avisos de arriendo en Colombia](https://www.aptologia.com/estudios/rotacion-semanal) | `estudio-rotacion-semanal` | 2 |
| [Avisos de arriendo sin teléfono de contacto en Colombia](https://www.aptologia.com/estudios/sin-telefono) | `estudio-sin-telefono` | 1 |
| [Barrios más baratos y más caros para arrendar apartamento en Colombia, por ciudad](https://www.aptologia.com/estudios/barrios-baratos-caros) | `estudio-barrios-baratos-caros` | 2 |
| [Rentabilidad bruta del arriendo por barrio en Colombia: arriendo pedido frente a precio de venta pedido](https://www.aptologia.com/estudios/rentabilidad-por-barrio) | `estudio-rentabilidad-por-barrio` | 2 |
| [¿Qué apartamento se arrienda con $1, $1,5, $2 o $3 millones en cada ciudad de Colombia?](https://www.aptologia.com/estudios/presupuesto) | `estudio-presupuesto` | 4 |
| [Cuánto cuesta cada alcoba de más en el arriendo de apartamentos en Colombia](https://www.aptologia.com/estudios/costo-alcoba-adicional) | `estudio-costo-alcoba-adicional` | 3 |
| [Arrendar en la ciudad o en el municipio vecino: Bogotá frente a Chía, Soacha, Mosquera y Madrid, y Medellín frente a Rionegro](https://www.aptologia.com/estudios/ciudad-vs-municipio-vecino) | `estudio-ciudad-vs-municipio-vecino` | 1 |

Contacto: mauro@aptologia.com

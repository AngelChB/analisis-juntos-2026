# Análisis de transferencias del Programa JUNTOS 2026

Proyecto personal para practicar análisis de datos. Usé SQL Server para revisar y consultar los datos, y Power BI para armar un tablero con los resultados.

## Datos

- Fuente: Plataforma Nacional de Datos Abiertos del Perú, "Resumen de Hogares afiliados y abonados por ubigeo 2026".
- Publicado por: Programa JUNTOS.
- Licencia: Open Data Commons Attribution License (ODC-BY), que permite usar los datos citando la fuente.
- Cada fila es un distrito en un bimestre (2026-1 a 2026-5). En total son 9 416 filas, de unos 1 883 distritos y 25 departamentos.
- Columnas principales: BIMESTRE, UBIGEO, DEPARTAMENTO, PROVINCIA, DISTRITO, AFILIADOS, ABONADOS, MIEMBROS_OBJ y TRANSFERENCIA (en soles).

Los datos están en este repositorio en formato CSV. Los convertí desde el Excel que descargué del portal, sin cambiar su contenido.

## Qué quise saber

1. ¿Los datos están limpios?
2. ¿Cuánto dinero se transfirió y cómo cambió entre bimestres?
3. ¿Qué departamentos y distritos recibieron más?
4. ¿Qué porcentaje de los hogares afiliados recibió el abono en cada departamento?

## Cómo lo hice

1. Importé los datos a SQL Server (base `analisis_juntos`, tabla `juntos`).
2. Revisé la calidad de los datos con consultas.
3. Hice las consultas para responder las preguntas. Están en [`consultas_juntos.sql`](consultas_juntos.sql).
4. Conecté Power BI a la base de datos y armé el tablero.

## Resultados

- En los 5 bimestres se transfirieron unos 747.7 millones de soles.
- Los hogares afiliados bajaron 3.9 % (de 815 682 a 783 935) y el dinero transferido bajó 2.6 % (de 148.5 a 144.6 millones). El bimestre con más dinero fue 2026-2, con 153.2 millones.
- Cajamarca, Piura y La Libertad juntos reciben cerca de un tercio del total (32 %).
- Cajamarca tiene el mayor porcentaje de abonados (97.9 %) y Madre de Dios el menor (87.6 %).
- El distrito con más dinero es Tambo Grande (Piura), con 8.03 millones.

## Tablero

![Tablero general](dashboard.png)

Con el filtro de departamento, por ejemplo Piura:

![Tablero filtrado por Piura](dashboard-filtro-piura.png)

## Calidad de los datos

- Revisé los datos y no encontré valores vacíos, duplicados ni negativos.
- En 420 filas (4.5 %) hay más abonados que afiliados.

## Herramientas

SQL Server 2019, SQL Server Management Studio y Power BI Desktop.

## Fuente

Datos del Programa JUNTOS, publicados en la [Plataforma Nacional de Datos Abiertos del Perú](https://www.datosabiertos.gob.pe/dataset/resumen-de-hogares-afiliados-y-abonados-por-ubigeo-2026-programa-juntos), bajo licencia [ODC-BY](https://opendatacommons.org/licenses/by/1-0/).

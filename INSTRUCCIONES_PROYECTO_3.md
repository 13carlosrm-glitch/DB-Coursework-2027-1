# Proyecto del tercer parcial de Bases de Datos

Bases de Datos · IPN–ESCOM · ISC e IIA · Semestre 2027-1

**Objetivo.** Integren en un solo Pull Request el trabajo de los tres parciales. En cada parcial incluyan la evidencia de los dos proyectos del equipo, su idea original y el almacén asignado de sismos, consumo de agua de la Ciudad de México u obra pública municipal.

**Organización.** Usen el README de su equipo como portada del portafolio. Organicen las evidencias por parcial y enlacen las fichas de ambos proyectos. Identifiquen al grupo, al equipo y las aportaciones de sus integrantes.

## Primer parcial. Diseño y lectura de partida

- **Proyecto propio. Idea y modelos.** Expliquen el problema, a quién le sirve el sistema y su alcance. Incluyan el modelo entidad-relación (ER) y el modelo entidad-relación extendido (EER) elaborados en las prácticas.
- **Proyecto propio. Conversión al modelo relacional.** Corrijan el modelo relacional y comprueben que cada elemento de su EER está representado. Identifiquen, según su caso, las tablas, columnas, claves y restricciones que preservan entidades fuertes y débiles, relaciones, cardinalidades y atributos. Para cada generalización o especialización indiquen cómo representan el supertipo y los subtipos, si la jerarquía es total o parcial y disjunta o solapada, y dónde se garantiza cada regla. Incluyan el esquema y el DDL correspondiente.
- **Proyecto propio. Landing page.** Enlacen la portada publicada que presentaron en el primer parcial. Debe identificar el proyecto y el problema, y dar acceso a los diagramas legibles y al repositorio. Retomen las prácticas 2, 3 y 3.1.
- **Proyecto asignado. Repositorio y lectura.** Descarguen o clonen el repositorio del almacén asignado y lean el artículo original. Enlacen la versión que revisaron y resuman qué problema aborda y con qué datos.

## Segundo parcial. Aplicación conectada y artículo actualizado

- **Proyecto propio. Aplicación web con base de datos.** Conecten la landing page con el backend o la API y el SGBD. Desde fuera de su red local abran la URL pública, envíen un registro de prueba y verifiquen que se guardó con un SELECT por la misma clave. Incluyan la URL y la evidencia del registro y de la consulta.
- **Proyecto propio. Diagrama de arquitectura.** Dibujen el despliegue que realmente usaron y el recorrido navegador → sitio web → backend o API → SGBD. Identifiquen dónde corre cada componente, las tecnologías y versiones (por ejemplo, PHP, Python y el SGBD), los contenedores si los usan y el componente por el que ingresa el tráfico de Internet. Según su montaje, indiquen el dominio y DNS, el túnel (por ejemplo, Cloudflare Tunnel o ngrok), el alojamiento web o el reenvío de puertos que da acceso a la aplicación. El SGBD puede permanecer en la red privada.
- **Proyecto asignado. Artículo actualizado.** Usen el manuscrito actualizado de su tema y la versión de código y datos asociada. Citen esa versión y expliquen qué cambió respecto a la lectura original.
- **Proyecto asignado. Álgebra relacional y normalización.** Retomen las Prácticas 6, 7 y 8. Para las tres consultas indiquen la pregunta, la expresión de álgebra relacional, el árbol de operadores, el SQL equivalente y el resultado obtenido en el almacén actualizado. Comprueben en RelaX las expresiones que admita. Documenten las formas normales de las dimensiones, las dependencias que conservaron y la razón de cualquier desnormalización del diseño dimensional.
- **Proyecto asignado. Propuestas de mejora.** Recuperen las mejoras que propusieron a partir del manuscrito y del sistema actualizado. Para cada una expliquen la limitación, el cambio planteado y la prueba con la que se comprobará.

Manuscritos actualizados: [Sismos · manuscrito R3](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/main/paper/manuscript/out/Seismic_CG_manuscript_R3.pdf) · [Agua · manuscrito v3 con grafo](https://github.com/gabrielhuav/Data_Warehouse_IJCOPI/blob/main/paper/ijcopi/dw_agua_IJCOPI_v3_grafo.docx) · [Obra pública · manuscrito extendido](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/blob/main/paper/ijcopi/Paper37_IJCOPI_v1_extendida.docx).

## Tercer parcial. Sistema final y mejoras implementadas

- **Proyecto propio. Entrega terminada.** Publiquen la versión final del sistema y comprueben desde Internet su operación principal con la base de datos. Conserven evidencias de los dos parciales anteriores y actualicen el esquema, los scripts y el diagrama de arquitectura si cambió el despliegue. Indiquen cómo reproducir la versión entregada.
- **Proyecto asignado. Mejoras implementadas.** Implementen las mejoras que propusieron en el segundo parcial sobre el almacén actualizado. Para cada mejora indiquen dónde está el cambio y cómo se ejecuta, enlacen el commit o la etiqueta y muestren evidencia comparable del antes y del después.

## Video de demostración

Expliquen el trabajo completo de ambos proyectos y muestren su funcionamiento. Pueden grabar un solo video o dos. Procuren dedicar como máximo 15 minutos a cada proyecto. Si usan un video, incluyan en el README las marcas de tiempo de los dos proyectos. Comprueben que cualquier persona con el enlace pueda ver el video.

## Qué se entrega

Repositorio grupal [DB-Coursework-2027-1](https://github.com/gabrielhuav/DB-Coursework-2027-1). Usen la [plantilla de portafolio de Bases de Datos](plantillas/README.md). Vean el [portafolio del curso de Android](https://github.com/gabrielhuav/MobileApp-Coursework-2027-1) como ejemplo de presentación.

- **Preparen el portafolio.** Hagan un fork del repositorio grupal y creen una rama de entrega. Guarden el README y las fichas en proyectos/<grupo>/<equipo>/. En cada parcial enlacen las evidencias del proyecto propio y del asignado. Incluyan el código y los scripts SQL o enlacen su versión exacta mediante un commit o etiqueta. Dejen las credenciales fuera del repositorio.
- **Abran un solo Pull Request por equipo.** Envíenlo desde la rama de su fork hacia main de gabrielhuav/DB-Coursework-2027-1. Escriban el título y la descripción en inglés, con los dos proyectos, instrucciones de prueba y aportaciones. Revisen Files changed, registren la liga en Classroom y atiendan las observaciones en la misma rama.
- **Verifiquen la integración.** Una vez que el responsable fusione el Pull Request, comprueben que figura como Merged y que desde main abren las dos fichas, los enlaces de los tres parciales y los videos.

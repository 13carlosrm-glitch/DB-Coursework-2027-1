# Proyectos de Bases de Datos · Gestion-Primaria-Tovar-Encarnacion

Semestre 2027-1 · 3CV4 · IPN · ESCOM

<p align="center">
  <a href="#parcial-1"><img alt="Ver Parcial 1" src="https://img.shields.io/badge/Parcial%201-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-2"><img alt="Ver Parcial 2" src="https://img.shields.io/badge/Parcial%202-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-3"><img alt="Ver Parcial 3" src="https://img.shields.io/badge/Parcial%203-6F1D46?style=for-the-badge"></a>
</p>

| Integrante | GitHub | Aportación |
| --- | --- | --- |
| Sebastián Tovar Muñoz | [@SebasTMC](https://github.com/SebasTMC) | Diseño del esquema, migraciones PostgreSQL (`01`–`09`), despliegue Docker/Render/Neon, índices/vistas de sismos y CI |
| Bryan David Encarnación Lorenzana | [@bRYANNDAVID78](https://github.com/bRYANNDAVID78) | Modelado relacional, normalización y consultas en RelaX, vistas frontend, clon local y validación analítica |

[Pull Request del equipo](TEAM_PR_URL). Cada integrante pega esta misma URL en su entrega personal de Classroom.

## Parcial 1

| Proyecto | Evidencia |
| --- | --- |
| [Proyecto propio · Sistema Integral de Gestión Escolar (Primaria)](propio/README.md#parcial-1) | Idea, diagrama ER, diagrama EER, modelo relacional completo y landing page pública |
| [Proyecto asignado · Sistema de Visualización de Datos Sísmicos](principal/README.md#parcial-1) | Artículo original (DOI `10.24275/AZC2026E1004`), repositorio y revisión, carpeta descargada y vista de datos/esquema |

### Galería · Parcial 1

| Proyecto propio · 4 capturas | Proyecto asignado · 4 capturas |
| --- | --- |
| [![Diagrama ER](propio/docs/img/parcial-1/01-er.svg)](propio/docs/img/parcial-1/01-er.svg)<br>Diagrama ER | [![Artículo original](principal/docs/img/parcial-1/01-articulo-original.png)](principal/docs/img/parcial-1/01-articulo-original.png)<br>Artículo original con título, autores y DOI |
| [![Diagrama EER](propio/docs/img/parcial-1/02-eer.png)](propio/docs/img/parcial-1/02-eer.png)<br>Diagrama EER | [![Repositorio original](principal/docs/img/parcial-1/02-repositorio-revision.png)](principal/docs/img/parcial-1/02-repositorio-revision.png)<br>Repositorio original y revisión descargada |
| [![Modelo relacional](propio/docs/img/parcial-1/03-relacional.svg)](propio/docs/img/parcial-1/03-relacional.svg)<br>Modelo relacional completo | [![Carpeta descargada](principal/docs/img/parcial-1/03-carpeta-descargada.png)](principal/docs/img/parcial-1/03-carpeta-descargada.png)<br>Carpeta local descargada |
| [![Landing pública](propio/docs/img/parcial-1/04-landing-publica.png)](propio/docs/img/parcial-1/04-landing-publica.png)<br>Landing page pública | [![Datos y esquema](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)<br>Vista de datos o esquema del almacén |

## Parcial 2

| Proyecto | Evidencia |
| --- | --- |
| [Proyecto propio · Sistema Integral de Gestión Escolar (Primaria)](propio/README.md#parcial-2) | Aplicación web pública (GitHub Pages + Render + Neon), conexión al SGBD y `SELECT` del registro. [Diagrama de arquitectura](propio/docs/img/parcial-2/arquitectura.png) |
| [Proyecto asignado · Sistema de Visualización de Datos Sísmicos](principal/README.md#parcial-2) | Manuscrito actualizado R3, clon local por integrante, 3 consultas de álgebra relacional, normalización y propuestas de mejora |

### Galería · Parcial 2

| Proyecto propio · 4 capturas | Proyecto asignado |
| --- | --- |
| [![Entrada app pública](propio/docs/img/parcial-2/01-app-entrada.png)](propio/docs/img/parcial-2/01-app-entrada.png)<br>Pantalla de entrada con URL pública | [![Manuscrito R3](principal/docs/img/parcial-2/01-articulo-actualizado.png)](principal/docs/img/parcial-2/01-articulo-actualizado.png)<br>Manuscrito actualizado R3 |
| [![Registro de prueba](propio/docs/img/parcial-2/02-app-registro.png)](propio/docs/img/parcial-2/02-app-registro.png)<br>Registro de prueba enviado | [![Clon SebasTMC](principal/docs/img/parcial-2/clon-SebasTMC.png)](principal/docs/img/parcial-2/clon-SebasTMC.png)<br>Clon en la PC de `@SebasTMC` |
| [![Conexión backend-SGBD](propio/docs/img/parcial-2/03-backend-sgbd.png)](propio/docs/img/parcial-2/03-backend-sgbd.png)<br>Conexión backend–SGBD sin secretos | [![Clon bRYANNDAVID78](principal/docs/img/parcial-2/clon-bRYANNDAVID78.png)](principal/docs/img/parcial-2/clon-bRYANNDAVID78.png)<br>Clon en la PC de `@bRYANNDAVID78` |
| [![SELECT registro](propio/docs/img/parcial-2/04-select-registro.png)](propio/docs/img/parcial-2/04-select-registro.png)<br>`SELECT` del mismo registro por clave | [![Consultas álgebra](principal/docs/img/parcial-2/consulta-01.png)](principal/docs/img/parcial-2/consulta-01.png)<br>Consulta 1 y resultado ([C2](principal/docs/img/parcial-2/consulta-02.png) · [C3](principal/docs/img/parcial-2/consulta-03.png)) |
| | [![Normalización](principal/docs/img/parcial-2/modelo-o-normalizacion.png)](principal/docs/img/parcial-2/modelo-o-normalizacion.png)<br>Esquema estrella y normalización |

## Parcial 3

### Proyecto propio · Sistema Integral de Gestión Escolar (Primaria)

Plataforma escolar completa con 18 grupos (`1°A`–`6°C`), 21 tablas en PostgreSQL, 7 roles de acceso, API REST en Render conectada a Neon PostgreSQL, disparadores, procedimientos almacenados y despliegue reproducible en Docker.

<p>
  <a href="propio/README.md#parcial-3"><img alt="Detalles del proyecto propio" src="https://img.shields.io/badge/Detalles-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/SebasTMC/Primer-Entrega-de-Proyecto"><img alt="Código fuente" src="https://img.shields.io/badge/C%C3%B3digo%20fuente-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://sebastmc.github.io/Primer-Entrega-de-Proyecto/Proyecto_Primaria/index.html"><img alt="Aplicación pública" src="https://img.shields.io/badge/Aplicaci%C3%B3n%20p%C3%BAblica-116466?style=for-the-badge"></a>
  <a href="ORIGINAL_YOUTUBE_URL"><img alt="Demo en YouTube" src="https://img.shields.io/badge/Demo%20YouTube-116466?style=for-the-badge&amp;logo=youtube"></a>
</p>

[Aportaciones](propio/README.md#aportaciones-y-créditos) · [GitHub Pages](https://sebastmc.github.io/Primer-Entrega-de-Proyecto/)

#### Video de demostración

[![Miniatura video proyecto propio](propio/docs/img/parcial-3/miniatura-video.png)](ORIGINAL_YOUTUBE_URL)

[Ver demostración del proyecto propio en YouTube](ORIGINAL_YOUTUBE_URL)

### Proyecto asignado · Sistema de Visualización de Datos Sísmicos

Almacén dimensional en PostgreSQL 17 + PHP 8.2/Apache con datos del SSN e INEGI, mejorado con índices B-Tree, restricciones de integridad en hechos, vistas analíticas reutilizables y corrección de enrutamiento web.

<p>
  <a href="principal/README.md#parcial-3"><img alt="Detalles del proyecto asignado" src="https://img.shields.io/badge/Detalles-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/SebasTMC/Seismic-Data-Visualization-System"><img alt="Fork" src="https://img.shields.io/badge/Fork-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://sebastmc.github.io/Seismic-Data-Visualization-System/"><img alt="GitHub Pages" src="https://img.shields.io/badge/GitHub%20Pages-116466?style=for-the-badge"></a>
  <a href="ASSIGNED_YOUTUBE_URL"><img alt="Demo en YouTube" src="https://img.shields.io/badge/Demo%20YouTube-116466?style=for-the-badge&amp;logo=youtube"></a>
</p>

[Aportaciones](principal/README.md#aportaciones-y-créditos)

#### Video de demostración

[![Miniatura video proyecto asignado](principal/docs/img/parcial-3/miniatura-video.png)](ASSIGNED_YOUTUBE_URL)

[Ver demostración del proyecto asignado en YouTube](ASSIGNED_YOUTUBE_URL)

### Galería · Parcial 3

| Proyecto propio · 5 capturas distintas | Proyecto asignado · 3 mejoras implementadas |
| --- | --- |
| [![Inicio final](propio/docs/img/parcial-3/01-inicio.png)](propio/docs/img/parcial-3/01-inicio.png)<br>Acceso público final | [![Mejora 1](principal/docs/img/parcial-3/mejora-01.png)](principal/docs/img/parcial-3/mejora-01.png)<br>Mejora 1: Índices B-Tree · [Antes y después](principal/README.md#evidencias-del-parcial-3) |
| [![Registro exitoso](propio/docs/img/parcial-3/02-registro.png)](propio/docs/img/parcial-3/02-registro.png)<br>Registro exitoso | [![Mejora 2](principal/docs/img/parcial-3/mejora-02.png)](principal/docs/img/parcial-3/mejora-02.png)<br>Mejora 2: Restricciones de integridad · [Antes y después](principal/README.md#evidencias-del-parcial-3) |
| [![Consulta](propio/docs/img/parcial-3/03-consulta.png)](propio/docs/img/parcial-3/03-consulta.png)<br>Resultado de consulta | [![Mejora 3](principal/docs/img/parcial-3/mejora-03.png)](principal/docs/img/parcial-3/mejora-03.png)<br>Mejora 3: Vistas analíticas y enrutamiento · [Antes y después](principal/README.md#evidencias-del-parcial-3) |
| [![Reporte](propio/docs/img/parcial-3/04-reporte.png)](propio/docs/img/parcial-3/04-reporte.png)<br>Reporte presentado al usuario | |
| [![Validación](propio/docs/img/parcial-3/05-validacion.png)](propio/docs/img/parcial-3/05-validacion.png)<br>Validación con datos de prueba | |
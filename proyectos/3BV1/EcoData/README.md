# Database projects · EcoData

Semester 2027-1 · 3BV1 · IPN · ESCOM

<p align="center">
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
</p>

| Team member | GitHub | Contribution |
| --- | --- | --- |
| Suárez Mendoza Lis Rosaura | [@lisie02](https://github.com/lisie02) | Individual work for Partial 3: EcoData database (migrations, queries, triggers, procedures, CI), web application, assigned warehouse reproduction and analysis, and this portfolio |

Earlier partials were developed in a team repository that also lists Marquez Chávez Kassumy Nallely and Gutiérrez Cruz Alison ([original Practice 1 README](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/docs/README-practica1.md)); their individual evidence there keeps their names.

**Source at the submitted revision:** [lisie02/Practica-1-Modelo-entidad-relaci-n- @ 503ca2c](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/tree/503ca2ce86f16077bd51dd8e61615b5c1848ac1a)

## Partial 1

| Project | Evidence |
| --- | --- |
| [Original project · EcoData](propio/README.md#partial-1) | Project idea, ER diagram, EER inventory, relational model, and the published landing page |
| [Assigned project · Municipal Public Works DWH](principal/README.md#partial-1) | Original article, repository and revision, downloaded fork, and the schema in the repository |

Earlier deliverables: [first-period presentation](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/presentacion%20primera%20parte%20proyecto.pdf) · [reading notes](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/Fichas_Articulos.md)

### Gallery · Partial 1

| Original project | Assigned project |
| --- | --- |
| [![ER diagram](propio/docs/img/parcial-1/01-er.png)](propio/docs/img/parcial-1/01-er.png)<br>ER diagram of EcoData | [![Schema of the assigned warehouse](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)](principal/docs/img/parcial-1/04-fuente-datos-esquema.png)<br>Extended model of the public works schema |
| [![Relational model](propio/docs/img/parcial-1/03-relacional.png)](propio/docs/img/parcial-1/03-relacional.png)<br>Relational model of EcoData | [![Warehouse verification](principal/docs/img/parcial-1/05-verificacion-almacen.png)](principal/docs/img/parcial-1/05-verificacion-almacen.png)<br>Data of the public works database loaded and verified |

## Partial 2

| Project | Evidence |
| --- | --- |
| [Original project · EcoData](propio/README.md#partial-2) | Public web application at <https://ecodata-web.onrender.com>, backend connection to PostgreSQL, a test record, and the [deployment architecture](propio/README.md#architecture) |
| [Assigned project · Municipal Public Works DWH](principal/README.md#partial-2) | Reproducible build of the warehouse, three analytic queries, relational model, and proposed improvements |

### Gallery · Partial 2

| Original project | Assigned project |
| --- | --- |
| [![Entry screen](propio/docs/img/parcial-2/01-app-entrada.png)](propio/docs/img/parcial-2/01-app-entrada.png)<br>Entry screen of the public application | [![Relational model](principal/docs/img/parcial-2/modelo-o-normalizacion.png)](principal/docs/img/parcial-2/modelo-o-normalizacion.png)<br>Relational model of the assigned project |
| [![User registration](propio/docs/img/parcial-2/02-app-registro.png)](propio/docs/img/parcial-2/02-app-registro.png)<br>Registration form of the public application | |
| [![Backend connection](propio/docs/img/parcial-2/03-backend-sgbd.png)](propio/docs/img/parcial-2/03-backend-sgbd.png)<br>Backend connection to the DBMS | |
| [![Verification in PostgreSQL](propio/docs/img/parcial-2/04-select-registro.png)](propio/docs/img/parcial-2/04-select-registro.png)<br>Verification query in PostgreSQL | |

## Partial 3

### Original project · EcoData

EcoData stores and compares the environmental impact of everyday products (materials, energy, CO₂, recyclability), always linked to the source of each measurement. Users register through the public web application and an administrator approves access requests.

<p>
  <a href="propio/README.md#partial-3"><img alt="Original project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/tree/503ca2ce86f16077bd51dd8e61615b5c1848ac1a"><img alt="Source code" src="https://img.shields.io/badge/Source%20code-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://ecodata-web.onrender.com"><img alt="Public application" src="https://img.shields.io/badge/Public%20application-116466?style=for-the-badge"></a>
</p>

[Landing page](https://lisie02.github.io/Practica-1-Modelo-entidad-relaci-n-/index.html) · [Practices 9–12](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/tree/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12)

### Assigned project · Municipal Public Works DWH

The warehouse is rebuilt with one command (PostgreSQL 16 + the project's seeded generator) and three analytic queries are compared with the article. Details and improvements in the [project page](principal/README.md#partial-3).

<p>
  <a href="principal/README.md#partial-3"><img alt="Assigned project details" src="https://img.shields.io/badge/Project%20details-6F1D46?style=for-the-badge"></a>
  <a href="https://github.com/lisie02/PublicMunicipalWorks_DWH"><img alt="Fork" src="https://img.shields.io/badge/Fork-116466?style=for-the-badge&amp;logo=github"></a>
  <a href="https://lisie02.github.io/PublicMunicipalWorks_DWH/"><img alt="GitHub Pages" src="https://img.shields.io/badge/GitHub%20Pages-116466?style=for-the-badge"></a>
</p>

### Demo video

Pending: the YouTube demo will be linked here with timestamps for both projects.

### Gallery · Partial 3

| Original project |
| --- |
| [![Sign in](propio/docs/img/parcial-3/02-inicio-sesion.png)](propio/docs/img/parcial-3/02-inicio-sesion.png)<br>Sign in to the public application |
| [![Product query](propio/docs/img/parcial-3/03-consulta.png)](propio/docs/img/parcial-3/03-consulta.png)<br>Product query |
| [![PET filter](propio/docs/img/parcial-3/04-filtros.png)](propio/docs/img/parcial-3/04-filtros.png)<br>Filter by material (PET) |
| [![Product comparison](propio/docs/img/parcial-3/05-comparacion.png)](propio/docs/img/parcial-3/05-comparacion.png)<br>Product comparison |
| [![CI passing](propio/docs/img/parcial-3/06-ci.png)](propio/docs/img/parcial-3/06-ci.png)<br>CI rebuilding the database from migrations and passing all tests |

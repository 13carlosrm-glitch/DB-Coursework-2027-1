# Original project · Almacén El Pistón 

## Run and verify

- **Tested environment.** PostgreSQL 16 (`postgres:16` official Docker image, internal port `5432`, host-mapped port `5433`), Python 3.11 + FastAPI REST API (`piston_api` on port `8000`), HTML5/CSS3/Vanilla JS web application (`piston_web` on port `8095`), orchestrated via Docker Engine and Docker Compose.
- **Setup.**
```bash
  git clone https://github.com/Kazuto834/BD-Practica-4a12.git

  cd BD-Practica-4a12/entorno
  docker compose up --build
```
Sample configuration file with environment variables/placeholders: [`entorno/compose.yaml`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/entorno/compose.yaml) (replace default development credentials in `.env` before exposing the service publicly).
- **Submitted revision.** Link the [source tree at the submitted commit or tag](https://github.com/Kazuto834/BD-Practica-4a12/).
- **Public demo.** The application must run on the local machine, using tailscale Funnel as the tunneling service.
```bash
  tailscale funnel --bg 8095
  tailscale funnel status
```
(live FastAPI + PostgreSQL 16 instance exposed over the Internet) and [GitHub Pages](https://kazuto834.github.io/BD-Practica-4a12/) (100% static fallback mode powered by `db-client.js`, `mock-data.js`, and `sessionStorage`). In the live public application, users can register products, manage physical rack locations, create outbound dispatch orders (`ORDEN_SALIDA`), and generate stock reports persisted directly in PostgreSQL 16. To verify persistence, submit a test product or dispatch order through the web interface and query PostgreSQL (`SELECT * FROM producto WHERE sku = '<TEST_SKU>';`) or inspect the endpoint response via `/docs`.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** Automotive parts warehouses and distribution centers face frequent stock discrepancies, unvalidated dispatch orders, and poor traceability across physical storage racks. **El Pistón** serves warehouse operators, inventory supervisors, and logistics administrators by centralizing part catalogs (`PRODUCTO`), physical rack locations (`UBICACION`), physical inventory (`INVENTARIO_FISICO`), staff (`EMPLEADO`), and outbound dispatch orders (`ORDEN_SALIDA` and `DETALLE_ORDEN`). Full domain specification and interview requirements are documented in [`caso-de-estudio.pdf`](https://github.com/Kazuto834/BD-Practica-1/blob/main/docs/caso-de-estudio.pdf) and [`requisitos-ampliados.pdf`](https://github.com/Kazuto834/BD-Practica-2/blob/main/proyecto-propio/requisitos-ampliados.pdf).
- **Models.** Link the [ER diagram](docs/img/parcial-1/01-er.png) ([Practice 1 source](https://github.com/Kazuto834/BD-Practica-1/blob/main/modelo/diagrama-er.png)), [EER diagram](docs/img/parcial-1/02-eer.png) ([Chen notation](https://github.com/Kazuto834/BD-Practica-2/blob/main/proyecto-propio/eer-chen.png) · [Crow's Feet notation](https://github.com/Kazuto834/BD-Practica-2/blob/main/proyecto-propio/eer-crows-feet.png)), and [complete relational model](docs/img/parcial-1/03-relacional.png) ([Practice 3 relational diagram](https://github.com/Kazuto834/BD-Practica-3/blob/main/proyecto-propio/diagrama-relacional.png) · [Data dictionary](https://github.com/Kazuto834/BD-Practica-3/blob/main/proyecto-propio/diccionario-datos.xlsx)). Weak entities (such as order line items `DETALLE_ORDEN` depending on `ORDEN_SALIDA`) were preserved through composite primary keys combining the parent foreign key with the item discriminator and `ON DELETE CASCADE` referential actions. Generalization/specialization hierarchies were mapped preserving completeness (`total`/`partial`) and disjointness (`disjoint`/`overlapping`) rules via dedicated subtype tables, foreign keys, and `CHECK` constraints (full EER-to-relational mapping in [`ejercicio5.pdf`](https://github.com/Kazuto834/BD-Practica-3/blob/main/proyecto-propio/ejercicio5.pdf) and [`ejercicio6.pdf`](https://github.com/Kazuto834/BD-Practica-3/blob/main/proyecto-propio/ejercicio6.pdf)). Include the [editable diagrams](docs/diagramas/) and the [schema script you ran](https://github.com/Kazuto834/BD-Practica-3/blob/main/proyecto-propio/sql/esquema.sql).
- **Published landing page.** Link the [landing page on GitHub Pages](https://kazuto834.github.io/BD-Practica-4a12/) and the [source tree at the revision submitted for this partial](https://github.com/Kazuto834/BD-Practica-3).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | Entities, relationships, and cardinalities in the automotive warehouse domain |
| [EER diagram](docs/img/parcial-1/02-eer.png) | Extended model elements (weak entities, specialization hierarchies, min/max cardinalities) |
| [Relational model](docs/img/parcial-1/03-relacional.png) | Tables, primary/foreign keys, and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Published introductory web page |

## Partial 2

- **Public application connected to the DBMS.** Link the [application for this partial]([PUBLIC_TUNNEL_URL]). From outside the local network, HTTP requests travel from the public browser form through the public tunnel to the FastAPI REST backend (`piston_api`) and persist into PostgreSQL 16 (`almacen_piston`). Submit a test record and verify it by its primary key.
- **Architecture.** Link the [diagram of the actual deployment](docs/diagramas/arquitectura.png). External users reach the application over the Internet through a public tunnel pointing to the Nginx/static web container (`piston_web`, port `8080`) and Python 3.11 FastAPI backend (`piston_api`, port `8000`). The API communicates over the internal Docker Compose bridge network with PostgreSQL 16 (`piston_postgres`, internal port `5432`, host port `5433`), keeping the DBMS isolated from direct public Internet access.
- **Schema.** Link the [updated relational diagram](docs/img/parcial-1/03-relacional.png), [migrations and test data](https://github.com/Kazuto834/BD-Practica-4a12/tree/main/practica4/migraciones), and [normalization and integrity rationale](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica6-8/normalizacion.md) (functional dependencies $F$, minimal cover, candidate keys, 3FN/BCNF lossless-join verification, and RelaX vs. SQL validation in [`algebra.md`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica6-8/algebra.md)). Registration transactions write to `PRODUCTO`, `INVENTARIO_FISICO`, `ORDEN_SALIDA`, and `DETALLE_ORDEN` using their primary and foreign keys.
- **Verification.** Link the [verification SQL](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica5/sql/transacciones-y-dml.sql). Submitting a test record in the web form generates a row whose key and attributes match the `SELECT` query output in PostgreSQL 16.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Entry screen with the public URL and PostgreSQL connection indicator visible |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Submitted test record and its generated identifier |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Working FastAPI/Docker connection with credentials, connection strings, and secrets out of view |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | Stored key and fields in PostgreSQL match the submitted record |

Attach the [architecture diagram](docs/diagramas/arquitectura.png) separately from these four screenshots.

## Partial 3

- **Finished application.** Link the [final public application]([PUBLIC_TUNNEL_URL]) and the [submitted revision](https://github.com/Kazuto834/BD-Practica-4a12/tree/[SUBMITTED_COMMIT_HASH]). The finished system integrates domain constraints (`001-dominios.sql`), referential actions (`002-referencias.sql`), 3FN normalized tables (`004-normalizacion-3fn.sql`), business-rule triggers (`007-triggers-piston.sql`), and `SECURITY DEFINER` stored procedures (`procedimientos.md`), exposing real-time inventory operations, stock queries, and PDF reporting over the web.
- **Reproduction.** Link the [final model and scripts](https://github.com/Kazuto834/BD-Practica-4a12/tree/main/entorno/db/init), the [applicable queries and tests](https://github.com/Kazuto834/BD-Practica-4a12/tree/main/practica9-12), and [automated checks (GitHub Actions CI/CD)](https://github.com/Kazuto834/BD-Practica-4a12/tree/main/.github/workflows). Includes full work through Practice 12. To reproduce a valid registration vs. an invalid operation: start the containers with `docker compose up --build -d` in `entorno/`; registering a dispatch order within available physical stock commits cleanly and updates stock, whereas attempting to dispatch quantities exceeding `INVENTARIO_FISICO` fires `trg_validar_stock_detalle_orden` / `trg_validar_stock_despacho`, raising a PostgreSQL exception and rolling back the transaction (see [`prueba-triggers-piston.sql`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica9-12/pruebas/prueba-triggers-piston.sql)).
- **Final models.** Link both the [editable](docs/diagramas/) and [exported](docs/img/parcial-1/03-relacional.png) versions of the final EER and relational models. Every entity, weak entity, and specialization hierarchy maps directly to the DDL tables and constraints in [`01-esquema.sql`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/entorno/db/init/01-esquema.sql) and migrations `001`–`007`.
- **Demo.** Link the [complete project demo on YouTube]([YOUTUBE_DEMO_URL]) (within 15 minutes; starts at `00:00` if using a shared video for both projects).
- **Completed extras.** Covered within Practices 9–12 via `EXPLAIN ANALYZE` index benchmarking ([`rendimiento.md`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica9-12/consultas/rendimiento.md)), multi-DBMS portability testing ([`portabilidad.md`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica9-12/portabilidad.md)), and least-privilege RBAC hardening with `SECURITY DEFINER` procedures ([`permisos-execute.md`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica9-12/permisos-execute.md)).

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Public access to the final system connected to PostgreSQL 16 |
| [Registration](docs/img/parcial-3/02-registro.png) | Successful registration of a product / outbound dispatch order |
| [Query](docs/img/parcial-3/03-consulta.png) | Inventory availability and order lookup answering a warehouse domain question |
| [Report](docs/img/parcial-3/04-reporte.png) | Inventory and movement summary presented to the user |
| [Validation](docs/img/parcial-3/05-validacion.png) | Trigger rejection when attempting to dispatch more units than available in stock |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Garcia Castillo Mario (`2025630545`) | Partials 1–3: Docker & FastAPI web architecture, ER/EER modeling, 3FN normalization, bulk ETL loader, `trg_validar_stock_detalle_orden` | [Commits](https://github.com/Kazuto834/BD-Practica-4a12/commits?author=Kazuto834) |
| González Martínez Danaet Montserrath (`2025630554`) | Partials 1–3: Extended requirements, Crow's Feet EER, relational algebra & calculus, stored procedures, `trg_validar_stock_despacho` | [Commits](https://github.com/Kazuto834/BD-Practica-4a12/commits?author=[DANAET_GITHUB_USER]) |
| Islas Ramirez Diego (`2025630905`) | Partials 1–3: Data dictionary, domain & referential integrity constraints, correlated SQL queries, RBAC `SECURITY DEFINER` permissions | [Commits](https://github.com/Kazuto834/BD-Practica-4a12/commits?author=[DIEGO_GITHUB_USER]) |

- **Data sources and licenses.** All datasets, APA 7th edition citations, licenses, and data-cleaning rules are documented in [`practica4/fuente.md`](https://github.com/Kazuto834/BD-Practica-4a12/blob/main/practica4/fuente.md).
- **Generative AI disclosure.** Generative AI coding assistants were used to help scaffold the FastAPI endpoints, the static-fallback frontend client (`db-client.js`), and SQL verification scripts. All generated code and SQL statements were reviewed, adapted, and tested against PostgreSQL 16 by the team members.
# Original project · Veterinary Clinic

<!-- Replace the placeholder links and paths with your team's work. -->

## Run and verify

- **Tested environment.** PostgreSQL 17 (Docker image `postgres:17`), PHP 8.3 + Apache (`php:8.3-apache`) with the `pgsql`/`pdo_pgsql` extensions, Docker Compose project `clinica-vet`. Web on port 8080, database published only on `127.0.0.1:5435` for pgAdmin. Prerequisites: Docker and ngrok.
- **Setup.** From the `propio/app` folder of this repository: copy `.env.example` to `.env` and change the passwords (never committed), then
  ```bash
  docker compose up -d --build      # builds the web image; the db runs the scripts in db/initdb on first start
  ngrok http 8080                   # publishes the web container (static free domain)
  ```
  The web container connects to the database as the least-privilege role `usr_app`. Sample configuration: `.env.example`.
- **Submitted revision.** Link the [source tree at the submitted commit or tag](https://github.com/jcmj3256-collab/DB-Coursework-2027-1/tree/main/proyectos/3CV2/Munoz-Verduzco/propio/app).
- **Public demo.** [Public application](https://grimace-platypus-stegosaur.ngrok-free.dev) (only while the team computer is running) and [GitHub Pages](https://jcmj3256-collab.github.io/Practica_2/) (static landing, no database). The application offers Agenda, Pets, Owners, Veterinarians and Treatments, each with create/edit/delete. To verify persistence, register an owner with a recognizable code (for example 9001) and run [`docs/verificacion-registro.sql`](docs/verificacion-registro.sql) against the database.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** Describe the problem, who it affects, and what your team proposes.
- **Models.** Link the [ER diagram](docs/img/parcial-1/ModeloER.png), [EER diagram](docs/img/parcial-1/Modelo_EER.png), and [complete relational model](docs/img/parcial-1/Modelo_Relacional.png), including its tables, keys, and constraints. Explain how you preserved each generalization or specialization, including completeness and disjointness. Include the [editable diagrams](https://github.com/jcmj3256-collab/Practica_2/tree/main/modelos_ejercicio4) and the [schema script you ran](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica_4/Practica4_Archivos/Esquema.sql).
- **Published landing page.** Link the [landing page on GitHub Pages](https://jcmj3256-collab.github.io/Practica_2/) and the [source tree at the revision submitted for this partial](https://github.com/jcmj3256-collab/Practica_2/tree/main/docs).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/ModeloER.png) | Entities, relationships, and cardinalities in the domain |
| [EER diagram](docs/img/parcial-1/Modelo_EER.png) | Extended model elements and constraints |
| [Relational model](docs/img/parcial-1/Modelo_Relacional.png) | Tables, keys, and correspondence with the EER model |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Published introductory page |

## Partial 2

- **Public application connected to the DBMS.** Link the [application for this partial](https://grimace-platypus-stegosaur.ngrok-free.dev). From outside your local network, verify the path from the form through the backend or API to the DBMS. Submit a test record and verify it by its key.
- **Architecture.** Link the [diagram of the actual deployment](docs/arquitectura.png). Identify technologies, hosts, and any containers. Show how users reach the application over the Internet, including any public hosting, tunnel, domain or DNS, or port forwarding you used. The DBMS can remain on a private network.
- **Schema.** Link the [updated relational diagram](docs/img/parcial-1/Modelo_Relacional.png), [migrations and test data](https://github.com/jcmj3256-collab/Practica_2/tree/main/Practica_4/Practica4_Archivos/migraciones), and [normalization and integrity rationale](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/normalizacion.md). Identify the tables and keys used during registration.
- **Verification.** Link the [verification SQL](docs/verificacion-registro.sql). Match the key or identifiable test value submitted in the application with the result of the SELECT query.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Entry screen with the public URL visible |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Submitted test record and its identifier |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Working connection with credentials, connection strings, and other secrets out of view |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | Stored key and fields match the submitted record |

Attach the [architecture diagram](docs/arquitectura.png) separately from these four screenshots.

## Partial 3

- **Finished application.** Link the [final public application](https://grimace-platypus-stegosaur.ngrok-free.dev) and the [submitted revision](https://github.com/jcmj3256-collab/DB-Coursework-2027-1/tree/main/proyectos/3CV2/Munoz-Verduzco/propio/app). Describe what the final version does and how it demonstrates the requirements of the first two partials.
- **Reproduction.** Link the [final model and scripts](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica_4/Practica4_Archivos/Esquema.sql), the [applicable queries and tests](https://github.com/jcmj3256-collab/Practica_2/tree/main/practica9-10), and any [automated checks](TODO_OPTIONAL_CHECKS_URL). Include applicable work through Practice 11 or 12, depending on the group. Explain how to use test data to reproduce a valid registration and the rejection of an invalid operation.
- **Final models.** If the design changed, link both the [editable](https://github.com/jcmj3256-collab/Practica_2/tree/main/modelos_ejercicio4) and [exported](docs/img/parcial-1/Modelo_EER.png) versions of the final EER and relational models. Explain how they map to the [implemented schema](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica_4/Practica4_Archivos/Esquema.sql).
- **Demo.** Link the [complete project demo on YouTube](TODO_YOUTUBE_URL). Aim for up to 15 minutes. If one video covers both projects, link to the timestamp where the original project's demo starts.
- **Completed extras.** Where applicable, link the [SQL injection lab report](TODO_SQL_INJECTION_REPORT_URL) with lab evidence free of sensitive data, and the [data cube evidence](TODO_REMOVE_IF_NOT_DONE).

### Evidence for Partial 3

Include five distinct screenshots of the working final application. Replace the examples with views or results from your own project.

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Access to the final system |
| [Registration](docs/img/parcial-3/02-registro.png) | Successful submission |
| [Query](docs/img/parcial-3/03-consulta.png) | Result that answers a question from the domain |
| [Report](docs/img/parcial-3/04-reporte.png) | Summary presented to the user |
| [Validation](docs/img/parcial-3/05-validacion.png) | A rule verified with test data |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| José Carlos Muñoz Jaimes (@jcmj3256-collab) | TODO_CONFIRM: web application deployment (Docker + ngrok), normalization and relational algebra (Practices 6-10), diagrams | [Commits](https://github.com/jcmj3256-collab/Practica_2/commits?author=jcmj3256-collab) |
| Fernando García Verduzco (@FERVERDZ18) | TODO_CONFIRM: queries, triggers and stored procedures (Practices 11-12), application pages | [Commits](https://github.com/jcmj3256-collab/Practica_2/commits?author=FERVERDZ18) |

Data: test data generated by the team. Fonts: Google Fonts (Bricolage Grotesque, Public Sans). Generative AI: we used Claude (Anthropic) to help explain concepts, draft SQL and Markdown, and check results; every reported result was produced by running the statements on our own database.

# Original project · Farmacia VitalMed

## Run and verify

- **Tested environment.** PostgreSQL 16 (`vitalmed_db`), PHP 8.3 with Apache (`pdo_pgsql` extension), Docker Compose, pgAdmin 4, and RelaX calculator. Local ports: `8080` (Web application) and `5432` (PostgreSQL).
- **Setup.**
  ```bash
  git clone [https://github.com/naxxinivaldezadame/Practica6.8.git](https://github.com/naxxinivaldezadame/Practica6.8.git)
  cd Practica6.8
  docker compose up -d --build
  ```
  Access `http://localhost:8080` in a browser (test employee account: `sofia.herrera@vitalmed.mx` / `password`). Database credentials are passed via environment variables in `compose.yaml` without exposing production secrets.
- **Submitted revision.** Link to the [Practices 6–8 source tree](https://github.com/naxxinivaldezadame/Practica6.8) and [Practices 9–12 source tree](https://github.com/alejamartin/Practica-9-10-y-11).
- **Public demo.** Project overview hosted on [GitHub Pages](https://naxxinivaldezadame.github.io/Practica6.8/) and live database-backed web application exposed via Cloudflare Tunnel during testing, allowing external users to register patients and record sales verified directly via `SELECT` in PostgreSQL.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** Farmacia VitalMed addresses medication inventory fragmentation, prescription traceability, and patient allergy safety across multiple pharmacy branches, serving pharmacy staff, prescribing doctors, and patients.
- **Models.** Built the Entity-Relationship (ER) diagram, Extended ER (EER) diagram, and complete relational schema (`001_esquema_base.sql`) with 16 relations, primary/foreign keys, and `CHECK` constraints. The `PERSONA` supertype specializes into overlapping subtypes (`PACIENTE`, `EMPLEADO`, `DOCTOR`) implemented via shared primary/foreign keys (`id_persona`) so a single person can hold multiple roles simultaneously (e.g., David Morales, `id_persona = 8`).
- **Published landing page.** Introductory site published on [GitHub Pages](https://naxxinivaldezadame.github.io/Practica6.8/) linking the ER/EER diagrams and repository.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | Core entities, relationships, and cardinalities in the pharmacy domain |
| [EER diagram](docs/img/parcial-1/02-eer.png) | Overlapping specialization hierarchy (`PERSONA` -> `PACIENTE`, `EMPLEADO`, `DOCTOR`) |
| [Relational model](docs/img/parcial-1/03-relacional.png) | Normalized relational tables, keys, and referential integrity constraints |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Published introductory landing page |

## Partial 2

- **Public application connected to the DBMS.** Connected the PHP 8.3 frontend (`registro.html`, `procesar_registro.php`, `login.php`, `panel.php`) to PostgreSQL 16 via `PDO` (`pgsql`) and exposed it externally via Cloudflare Tunnel to submit and verify test patient registrations.
- **Architecture.** Client browser -> HTTPS via Cloudflare Tunnel -> Apache/PHP 8.3 container (`web_vitalmed_p6_8` on port `8080`) -> Docker internal bridge network -> PostgreSQL 16 container (`vitalmed_db` on port `5432`, isolated from public Internet access).
- **Schema.** Applied numbered migrations (`001_esquema_base.sql` through `005_web_compatibilidad.sql`) including 3FN/BCNF decomposition (`norm_detalle_venta` separating transitive dependencies), RelaX relational algebra division queries (`grupo.txt`), and automated stock deduction triggers.
- **Verification.** Verified newly registered patients and sales transactions in pgAdmin 4 by querying `persona`, `paciente`, and `venta` by primary key.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Entry screen showing live branch inventory |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Submitted test patient record and confirmation |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Working PHP PDO connection to PostgreSQL with credentials out of view |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | Stored primary key and fields matching the submitted record in pgAdmin 4 |

Architecture diagram: [Deployment architecture](docs/img/parcial-2/arquitectura-despliegue.png).

## Partial 3

- **Finished application.** Complete containerized pharmacy web application (`Practica6.8`) integrated with relational calculus and SQL query suites (`Practica-9-10-y-11`), supporting patient registration, overlapping role login, real-time stock checks, and transactional sales.
- **Reproduction.** Run `docker compose up -d --build` inside `Practica6.8` to initialize PostgreSQL 16, apply all 5 SQL migrations, load initial seed data, and start Apache/PHP on `http://localhost:8080`. Valid registrations insert atomically into `persona` and `paciente`, while invalid sales exceeding available branch stock are rejected by database triggers.
- **Final models.** Final 3FN/BCNF schema implemented across `001_esquema_base.sql` and `002_normalizacion.sql`, verified in pgAdmin 4 (`03_pgadmin_normalizacion_3fn.png`).
- **Demo.** Full walkthrough available on [YouTube](https://www.youtube.com/@naxxinivaldezadame) demonstrating live web operations, RelaX division/TRC queries, and PostgreSQL validation.

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Access to the final VitalMed web interface |
| [Registration](docs/img/parcial-3/02-registro.png) | Successful transactional patient registration |
| [Query](docs/img/parcial-3/03-consulta.png) | Real-time medication availability query across branches |
| [Report](docs/img/parcial-3/04-reporte.png) | Normalized 3FN sales detail output in pgAdmin 4 |
| [Validation](docs/img/parcial-3/05-validacion.png) | Stock deduction and constraint validation |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Valdez Adame Naxxini Giovani | Partial 1–3 · Database architecture, Docker Compose, PHP-PostgreSQL integration, and normalization | [Commits](https://github.com/naxxinivaldezadame/Practica6.8/commits/main) |
| Martínez Vázquez Alejandra | Partial 1–3 · Relational calculus (`calculo.md`), RelaX proofs, and SQL query development | [Commits](https://github.com/alejamartin/Practica-9-10-y-11/commits/main) |
| Malagón Granados René Alejandro | Partial 1–3 · ER/EER modeling, normalization verification, and test dataset validation | [Commits](https://github.com/naxxinivaldezadame/Practica6.8/commits/main) |

Built by team **Compila Pero No Corre** (ESCOM-IPN). Generative AI (Google Gemini) was used to assist in adapting PHP PDO queries from MySQL to PostgreSQL, structuring Dockerfiles, and formatting documentation; all code and SQL results were verified by the team.

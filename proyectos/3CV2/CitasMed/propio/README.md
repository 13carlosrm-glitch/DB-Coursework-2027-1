# Original project · CitasMed (Clinical Laboratory & Appointments System)

## Run and verify

- **Tested environment.** PostgreSQL `15.19` (`postgres:15-alpine` Docker container on port `5433` / `5434`), Node.js `v20+` + Express (`pg` driver) on port `3000`, Python `3.11-alpine` automated runner, MariaDB `11.8` (cross-engine portability test).
- **Setup.**
  ```bash
  git clone https://github.com/ZoulessAG/practica1-bd.git
  cd practica1-bd/practica9-12
  docker compose up --build
  ```
  To run the web backend locally against the Docker database (`citas_medicas_p4`), copy [`practica2/proyecto-propio/.env.example`](https://github.com/ZoulessAG/practica1-bd/blob/main/practica2/proyecto-propio/.env.example) to `.env`, set `DB_PASSWORD`, and run `node practica2/proyecto-propio/server.js`.
- **Submitted revision.** [Source tree at commit `ee410ef`](https://github.com/ZoulessAG/practica1-bd/tree/ee410ef).
- **Public demo.** [Public web frontend (GitHub Pages)](https://zoulessag.github.io/practica1-bd/) · [Backend API (`server.js`)](https://github.com/ZoulessAG/practica1-bd/blob/5300a57/practica2/proyecto-propio/server.js) (exposed online during live evaluation via `ngrok` HTTPS tunnel). GitHub Pages hosts the static clinical interface and sandbox mode; when connected through the `ngrok` tunnel to `server.js`, all forms execute parameterized SQL queries against live PostgreSQL 15 and can be verified immediately with `SELECT * FROM paciente WHERE nss = '<test_nss>';`.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.** *CitasMed* optimizes patient registration, entitlement validation (NSS), appointment scheduling (`15–30` days prior to medical consultation), test-order traceability, and clinical result emission in a clinical laboratory unit ([case study](https://github.com/ZoulessAG/practica1-bd/blob/5300a57/docs/caso-de-estudio.pdf)).
- **Models.** [ER diagram](docs/img/parcial-1/01-er.png), [EER diagram (Chen)](docs/img/parcial-1/02-eer.png), [EER Crow's Feet](https://github.com/ZoulessAG/practica1-bd/blob/5300a57/practica2/proyecto-propio/eer-crows-feet.png), and [complete relational model](docs/img/parcial-1/03-relacional.png). The `estudio` supertype hierarchy (`prueba_sangre`, `prueba_orina`, `prueba_fecal`) uses Strategy A (table per supertype and subtype, disjoint and total specialization) to eliminate null columns while preserving referential integrity. [Editable relational model (`.mmd`)](https://github.com/ZoulessAG/practica1-bd/blob/5300a57/practica3/proyecto-propio/diagrama-relacional-final.mmd) · [Executed DDL schema (`esquema.sql`)](https://github.com/ZoulessAG/practica1-bd/blob/5300a57/practica3/proyecto-propio/sql/esquema.sql).
- **Published landing page.** [GitHub Pages landing](https://zoulessag.github.io/practica1-bd/) · [Repository at `5300a57`](https://github.com/ZoulessAG/practica1-bd/tree/5300a57).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER diagram](docs/img/parcial-1/01-er.png) | Conceptual entities, relationships, and cardinalities |
| [EER diagram](docs/img/parcial-1/02-eer.png) | Weak/multivalued entities, recursive relationship, and subtype hierarchy |
| [Relational model](docs/img/parcial-1/03-relacional.png) | All 12 tables, PKs, FKs, and custom domains |
| [Public landing page](docs/img/parcial-1/04-landing-publica.png) | Published introductory page on GitHub Pages |

## Partial 2

- **Public application connected to the DBMS.** [Public frontend](https://zoulessag.github.io/practica1-bd/) connected through `ngrok` to [Node.js + Express backend](https://github.com/ZoulessAG/practica1-bd/blob/5300a57/practica2/proyecto-propio/server.js). Test registrations submitted via `POST /api/pacientes` and `POST /api/citas` persist in `citas_medicas_p4` and are immediately queried back by primary key (`nss` / `folio_orden`).
- **Architecture.** [Deployment architecture diagram](docs/img/parcial-2/diagrama-arquitectura.png) ([editable `.mmd`](https://github.com/ZoulessAG/practica1-bd/blob/5300a57/modelo/diagrama-arquitectura.mmd)): Browser (HTTPS) → `ngrok` HTTPS tunnel (`*.ngrok-free.dev`) → `Node.js + Express` (`localhost:3000`, `pg.Pool` with `usr_app` and `timezone=America/Mexico_City`) → `PostgreSQL 15` Docker container (`localhost:5433 -> 5432`, private to host).
- **Schema.** [Updated relational diagram](docs/img/parcial-1/03-relacional.png), [migrations and seed data (`220` base records per main table)](https://github.com/ZoulessAG/practica1-bd/tree/5300a57/practica4), and [3FN/BCNF normalization & RelaX algebra evidence](https://github.com/ZoulessAG/practica1-bd/tree/5300a57/practica6-8).
- **Verification.**
  ```sql
  SELECT p.nss, p.nombre, p.unidad_medica_adscripcion, t.telefono
  FROM paciente p
  LEFT JOIN paciente_telefono t ON p.nss = t.nss
  WHERE p.nss = '<nss_de_prueba>';
  ```

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Entry screen with public URL and live PostgreSQL status badge |
| [Registration flow](docs/img/parcial-2/02-app-registro.png) | Submitted test patient/appointment record and identifier |
| [Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Working Express + `pg.Pool` connection with credentials hidden |
| [SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | Stored key and attributes match the web submission |

## Partial 3

- **Finished application.** [Public application](https://zoulessag.github.io/practica1-bd/) · [Submitted revision `5300a57`](https://github.com/ZoulessAG/practica1-bd/tree/5300a57). Integrates live CRUD forms, KPIs, 3 views (`vw_reporte_expediente_laboratorio`, security-masked `vw_padron_pacientes_publico`, updatable `vw_citas_ventanilla`), `150,000`-row B-Tree index benchmark (`44.70×` speedup), 4 triggers, and `SECURITY DEFINER` stored procedures.
- **Reproduction.** [Final schema & migrations](https://github.com/ZoulessAG/practica1-bd/tree/5300a57/practica9-12/migraciones), [Practices 9–12 suite (`27` SQL queries, triggers, procedures, MariaDB 11.8 portability)](https://github.com/ZoulessAG/practica1-bd/tree/5300a57/practica9-12), and [GitHub Actions CI checks](https://github.com/ZoulessAG/practica1-bd/actions/workflows/ci-practica9-12.yml) (failed PR [#21](https://github.com/ZoulessAG/practica1-bd/pull/21) and merged passing PR [#22](https://github.com/ZoulessAG/practica1-bd/pull/22)). Valid registrations succeed via `sp_agendar_orden_y_cita` / `sp_registrar_resultado_validado`, while invalid statuses or unprescribed tests are rejected cleanly by `trg_validar_emision_resultado`.
- **Final models.** Both the EER and relational models were updated to reflect the final 12-table DDL (`orden_medica.estatus_orden`, derived attribute `cita.total_resultados_emitidos`, `cita_historico_archivo`, `bitacora_auditoria_resultados`, `rango_referencia`, `color_tapon`, and `(d, t)` specialization): [Editable EER (`.mmd`)](https://github.com/ZoulessAG/practica1-bd/blob/main/practica2/proyecto-propio/eer-final.mmd) · [Exported final EER (`eer-final.png`)](docs/img/parcial-3/eer-final.png) · [Editable architecture (`.mmd`)](https://github.com/ZoulessAG/practica1-bd/blob/main/modelo/diagrama-arquitectura.mmd) · [Editable relational (`.mmd`)](https://github.com/ZoulessAG/practica1-bd/blob/main/practica3/proyecto-propio/diagrama-relacional-final.mmd) · [Exported final relational PNG](docs/img/parcial-1/03-relacional.png).
- **Demo.** [Watch complete CitasMed demo on YouTube](https://youtu.be/8XcWMVbCQl8) · [Team presentation (Canva)](https://www.canva.com/design/DAHdp3xQMeM/RifKg2g5P87T3l1Y393pcw/edit).

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| [Public entry screen](docs/img/parcial-3/01-inicio.png) | Public access and live telemetry |
| [Registration](docs/img/parcial-3/02-registro.png) | Valid patient/appointment submission persisted in PostgreSQL |
| [Query](docs/img/parcial-3/03-consulta.png) | Live domain query results from `citas_medicas_p4` |
| [Report](docs/img/parcial-3/04-reporte.png) | Aggregated clinical KPIs and results view |
| [Validation](docs/img/parcial-3/05-validacion.png) | Domain/trigger validation rejecting invalid input |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Ian Andrew Aguilar García (`ZoulessAG`) | Schema & migrations 001–008, P9–12 suite, Docker/CI, live Express/ngrok fixes, final diagrams | [Commits](https://github.com/ZoulessAG/practica1-bd/commits?author=ZoulessAG) |
| Alondra Quintanar Sánchez (`AlooXoX`) | P2/P4–P12 documentation & individual queries, root README link | [Commits](https://github.com/ZoulessAG/practica1-bd/commits?author=AlooXoX) |
| Joel Sánchez Palma (`alcatel04`) | Docker setup, P3/P5/P6–12 schema changes & individual queries | [Commits](https://github.com/ZoulessAG/practica1-bd/commits?author=alcatelJSP) |
| Kevin Edú Vega Treviño (`ElSlowee`) | EER models, P3/P5/P6–12 individual queries, PR #22 merge | [Commits](https://github.com/ZoulessAG/practica1-bd/commits?author=Elslowee) |

Synthetic clinical seed data (`220` records) generated in `practica4/poblar/generar_datos.py` following IMSS-style medical unit formats; no real patient PII is stored. Generative AI tools (Google DeepMind Antigravity) were used as assistive tooling for LaTeX/Mermaid formatting, cross-engine SQL verification, and automated test runner scaffolding.

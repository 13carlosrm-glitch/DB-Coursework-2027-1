# Assigned project · Municipal Public Works Data Warehouse

## Run and verify

- **Tested environment.** PostgreSQL 16/17 in Docker (`PublicMunicipalWorks_IJCOPI`), pgAdmin 4, Python 3.11 (Flask reference backend and synthetic data scripts), and RelaX relational algebra calculator. Default local ports: `5432` (PostgreSQL) and `5000` (Flask API).
- **Setup.**
  ```bash
  git clone [https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI.git](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI.git)
  cd PublicMunicipalWorks_IJCOPI
  docker compose up -d
  psql -h localhost -U postgres -d public_municipal_works -f db/mejora_calificacion_contratista.sql
  ```
  Configuration uses environment variables defined in `.env.example` (with placeholder credentials excluded from version control).
- **Submitted revision.** Link to the [fork at the submitted commit or tag](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI) based on the upstream `PublicMunicipalWorks_IJCOPI` repository.
- **Public demo.** Static documentation and schema explorer available at [GitHub Pages](https://naxxinivaldezadame.github.io/PublicMunicipalWorks_IJCOPI/). Analytical queries and contractor rating constraints are reproduced locally via Docker Compose and `psql`.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Cloned from the [original repository](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI) and maintained in our [team fork](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI).
- **Original reading.** Reviewed the original research article on municipal public works data warehousing (`PublicMunicipalWorks_IJCOPI`), which addresses the lack of integrated transparency in municipal public works contracts, budget execution, and project timelines using a dimensional star schema fed by open municipal procurement datasets.
- **Reconstructed model.** Mapped the central fact table (`hecho_obra_publica` / `obra`) and its surrounding dimensions (`constructora`, `fuente_presupuestaria`, `ubicacion`, `tiempo`, `tipo_obra`) against the DDL scripts in `db/`.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, and publication source of the municipal public works paper |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Upstream repository location and downloaded revision |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Local project directories (`backend`, `db`, `docker`, `docs`, `paper`, `propuestas`) |
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Star schema DDL (`fuente_presupuestaria`, `constructora`, `obra`) and synthetic dataset |

## Partial 2

- **Updated article.** Reviewed the extended manuscript (*Obra pública — manuscrito extendido*) and its updated code and synthetic dataset, which expanded the dimensional model to 10 dimensions and added delay/cost overrun indicators compared to the baseline paper.
- **Local clones.** Each team member cloned the repository on their own computer (`clon-naxxinivaldezadame.png`, `clon-alejamartin.png`, and `clon-renemalagon.png`).
- **Relational algebra and SQL.** Formulated and executed three queries combining selection ($\sigma$), projection ($\pi$), and natural joins ($\bowtie$) across `obra`, `constructora`, and `fuente_presupuestaria` to analyze contracted amounts, budget sources (`grado_nivel`, `programa`), and execution delays in RelaX and PostgreSQL.
- **Relational model or normalization.** Documented the dimensional star schema, identifying 3NF compliance in normalized lookup attributes and controlled transitive dependencies within denormalized dimensions to avoid multi-hop joins during OLAP aggregations.
- **Proposed improvements.** Documented in `propuestas/`: adding a historical contractor performance evaluation table (`calificacion_contratista`) linked to `constructora` and `obra` to track AI-generated quality and punctuality scores (`0–10`), model versions, and audit timestamps.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Identity and version of the extended municipal public works manuscript |
| [Repository cloned by naxxinivaldezadame](docs/img/parcial-2/clon-naxxinivaldezadame.png) | Repository cloned on Valdez Adame Naxxini Giovani's computer |
| [Repository cloned by alejamartin](docs/img/parcial-2/clon-alejamartin.png) | Repository cloned on Martínez Vázquez Alejandra's computer |
| [Repository cloned by renemalagon](docs/img/parcial-2/clon-renemalagon.png) | Repository cloned on Malagón Granados René Alejandro's computer |
| [Relational algebra query and result](docs/img/parcial-2/consulta-01.png) | Executed relational algebra expression and SQL result |
| [Relational model or normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Dimensional schema and normal form analysis |

## Partial 3

- **Implementation.** Implemented the `calificacion_contratista` table in `db/mejora_calificacion_contratista.sql` with primary key `id_calificacion`, foreign keys referencing `constructora(id_constructora)` and `obra(id_obra)`, `CHECK` constraints enforcing `puntaje_calidad` and `puntaje_puntualidad` within `[0, 10]`, `version_modelo_ia`, `fecha_registro` timestamp, and `comentarios`.
- **Verification.** Verified before-and-after states in PostgreSQL: (1) before applying the migration, the warehouse lacked contractor quality/punctuality history; (2) after applying the migration, out-of-range scores (`< 0` or `> 10`) and invalid foreign keys are rejected by the DBMS, while valid AI evaluations populate historical contractor rankings via window functions (`AVG() OVER`, `RANK() OVER`).
- **Final models.** Updated relational schema diagram reflecting the new `calificacion_contratista` relationship connected to `constructora` and `obra`.
- **Demo.** Linked in the [submitted fork](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI) and [YouTube demo](https://www.youtube.com/@naxxinivaldezadame), alongside the analytical warehouse queries from Practice 11 (Exercise 3.4).

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| Historical AI contractor rating (`calificacion_contratista`) | [`db/mejora_calificacion_contratista.sql`](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI) | [Result of the improvement](docs/img/parcial-3/mejora-01.png) | Before/after DDL execution, `CHECK` constraint rejection test, and contractor ranking query |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Valdez Adame Naxxini Giovani | Partial 1–3 · Schema enhancement (`calificacion_contratista`), analytical queries, and Docker verification | [Commits](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI/commits/main) |
| Martínez Vázquez Alejandra | Partial 1–2 · Manuscript comparison, relational algebra expressions, and local clone verification | [Commits](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI/commits/main) |
| Malagón Granados René Alejandro | Partial 1–2 · Dimensional normalization review, SQL cross-checks, and local clone verification | [Commits](https://github.com/naxxinivaldezadame/PublicMunicipalWorks_IJCOPI/commits/main) |

Original warehouse architecture and dataset credited to the authors of `PublicMunicipalWorks_IJCOPI`. Generative AI (Google Gemini) was used to assist in drafting DDL constraints, verification queries, and English documentation; all SQL scripts were executed and validated by the team.cacion_contratista.sql
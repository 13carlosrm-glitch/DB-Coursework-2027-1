# Original project · LUMINA

LUMINA is a streaming-style web platform with music and literary content. Users browse a catalogue of
films and series, see the book or work each one is based on, explore its soundtrack as a playlist
linked to Spotify, and register with a standard or premium account. Premium uses a simulated payment.

## Run and verify

- **Tested environment.** Laravel 12, PHP 8.3 (`pdo_pgsql`), PostgreSQL 18.7 in Neon (production) and
  PostgreSQL in Docker (development), Bootstrap 5, Blade, SweetAlert2. Deployed on Vercel.
- **Setup.**
  ```bash
  git clone https://github.com/Monse-Teran/lumina.git && cd lumina
  composer install
  cp .env.example .env && php artisan key:generate
  # .env: DB_CONNECTION=pgsql, DB_HOST, DB_PORT=5432, DB_DATABASE, DB_USERNAME, DB_PASSWORD (not committed)
  psql "$DATABASE_URL" -f schema.sql     # proyectos/GROUP/lumina/propio/sql/schema.sql
  php artisan serve                      # http://127.0.0.1:8000/catalogo
  ```
- **Submitted revision.** [Source tree at `P3_COMMIT`](https://github.com/Monse-Teran/lumina/tree/P3_COMMIT).
- **Public demo.** [Catalogue](https://lumina-omega-lemon.vercel.app/catalogo) ·
  [Registration](https://lumina-omega-lemon.vercel.app/registro) · Partial 1
  [landing page](https://monse-teran.github.io/PRACTICA-1_BASE-DE-DATOS/). To check that the online
  database saved a test record, register `prueba.lumina+p3@example.com` and run query 1 of
  [`sql/verify.sql`](sql/verify.sql) in the Neon SQL editor.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Project idea.**
  - *Problem:* the streaming club had no single place to manage audiovisual, musical and literary
    information. Its content was hard to organize and relate, user records and memberships were
    managed by hand, and it had no tools for reviews, ratings and community preferences.
  - *Who it serves:* administrators, who need control of memberships and preference reports, and
    members, who browse the catalogue, watch content and publish reviews.
  - *Scope:* the requirements come from an interview with the club's administrator, covering users,
    catalogue, activity, dependencies and reports. The platform does not stream commercial films.
- **Models.** ![ER diagram](docs/img/parcial-1/01-er.png) · ![EER diagram](docs/img/parcial-1/EER.jpeg) ·
  ![Relational model](docs/img/parcial-1/modelo-relacional.jpeg) · [schema script](sql/schema.sql).

**EER → relational mapping.**

| EER element | Relational representation | Where the rule is enforced |
| --- | --- | --- |
| Strong entities USUARIOS, PRODUCCIONES, OBRAS, AUTORES, PLAYLISTS, CANCIONES, RESEÑAS | One table each, with a surrogate `id` primary key | `PRIMARY KEY` |
| TIPO_USUARIO (0,N)–(1,1) USUARIOS | `usuarios.fk_tipo_usuario` | `NOT NULL` + `FOREIGN KEY` |
| USUARIOS (0,N) *escribe* RESEÑAS (1,1); PRODUCCIONES (0,N) *recibe* RESEÑAS (1,1) | `resenias.fk_usuario`, `resenias.fk_produccion` | `NOT NULL` + `FOREIGN KEY … ON DELETE CASCADE`; `CHECK calificacion 1–5`; `UNIQUE (fk_usuario, fk_produccion)` (one review per user and production) |
| USUARIO_PREMIUM (0,N) *realiza* PAGOS (1,1) | `pagos.fk_usuario`; a payment cannot exist without its user | `NOT NULL` + `FOREIGN KEY`; `CHECK monto >= 0` |
| PRODUCCIONES (0,1) *vinculada a* PLAYLISTS (1,1) | `playlists.fk_produccion` | `NOT NULL` + `FOREIGN KEY … ON DELETE CASCADE`. The (0,1) maximum is not enforced by the database yet: adding `UNIQUE (fk_produccion)` would enforce it |
| PLAYLISTS (1,N) *contiene* CANCIONES (1,N), with attribute `orden` | Junction table `playlist_cancion(fk_playlist, fk_cancion, orden)` | Composite `PRIMARY KEY`; both FKs `ON DELETE CASCADE` |
| PRODUCCIONES (0,N) *basada en* OBRAS (1,1) | `producciones.fk_obra` (nullable: not every production adapts a work) | `FOREIGN KEY … ON DELETE SET NULL`; `obras.tipo_obra IN ('Libro','Comic','Manga','Otro')` |
| OBRAS (1,N) *crean/escriben* AUTORES (1,N) | Junction table `obra_autor(fk_obra, fk_autor)` | Composite `PRIMARY KEY` |
| Composite attribute *nombre completo* | `nombre`, `apellido_paterno`, `apellido_materno` | `NOT NULL` except `apellido_materno` |

**Specializations.** Both hierarchies are disjoint (d) and partial (p).

- *USUARIOS → USUARIO_ESTANDAR / USUARIO_PREMIUM.* The supertype is `usuarios`. The subtypes are rows of
  `tipo_usuario` (1 Standard, 2 Premium), which hold the subtype attributes `limite_resenias`,
  `publicidad`, `dias` and `paga`. *Disjoint* is guaranteed because each user has exactly one
  `fk_tipo_usuario`. The PREMIUM-only relationship with PAGOS is enforced by the application:
  `RegistroController` only sends `fk_tipo_usuario = 2` to `/pago`.
- *PRODUCCIONES → PELICULAS / SERIES.* Single-table representation with the discriminator
  `tipo_produccion`. `duracion_minutos` belongs to films and `temporadas` to series.
  - *Disjoint* is guaranteed because each row has exactly one value, restricted by
    `CHECK tipo_produccion IN ('Pelicula','Serie')`.
  - The deployed column is `NOT NULL`, so every production is a film or a series. In practice the
    hierarchy is *total*, although the EER marks it *partial (p)*.
  - The database does not check that a film leaves `temporadas` empty. A `CHECK` such as
    `(tipo_produccion = 'Pelicula' AND temporadas IS NULL) OR (tipo_produccion = 'Serie' AND duracion_minutos IS NULL)`
    would enforce it.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| ![ER diagram](docs/img/parcial-1/01-er.png) | Entities, relationships and cardinalities |
| ![EER diagram](docs/img/parcial-1/EER.jpeg) | Specializations (d, p) of users and productions |
| ![Relational model](docs/img/parcial-1/modelo-relacional.jpeg) | 11 tables with keys and foreign keys |
| ![Public landing page](docs/img/parcial-1/04-landing-publica.png) | Published page at [monse-teran.github.io/PRACTICA-1_BASE-DE-DATOS](https://monse-teran.github.io/PRACTICA-1_BASE-DE-DATOS/) |

## Partial 2

- **Public application connected to the DBMS.** [Registration](https://lumina-omega-lemon.vercel.app/registro)
  → `POST /registro` → `RegistroController::guardar` validates the form and inserts into `usuarios`
  (password hashed with bcrypt). Premium accounts continue to `/pago`, which inserts into `pagos`.
  [Catalogue](https://lumina-omega-lemon.vercel.app/catalogo) reads `producciones`, `playlists`,
  `playlist_cancion` and `canciones`.
- **Architecture.** ![Deployment diagram](docs/arquitectura.png) ([SVG](docs/arquitectura.svg),
  [Mermaid source](docs/arquitectura.mmd)). The browser reaches `lumina-omega-lemon.vercel.app` over
  HTTPS. Vercel provides DNS, TLS and the entry point, and runs Laravel 12 on PHP 8.3, which connects
  to PostgreSQL in Neon through `pdo_pgsql` over TLS. Credentials are Vercel environment variables and
  are not in the repository. In development, PostgreSQL runs in Docker.
- **Schema.** [DDL](sql/schema.sql), identical to the production database in Neon (PostgreSQL 18.7). The registration flow uses `usuarios` (PK `id`, unique `correo`),
  `tipo_usuario` (FK `fk_tipo_usuario`) and `pagos` (FK `fk_usuario`).
- **Normalization.** NORMALIZATION_DECISION_FROM_PRACTICES_6_8 <!-- e.g. separating tipo_usuario from
  usuarios: dependencies, candidate keys, 3NF justification, BCNF check, and the query compared in RelaX and SQL -->
- **Verification.** [`sql/verify.sql`](sql/verify.sql), query 1 (by e-mail) and query 2 (by `id`).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| ![Public application entry screen](docs/img/parcial-2/01-app-entrada.png) | Catalogue with the public URL visible |
| ![Registration flow](docs/img/parcial-2/02-app-registro.png) | Test user submitted and success message |
| ![Backend connection to the DBMS](docs/img/parcial-2/03-backend-sgbd.png) | Neon dashboard or Vercel logs, with credentials hidden |
| ![SELECT for the same record](docs/img/parcial-2/04-select-registro.png) | `usuarios` row with the same e-mail and `id` |

![Architecture diagram](docs/arquitectura.png) (attached separately).

## Partial 3

- **Finished application.** [Catalogue](https://lumina-omega-lemon.vercel.app/catalogo) and
  [registration](https://lumina-omega-lemon.vercel.app/registro), source at
  [`P3_COMMIT`](https://github.com/Monse-Teran/lumina/tree/P3_COMMIT). The final version keeps the
  Partial 1 model and the Partial 2 data flow. It adds standard and premium registration with a
  simulated payment, and the soundtrack playlists of each production with Spotify links.
- **Reproduction.** [`sql/schema.sql`](sql/schema.sql) and [`sql/verify.sql`](sql/verify.sql).
  - *Valid registration:* create `prueba.lumina+p3@example.com`, then run queries 1–3.
  - *Rejected operation:* register the same e-mail again. Laravel rejects it with `unique:usuarios,correo`,
    and the database also rejects it with `usuarios_correo_key` (query 6).
- **Final models.** The deployed schema matches the Partial 1 relational model: 11 tables, same columns
  and keys ([relational model](docs/img/parcial-1/modelo-relacional.jpeg), [DDL](sql/schema.sql)). The two
  differences from the EER, the total production hierarchy and the unenforced (0,1) playlist, are
  documented above.
- **Demo.** [YouTube demo](ORIGINAL_YOUTUBE_URL).

### Evidence for Partial 3

| Screenshot | What it verifies |
| --- | --- |
| ![Public entry screen](docs/img/parcial-3/01-inicio.png) | Catalogue of films and series at the public URL |
| ![Registration](docs/img/parcial-3/02-registro.png) | Standard account created successfully |
| ![Premium payment](docs/img/parcial-3/03-pago.png) | Simulated payment and premium welcome message |
| ![Soundtrack playlist](docs/img/parcial-3/04-playlist.png) | Songs in order, with Spotify links (playlist_cancion ⋈ canciones) |
| ![Validation](docs/img/parcial-3/05-validacion.png) | Duplicate e-mail rejected |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| López Terán Monserrat | Database design, tables and relationships, PostgreSQL–Laravel integration | [Commits](https://github.com/Monse-Teran/PRACTICA-1_BASE-DE-DATOS) |
| Mata López Jennifer | User interface design, film and series catalogue, Blade and Bootstrap views | [Commits](https://github.com/Monse-Teran/PRACTICA-1_BASE-DE-DATOS) |
| Ramos Padrón Jesús Emmanuel | System features, testing, configuration and deployment | [Commits](https://github.com/Monse-Teran/PRACTICA-1_BASE-DE-DATOS) |

**HTTPS fix (Partial 3).** Behind Vercel the forms posted to `http://`, and Chrome warned that the form
was not secure. `bootstrap/app.php` now trusts the proxy headers, and production forces `https` URLs.

Credits: Laravel (MIT), Bootstrap (MIT), SweetAlert2 (MIT). Film posters and song links belong to their
owners and are used for academic, non-commercial purposes.

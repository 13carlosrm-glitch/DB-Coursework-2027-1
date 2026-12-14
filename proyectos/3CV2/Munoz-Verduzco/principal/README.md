# Assigned project · Seismic Data Geosciences

<!-- Replace the placeholder links and paths with your team's work. -->

## Run and verify

- **Tested environment.** TODO_CONFIRM: DBMS and version, stack and ports used to run the assigned project on our computers (both team members run it locally).
- **Setup.** TODO_CONFIRM: exact commands to start the assigned system, load data, and verify the improvements.
- **Submitted revision.** Link the [fork at the submitted commit or tag](TODO_FORK_AT_COMMIT_URL) and the upstream revision (TODO_COMMIT_OR_TAG_URL).
- **Public demo.** TODO_CONFIRM: GitHub Pages of the project if it has one, and how to reproduce the features that need the backend.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Link the [original repository](https://github.com/gabrielhuav/Seismic_Data_Geosciences) and the [commit or tag you downloaded](TODO_COMMIT_OR_TAG_URL). Link your [fork](TODO_FORK_URL) if you used one.
- **Original reading.** Link the [original article](TODO_ARTICLE_URL). Identify its title, authors, and DOI or publication source, cite it in APA 7, and explain the problem, data, model, and result your team identified.
- **Reconstructed model.** Link the [EER domain model and its correspondence with the published schema](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica3/proyecto-asignado/comparacion-eer-relacional.pdf) if you documented them in the practices.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, and DOI if available, or the publication source |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Project location and the commit or tag downloaded |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Project files on the computer |
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Where the repository or article shows or describes the data and database |

## Partial 2

- **Updated article.** Link the [updated manuscript](TODO_MANUSCRIPT_R3_URL) and cite the version you used in APA 7. Link the corresponding code and data revision. Compare the problem, data, method, and result with the reading from Partial 1.
- **Local clones.** Each team member clones the repository on their own computer and provides a screenshot identified with their GitHub username.
- **Relational algebra and SQL.** Link the [three queries from the backend or documentation](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/algebra.md). Provide the question, algebraic expression, operator tree, runnable SQL, and results from the database you set up.
- **Relational model or normalization.** Link the [relational model or normalization analysis](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/normalizacion.md). If you document the warehouse's normalization, identify the normal form of each dimension, the transitive dependencies it retains, and how those dependencies support analysis.
- **Proposed improvements.** Link the [issues for the proposed improvements](TODO_ISSUES_URL). For each, describe the limitation, proposed change, and how you would verify it.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Identity and version of the manuscript used |
| [Repository cloned by jcmj3256-collab](docs/img/parcial-2/clon-jcmj3256-collab.png) | Repository cloned on this team member's own computer |
| [Relational algebra query and result](docs/img/parcial-2/consulta-01.png) | Executed expression and its result |
| [Relational model or normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Project schema or analysis of the normal forms |

| [Repository cloned by FERVERDZ18](docs/img/parcial-2/clon-FERVERDZ18.png) | Repository cloned on this team member's own computer |
| [Relational algebra query 2 and result](docs/img/parcial-2/consulta-02.png) | Executed expression and its result |
| [Relational algebra query 3 and result](docs/img/parcial-2/consulta-03.png) | Executed expression and its result |

The three queries (A: rows per catalog, B: mww magnitude statistics, C: members of exact-copy groups) are in [algebra.md, Exercise 2.3](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/algebra.md) with their operator trees.

## Partial 3

- **Implementation.** Both improvements change the in-browser SQL explorer of Seismic_Data_Geosciences, starting from upstream revision `61bdf73`. Each one is a separate commit in our [fork](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences).
  1. **Indexes and query plans** ([issue](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/issues/1), [commit](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/commit/7fbbe896f3ceedb82f540850ae2d00124e192cf2)). The SQLite snapshot only indexed `catalogue_id` and `year`, so queries that filter by `mag_type` (including the built-in "Summarize mww magnitudes" example) or by `mag` scanned every record. We added indexes on `records(mag_type)`, `records(mag)` and `exact_membership(representative_key, group_key)`, and the explorer now accepts the read-only `EXPLAIN QUERY PLAN` prefix so users can see whether a query scans or uses an index. A new example, "Show the query plan (indexes)", demonstrates it.
  2. **Browser cache of the built snapshot** ([issue](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/issues/2), [commit](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/commit/9020ce2de828c317e3a86b56d9d8f4b8f14464b5)). The page rebuilt the whole SQLite database every time it was opened. The worker now stores the finished database in IndexedDB, keyed by a SHA-256 of the selection evidence the page already produces (source-file hashes, filters, geography, grouping and ordered event identifiers). Before reuse, the cached file must match the selection's row counts, the expected indexes and a spread sample of 64 rows; any mismatch or storage error falls back to a normal rebuild. At most two snapshots are kept, and the panel reports whether the tables were built or opened from the cache.
- **Verification.**
  - Improvement 1: `node scripts/benchmark_sql_indexes.cjs` loads the three packaged catalogues into the same engine (sql.js) and runs each query with and without the new indexes. It stops if the results differ. Median of 25 runs, 262,942 records:

    | Query | Rows | Before (ms) | After (ms) | Speed-up | Plan before | Plan after |
    | --- | --- | --- | --- | --- | --- | --- |
    | Example "Summarize mww magnitudes" | 1 | 33.64 | 0.59 | 57x | `SCAN records USING INDEX records_catalogue` | `SEARCH records USING INDEX records_mag_type (mag_type=?)` |
    | Strong and shallow (mag >= 6, depth < 30 km) | 194 | 26.68 | 0.80 | 33x | `SCAN records` | `SEARCH records USING INDEX records_mag (mag>?)` |
    | Join with catalogs (mag >= 6) | 450 | 27.60 | 0.93 | 30x | `SCAN r` | `SEARCH r USING INDEX records_mag (mag>?)` |

    The cost is about 0.4 s more when the tables are built, once per selection.
  - Improvement 2: Chromium, default selection of all catalogues (287,936 records), same query (`COUNT(*)` and `AVG(mag)` for `mww`, identical answer in every run). "Worker import" is the time to have the tables ready; "Ready" also includes sending the rows to the worker, which did not change.

    | Version | Visit | Cache | Worker import (ms) | Ready (ms) |
    | --- | --- | --- | --- | --- |
    | Upstream `61bdf73` | 1st / 2nd / 3rd | none | 2,404 / 2,395 / 2,148 | 4,038 / 4,136 / 3,798 |
    | With improvements | 1st | miss, saved | 3,140 | 4,577 |
    | With improvements | 2nd / 3rd (after reload) | hit | 819 / 837 | 2,381 / 2,569 |

    Reopening a selection is about 2.8 times faster in the worker and about 1.6 times faster end to end. The first visit is about 0.5 s slower, because it also builds the indexes, computes the key and saves the file (about 142 MB in the browser's storage).
  - Tests: `tests/test_sql_explorer.cjs` adds checks that the indexes are used, that `EXPLAIN` cannot modify data or run a second statement, that the cache key ignores volatile fields but changes with the selection, and that a cached file reopens read-only with the same answers and is rejected when the rows differ. All 31 JavaScript test files of the project pass after each commit.
- **Final models.** The data model did not change; only indexes were added to the in-browser database.
- **Demo.** [Submitted revision](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/commit/9020ce2de828c317e3a86b56d9d8f4b8f14464b5), [complete project demo on YouTube](TODO_YOUTUBE_URL). If one video covers both projects, link to the timestamp where the assigned project's demo starts.

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| [1 · Indexes and query plans](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/issues/1) | [Commit](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/commit/7fbbe896f3ceedb82f540850ae2d00124e192cf2) | [Query plan using the new index](docs/img/parcial-3/mejora-01.png) | [Before-and-after benchmark](docs/img/parcial-3/mejora-01-benchmark.png) · [script](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/blob/9020ce2de828c317e3a86b56d9d8f4b8f14464b5/scripts/benchmark_sql_indexes.cjs) |
| [2 · Browser cache of the SQL snapshot](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/issues/2) | [Commit](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/commit/9020ce2de828c317e3a86b56d9d8f4b8f14464b5) | [Tables opened from the cache](docs/img/parcial-3/mejora-02-cache.png) | [First visit, tables built and saved](docs/img/parcial-3/mejora-02-primera-vez.png) · [tests](https://github.com/jcmj3256-collab/Seismic_Data_Geosciences/blob/9020ce2de828c317e3a86b56d9d8f4b8f14464b5/tests/test_sql_explorer.cjs) |

Each screenshot shows the improvement in use; the tables above hold the reproducible before-and-after results, and the benchmark script and tests are linked in the last column.

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| José Carlos Muñoz Jaimes (@jcmj3256-collab) | TODO_CONFIRM: database download and local setup, relational algebra and normalization (Practices 6-8) | TODO_COMMITS_URL |
| Fernando García Verduzco (@FERVERDZ18) | TODO_CONFIRM | TODO_COMMITS_URL |

Original project: [gabrielhuav/Seismic_Data_Geosciences](https://github.com/gabrielhuav/Seismic_Data_Geosciences) and its authors; articles by Villa Vargas and Hurtado Avilés (manuscript R3) and "Cuando México tiembla" (Azcatl; Villa, Hurtado, Climent). Generative AI: we used Claude (Anthropic) to help explain concepts, draft SQL and Markdown, and check results.

# Assigned project · Sismos (*Seismic Data Geosciences*)

## Run and verify

- **Tested environment.** Browser-native static observatory running SQLite via WebAssembly (`sql.js` 1.13.0) + Web Workers, Python `3.10+` (`numpy`) for catalog verification & Improvement 2 evaluation, and Node.js LTS for `.cjs` unit tests and Improvement 1 SQL benchmark. Also verified on PostgreSQL 15 (`sismos_p4_5` dimensional warehouse, `319,592` rows in `dim_sismos`/`dim_tiempo` and `196,576` facts in `fact_impacto_sismos_imputed`).
- **Setup.**
  ```bash
  git clone https://github.com/AlooXoX/Seismic_Data_Geosciences.git
  cd Seismic_Data_Geosciences
  python scripts/build_catalogs.py --verify-only
  python scripts/refresh_sequence_assets.py --check
  python scripts/check_links.py --scope artifact
  python -m http.server 8787 --bind 127.0.0.1 --directory system/dist
  ```
  Run automated improvement checks:
  ```bash
  node tests/test_sql_explorer.cjs
  node entrega-parcial/mejoras/benchmark_mejora1.cjs
  node tests/test_sequence_nearest_parent.cjs
  python entrega-parcial/mejoras/evaluar_mejora2.py
  ```
- **Submitted revision.** [Fork `AlooXoX/Seismic_Data_Geosciences` at commit `2557a14`](https://github.com/AlooXoX/Seismic_Data_Geosciences/tree/2557a14) (upstream: [`gabrielhuav/Seismic_Data_Geosciences`](https://github.com/gabrielhuav/Seismic_Data_Geosciences)).
- **Public demo.** [GitHub Pages (`alooxox.github.io/Seismic_Data_Geosciences`)](https://alooxox.github.io/Seismic_Data_Geosciences/). Open **Explorador SQL** (`countries`, `admin1_regions`, `candidate_pairs`) for Improvement 1, or **Secuencias entre catálogos** (`w por tramo (4.5–5.2 / >5.2) + incertidumbre ComCat · Mejora 2`) for Improvement 2.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** [Original repository (`Seismic-Data-Visualization-System`)](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) · [Downloaded revision (`5010bf5`)](https://github.com/AlooXoX/Seismic-Data-Visualization-System/tree/5010bf5a01a105742e5b2e679a73ad96817f6776) · [Team fork (`AlooXoX/Seismic-Data-Visualization-System`)](https://github.com/AlooXoX/Seismic-Data-Visualization-System).
- **Original reading.** Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. *AZCATL Revista de Divulgación de la Ciencia, la Ingeniería y la Innovación*, 4(6), 28–33. https://doi.org/10.24275/AZC2026E1004 ([PDF summary in repo](https://github.com/ZoulessAG/practica1-bd/blob/main/practica2/articulos/articulo1-sismos.md)).
- **Reconstructed model.** [EER domain model and correspondence with published dimensional schema](https://github.com/ZoulessAG/practica1-bd/blob/main/practica2/proyecto-asignado/correspondencia-con-el-esquema.pdf).

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/evidencias/manuscrito-r3.png) | Article metadata, authors, and DOI/source |
| [Original repository and revision](https://github.com/AlooXoX/Seismic-Data-Visualization-System/tree/5010bf5a01a105742e5b2e679a73ad96817f6776) | Upstream repository and downloaded commit `5010bf5` |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Local project files and running observatory |
| [Source, data, or schema](docs/img/parcial-2/modelo-o-normalizacion.png) | Dimensional schema (`dim_sismos`, `dim_zonas`, `dim_economia`, `dim_tiempo`, `fact_impacto_sismos_imputed`) |

## Partial 2

- **Updated article.** Villa Vargas, J. M., & Hurtado Avilés, G. (2026). *A browser-based seismic data observatory for detecting and comparing earthquake sequences across North American catalogues* [Manuscript R3]. https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/main/paper/manuscript/out/Seismic_CG_manuscript_R3.pdf (code & data archive: https://doi.org/10.5281/zenodo.24361244). Introduces browser `sql.js` WebAssembly execution and spherical KD-tree acceleration (`524.037 s -> 5.924 s`, `88.46×` speedup on `170,880` SSN events).
- **Local clones.** Captured on all 4 team members' computers (`ZoulessAG`, `AlooXoX`, `alcatel04`, `ElSlowee`).
- **Relational algebra and SQL.** [Three warehouse queries, operator trees, and SQL/RelaX parity](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/consultas.md).
- **Relational model or normalization.** [Dimensional normalization analysis](https://github.com/ZoulessAG/practica1-bd/blob/main/practica6-8/almacen-y-formas-normales.md) (`dim_zonas` and `dim_economia` intentionally kept in 2FN with transitive geographic dependencies to eliminate multi-hop joins in OLAP aggregations).
- **Proposed improvements.** [Article analysis and proposals (`articulo-mejoras.md`)](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/articulo-mejoras.md) and [team GitHub issues (`#2–#14`)](https://github.com/ZoulessAG/practica1-bd/issues).

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | R3 manuscript version and observatory workflow |
| [Repository cloned by ZoulessAG](docs/img/parcial-2/clon-ZoulessAG.png) | Local clone on Ian Andrew Aguilar García's computer |
| [Repository cloned by AlooXoX](docs/img/parcial-2/clon-AlooXoX.png) | Local clone on Alondra Quintanar Sánchez's computer |
| [Repository cloned by alcatel04](docs/img/parcial-2/clon-alcatel04.png) | Local clone on Joel Sánchez Palma's computer |
| [Repository cloned by ElSlowee](docs/img/parcial-2/clon-ElSlowee.png) | Local clone on Kevin Edú Vega Treviño's computer |
| [Relational algebra query 1](docs/img/parcial-2/consulta-01.png) | Selection + projection query & result |
| [Relational algebra query 2](docs/img/parcial-2/consulta-02.png) | Aggregation & grouping query & result |
| [Relational algebra query 3](docs/img/parcial-2/consulta-03.png) | Set difference query & result |
| [Normalization analysis](docs/img/parcial-2/modelo-o-normalizacion.png) | Star-schema dimensions and normal forms |

## Partial 3

- **Implementation.**
  1. **Improvement 1 ([tag `v-mejora-1`](https://github.com/AlooXoX/Seismic_Data_Geosciences/releases/tag/v-mejora-1)):** Added read-only normalized lookup tables `countries` (`50`), `admin1_regions` (`747`), and `candidate_pairs` (`2,989` SSN–ComCat pairs) with foreign keys (`PRAGMA foreign_keys = ON`) and composite index `records_country_year_mag` in `system/dist/sql-explorer.js`, `app.js`, and `sql-panel.js`.
  2. **Improvement 2 ([tag `v-mejora-2`](https://github.com/AlooXoX/Seismic_Data_Geosciences/releases/tag/v-mejora-2)):** Extended Zaliapin–Ben-Zion metric & spherical KD-tree lower bound (`system/dist/sequences/nearest-parent.js`) to support piecewise stratified magnitude weight (`w_low = 1.3266` for `4.5 <= M <= 5.2`, `w_high = 0.95` for `M > 5.2`) plus `horizontalError` bipartite uncertainty labeling (`alta`, `media`, `borde_de_ventana`).
- **Verification.**
  - Improvement 1 (`287,936` records): `0` foreign-key violations (`PRAGMA foreign_key_check`), `EXPLAIN QUERY PLAN` switches to `records_country_year_mag`, median latency drops from `79.420 ms` to **`10.326 ms` (`7.69×` speedup, `-87.0%`)** across 60 runs ([`resultados_mejora1.json`](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/mejoras/resultados_mejora1.json)).
  - Improvement 2 (`889` SSN–ComCat pairs + `60` synthetic ETAS catalogs): global role agreement rises from `51.52%` (`κ = 0.2645`) to **`87.40%` (`κ = 0.7745`)**, representative Jaccard rises from `0.3119` to **`0.4370`**, and ETAS matching accuracy improves from `96.02%` to **`96.78%`** ([`resultados_mejora2.json`](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/mejoras/resultados_mejora2.json)).
- **Demo.** [Full verification report (`mejoras-implementadas.md`)](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/mejoras-implementadas.md) · [YouTube demo](https://www.youtube.com/watch?v=Z_7UMVTjtz4) · [Team presentation (Canva)](https://www.canva.com/design/DAHdp3xQMeM/RifKg2g5P87T3l1Y393pcw/edit) · [Three analytical OLAP window queries on `sismos_p4_5`](https://github.com/ZoulessAG/practica1-bd/blob/main/practica9-12/consultas-sismos/sismos-analiticas.sql).

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| Geographic dimensions (`countries`, `admin1_regions`, `candidate_pairs`) & composite index | [Tag `v-mejora-1`](https://github.com/AlooXoX/Seismic_Data_Geosciences/tree/v-mejora-1) | [SQL Join & candidate pairs](docs/img/parcial-3/mejora-01.png) | [`benchmark_mejora1.cjs` (`7.69×` speedup)](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/mejoras/benchmark_mejora1.cjs) |
| Stratified magnitude weight `w` & ComCat `horizontalError` uncertainty matching | [Tag `v-mejora-2`](https://github.com/AlooXoX/Seismic_Data_Geosciences/tree/v-mejora-2) | [Stratified `w` & before/after panel](docs/img/parcial-3/mejora-02.png) | [`evaluar_mejora2.py` (`87.40%` agreement)](https://github.com/AlooXoX/Seismic_Data_Geosciences/blob/main/entrega-parcial/mejoras/evaluar_mejora2.py) |

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Alondra Quintanar Sánchez (`AlooXoX`) | Fork setup, GitHub Pages deployment, Partial 2 queries/analysis, Improvement 1 & 2 implementation + benchmarks | [Commits in fork](https://github.com/AlooXoX/Seismic_Data_Geosciences/commits/main) |
| Ian Andrew Aguilar García (`ZoulessAG`) | Local clone, Practice 9–12 three OLAP window queries (`sismos_p4_5` vs R3), portfolio integration | [OLAP queries](https://github.com/ZoulessAG/practica1-bd/blob/main/practica9-12/consultas-sismos/sismos-analiticas.sql) |
| Joel Sánchez Palma (`alcatel04`) | Local clone, Practice 3 schema change (`cambio-alcatel04.sql`), R3 manuscript review | [Schema change](https://github.com/ZoulessAG/practica1-bd/blob/main/practica3/proyecto-asignado/cambios/cambio-alcatel04.sql) |
| Kevin Edú Vega Treviño (`ElSlowee`) | Local clone, Practice 3 schema change (`cambio-Elslowee.sql`), SQL/algebra queries | [Schema change](https://github.com/ZoulessAG/practica1-bd/blob/main/practica3/proyecto-asignado/cambios/cambio-Elslowee.sql) |

Original observatory & datasets by José Manuel Villa Vargas and Gabriel Hurtado Avilés (`gabrielhuav/Seismic_Data_Geosciences`, MIT License for software; SSN & USGS ComCat public catalogs). Generative AI tools were disclosed in the team repositories.

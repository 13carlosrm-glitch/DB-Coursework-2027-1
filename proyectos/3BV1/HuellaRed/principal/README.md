# Assigned project · Seismic Data Visualization System

## Run and verify

[Submitted fork · 5d50d9c](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/tree/5d50d9c0a07c7f3507bfa9429c35ae10474c430b) · [Upstream baseline](https://github.com/gabrielhuav/Seismic-Data-Visualization-System/tree/8569667cf4f46fab640dba3f82a7b324ca7efaf7) · [Setup and data terms](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/README.md) · [Local Compose override](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/compose.r3.yml)

Use Git, Docker Desktop with Linux containers, current Compose v2 supporting !override and !reset, and Python 3.10+. Start from a fresh checkout. The local override binds Apache to loopback and keeps PostgreSQL 17 inside Docker. The historical stack uses demonstration credentials. Keep it off public networks.

~~~sh
git clone --branch mejora-12-comparador-r3 https://github.com/GaelZamudio/Seismic-Data-Visualization-System.git
cd Seismic-Data-Visualization-System
git checkout --detach 5d50d9c0a07c7f3507bfa9429c35ae10474c430b
docker compose -f docker-compose.yml -f compose.r3.yml up --build -d --wait
python comparador/load.py
python comparador/verify.py
~~~

Allow several minutes to import the six historical files. The loader verifies the frozen SSN file before loading a separate schema. Open http://127.0.0.1:18089/vista.html and choose **Comparar periodos · R3**. The [authors’ public observatory](https://gabrielhuav.github.io/Seismic_Data_Geosciences/) is a separate browser application. Our saved reports need PHP 8.2, Apache and PostgreSQL.

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

[Original repository](https://github.com/gabrielhuav/Seismic-Data-Visualization-System) · [Downloaded revision](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/tree/8569667cf4f46fab640dba3f82a7b324ca7efaf7) · [Startup report](https://github.com/GaelZamudio/practica-2-eer/blob/81b948eae10f0674619ff5c5bbad13b6b77debbb/docs/proyecto-asignado/levantamiento.md) · [Reading notes](https://github.com/GaelZamudio/practica-2-eer/blob/81b948eae10f0674619ff5c5bbad13b6b77debbb/docs/articulos/Resumenes.pdf) · [Presentation](https://github.com/GaelZamudio/practica-2-eer/blob/81b948eae10f0674619ff5c5bbad13b6b77debbb/docs/exposicion/presentacion.pdf)

Villa Vargas, J. M., Hurtado Avilés, G., & Climent Hernández, J. A. (2026). Cuando México tiembla: la historia contada por los datos. *AZCATL Revista de Divulgación en Ciencias, Ingeniería e Innovación, 4*(6), 28–33. [DOI 10.24275/AZC2026E1004](https://doi.org/10.24275/AZC2026E1004)

The original article asks how non-specialists can explore Mexico’s earthquake catalogue. A web map connects SSN observations to INEGI demographic and economic context. In our [reconstructed model](https://github.com/GaelZamudio/practica-2-eer/blob/81b948eae10f0674619ff5c5bbad13b6b77debbb/docs/proyecto-asignado/eer.jpg), an impact connects event, time, population and economy. The [published DDL](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/sql/00-datawarehouse_tables.sql) implements those references in fact_impacto_sismos_imputed. An event without a linked impact can disappear from an inner join. The result is a visual exploration of recorded events, not a prediction.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [AZCATL · title, authors and DOI](docs/img/parcial-1/01-articulo-original.png) | Publisher record for the original reading |
| [Upstream · 8569667](docs/img/parcial-1/02-repositorio-revision.png) | Repository and revision selector |
| [Local checkout · Gael](docs/img/parcial-1/03-carpeta-descargada.png) | Git metadata, source, SQL and Compose in the local clone |
| [State population in pgAdmin](docs/img/parcial-1/04-fuente-datos-esquema.png) | Census fields in dim_zonas |
| [Original map running locally](docs/img/parcial-1/05-mapa.png) | The original browser renders seismic events |

## Partial 2

Villa Vargas, J. M., & Hurtado Avilés, G. (2026). *A browser-based seismic data observatory for detecting and comparing earthquake sequences across North American catalogues* [Manuscript R3]. Instituto Politécnico Nacional. [Assigned PDF](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/paper/manuscript/out/Seismic_CG_manuscript_R3.pdf)

The [pinned project tree](https://github.com/gabrielhuav/Seismic_Data_Geosciences/tree/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f) also includes a later R4. We followed the course link to R3. The [system notes](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/system/README.md) identify 729c86a as the public baseline. R3 asks how parent assignments change across catalogues and algorithms. It compares SSN and USGS ComCat, uses Alaska as a method check and includes Canadian coverage. The authors report identical exhaustive and indexed results in one benchmark, with median time falling from 524.04 to 5.92 seconds. We did not repeat their benchmark.

**Data boundary.** The [raw SSN snapshot](https://github.com/gabrielhuav/Seismic_Data_Geosciences/tree/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/research-data/catalogs/ssn-mx) has 402,082 records through November 6, 2026. Our [file check](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/check.py) found 26,554 events in 2017 by UTC date and 26,563 by local date. Of the UTC records, 4,460 have M ≥ 4. Neither the INEGI measures nor a compatible historical event ID is supplied in that CSV. We keep the original warehouse for the following three practice queries. Its six SQL files have identical Git blobs in the fork and both practice repositories. Counts from this join are not R3 counts.

### Algebra and SQL

[Questions, expressions and trees](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/algebra-sismos.md) · [PHP source references](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/base/sismos/referencias/consultas-origen.md) · [Dimension analysis](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/almacen-y-formas-normales.md)

| Question | Main operation and abbreviated tree, from root to leaves | PostgreSQL 17 | RelaX input |
| --- | --- | --- | --- |
| Population by nonzero state code? | π fields ← σ entidad ≠ 0 ← dim_zonas | [32 rows](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/consultas/sismos/01-consulta.sql) | [5 rows](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/q1.txt) |
| Gross output per named state? | γ name, SUM(output) ← σ name present ← dim_economia | [32 groups](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/consultas/sismos/02-consulta.sql) | [5 groups](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/q2.txt) |
| Which M ≥ 4 events in 2017 have impacts? | π fields ← σ M ≥ 4 and year = 2017 ← (events ⋈ impacts) ⋈ time | [2,880 rows](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/consultas/sismos/03-consulta.sql) | [4 rows](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/q3.txt) |

Paste each inline sample separately into [RelaX](https://dbis-uibk.github.io/relax/). The SQL screenshots show fresh psql runs without personal workstation paths. These reduced checks use non-null values and a projection of the third result. Full SQL includes ordering and null handling. Run the two practice blocks in **separate checkouts** with their default project names.

~~~sh
git clone https://github.com/GaelZamudio/practica-6-7-8-normalizacion.git algebra
cd algebra
git checkout --detach f5cc1321a4443ab9363b1fa272705ec7d0770e6b
docker compose run --build --rm consultas
cd ..
git clone https://github.com/GaelZamudio/bd-practicas-9-12.git analytics
cd analytics
git checkout --detach c802fded18dcca127ec5ba1738bd8785d957e9a8
docker compose run --build --rm tareas desarrollo
~~~

Under the documented business assumptions, zones and economics reach 2NF because derived totals retain arithmetic dependencies. Time reaches 1NF if the instant is a candidate key and month determines quarter. Events reach 2NF because state code determines state name. Stored labels and totals simplify grouping but require consistent updates. In particular, economic entity values should not be treated as validated census keys without a crosswalk.

### Proposed improvements

The [original proposal document](https://github.com/GaelZamudio/practica-2-eer/blob/81b948eae10f0674619ff5c5bbad13b6b77debbb/docs/propuestas/propuestas-de-mejora.pdf) dates to Practice 2. We selected the period option of #12 for the final R3 work. The other ideas are documented for traceability.

| Proposal | Limitation | Change | Verification |
| --- | --- | --- | --- |
| [#3 · Risk priority](https://github.com/GaelZamudio/practica-2-eer/issues/3) | Maps lack a planning rank | Rank comparable zones by exposure | Recompute scores on fixed inputs |
| [#4 · Damage records](https://github.com/GaelZamudio/practica-2-eer/issues/4) | Event fields omit observed damage | Link sourced damage records | Trace each figure to its source |
| [#5 · Plain-language explanations](https://github.com/GaelZamudio/practica-2-eer/issues/5) | Technical fields need context | Store a versioned explanation per event | Check text against data and reject duplicate versions |
| [#8 · State dimension](https://github.com/GaelZamudio/practica-2-eer/issues/8) | Geographic codes differ | Map each source to one state key | Report unmatched keys and compare totals |
| [#9 · Imputation provenance](https://github.com/GaelZamudio/practica-2-eer/issues/9) | Estimated values lack flags | Store method and observation status | Compare observed-only and full measures |
| [#10 · Annual economy](https://github.com/GaelZamudio/practica-2-eer/issues/10) | One snapshot spans many years | Key indicators by state and year | Check two years and missing-year behavior |
| [#11 · Refresh log](https://github.com/GaelZamudio/practica-2-eer/issues/11) | Static imports lack history | Track accepted and rejected rows by load | Import one snapshot twice without duplication |
| [#12 · Period comparison](https://github.com/GaelZamudio/practica-2-eer/issues/12) | Separate reports require manual comparison | Store two periods and metrics, reopen and export | Compare stored results with independent grouped SQL |
| [#13 · Anomalies](https://github.com/GaelZamudio/practica-2-eer/issues/13) | Visual review misses unusual months | Track model, period, zone and score | Recreate features and scores from a fixed training set |

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [R3 · title page excerpt](docs/img/parcial-2/01-articulo-actualizado.png) | Authors and title from the linked R3 PDF |
| [GaelZamudio · local R3 checkout](docs/img/parcial-2/clon-GaelZamudio.png) | Remote, exact commit, sparse checkout and local system README on Gael’s computer |
| [Dimension analysis](docs/img/parcial-2/modelo-o-normalizacion.png) | Functional dependencies retained in dim_sismos |
| [Q1 · state population](docs/img/parcial-2/consulta-01.png) | 32 rows after excluding code zero |
| [Q2 · economic output](docs/img/parcial-2/consulta-02.png) | 32 groups by state name |
| [Q3 · impacts in 2017](docs/img/parcial-2/consulta-03.png) | Joined event, time and impact rows |
| [Q3 · final row count](docs/img/parcial-2/consulta-03-final.png) | 2,880 rows in the filtered join |
| [RelaX · Q1 sample](docs/img/parcial-2/relax-01.png) | Inline relations, operator tree and 5 output rows |
| [RelaX · Q2 sample](docs/img/parcial-2/relax-02.png) | Inline relations, operator tree and 5 output rows |
| [RelaX · Q3 sample](docs/img/parcial-2/relax-03.png) | Inline relations, operator tree and 4 output rows |
| Pending · alejandrotrc11 | Local updated checkout on Alejandro’s computer |
| Pending · pepeluis280807-boop | Local updated checkout on José Luis’s computer |

## Partial 3

**Saved period comparisons.** The original dashboard required separate readings. To isolate the interface change from the dataset change, we established a SQL baseline on the very same R3 rows. We then compared two complete UTC years with reported M ≥ 4, saved the result, reopened the link and checked the CSV against independent SQL.

| Metric | 2017 | 2018 | B − A |
| --- | ---: | ---: | ---: |
| Events | 4,460 | 3,169 | −1,291 |
| Maximum magnitude | 8.2 | 7.2 | −1.0 |
| Mean depth in km | 38.46 | 38.11 | −0.35 |
| Events per 100,000 reference residents | 3.539 | 2.515 | −1.024 |

The denominator is fixed at 126,014,024 residents from the original census dimension. This descriptive rate is not annualized. The loader keeps 17,649 unknown magnitudes as NULL. The threshold excludes them. No regional identifiers are inferred.

[Report code](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/src/comparar.php) · [Loader](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/load.py) · [Editable model and rendered view](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/model.md) · [DDL](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/schema.sql) · [Automated checks](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/verify.py)

The R3 event relation and saved snapshots are independent additions. No original fact or dimension was replaced. A saved report stores the criteria, results, source and timestamp. Its URL reopens that snapshot on the same server.

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| [#12 · period comparison](https://github.com/GaelZamudio/practica-2-eer/issues/12) | [5d50d9c](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/commit/5d50d9c0a07c7f3507bfa9429c35ae10474c430b) | [SQL baseline](docs/img/parcial-3/mejora-01-antes.png) · [Reopened report](docs/img/parcial-3/mejora-01.png) | [Independent check](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/comparador/verify.py) |
| Additional practice · domain checks | [a7fee](https://github.com/GaelZamudio/practica-4-y-5-implementacion/commit/a7feeab5b164dadbd64c30deb343c20dfb747a33) | [Same 12 inputs](docs/img/parcial-3/mejora-02.png) | 0 → 14 checks, 12 accepted → 12 rejected |

**Repeat the domain test.** In the analytics environment, make two fresh copies of sismos_p912 with names containing copia. Use psql to run section 4 alone on the first and the entire [Practice 4 script](https://github.com/GaelZamudio/practica-4-y-5-implementacion/blob/3314d08ad297ee54d096a7aaf12579be162b1682/practica-4/proyecto-asignado/restricciones_dominio_sismos.sql) on the second. The exception blocks undo each attempted write. This additional exercise targets the original five tables.

**Earlier prototypes.** On an isolated original warehouse, start a transaction and apply [Alejandro’s explanation DDL](https://github.com/GaelZamudio/practica-3-eer-a-relacional/blob/89fffdb92ebc0aff9ee5e3094b494635556814cb/proyecto-asignado/cambios/cambio-alejandrotrc11.sql) and [Gael’s anomaly DDL](https://github.com/GaelZamudio/practica-3-eer-a-relacional/blob/89fffdb92ebc0aff9ee5e3094b494635556814cb/proyecto-asignado/cambios/cambio-gael.sql). Join the sample records to dim_sismos and dim_zonas, then roll back. Each script inserts two examples. Zone IDs 12 and 20 resolve to Hidalgo and Puebla, conflicting with the comments. These scripts demonstrate storage only. They do not generate explanations or train a detector.

**Practices 9–12.** [Annual changes, state shares and monthly cumulative totals](https://github.com/GaelZamudio/bd-practicas-9-12/blob/c802fded18dcca127ec5ba1738bd8785d957e9a8/practica9-12/almacen.md) use the original dimensions. In 2017 the total is 26,563 and Oaxaca contributes 13,213 (49.7%). The dimension join assumes aligned identifiers, verified for all 196,576 linked facts. Development mode leaves the separate University exercise pending.

#### Comparison and supporting results

| Screenshot | What it verifies |
| --- | --- |
| [Independent R3 aggregation](docs/img/parcial-3/mejora-01-antes.png) | Independent SQL baseline by UTC year |
| [Saved R3 comparison](docs/img/parcial-3/mejora-01.png) | Same two years, side by side with differences, save and CSV |
| [Domain checks · before and after](docs/img/parcial-3/mejora-02.png) | 12 invalid writes accepted before and rejected after |
| [Schema prototypes · transaction log](docs/img/parcial-3/prototipos.png) | Two sample rows per feature followed by rollback |
| [R3 · verified SSN snapshot](docs/img/parcial-3/catalogo.png) | Record counts and SHA-256 from check.py |
| [Automated verification](docs/img/parcial-3/pruebas.png) | Independent metric checks, CSV, reopening and error handling |

**YouTube demo** · Pending recording and access check.

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| Zamudio Monroy Gael Armando | Local setup, anomaly schema and query integration. Authorized the AI-assisted period comparison | [77083](https://github.com/GaelZamudio/practica-2-eer/commit/77083129b8c8b47c04a1d391a5e1838db1afcba3) · [11b72](https://github.com/GaelZamudio/practica-3-eer-a-relacional/commit/11b720939a36d637162edaa21ecadcd66b58cbe7) · [Integration](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/base/sismos/referencias/consultas-origen.md) |
| Rojas Castro Alejandro Tonatiuh | Explanation schema, three algebra queries and three analytical queries | [49414](https://github.com/GaelZamudio/practica-3-eer-a-relacional/commit/4941419d75356861556d872115633676b5e0cb8c) · [Algebra](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/algebra-sismos.md) · [Analytics](https://github.com/GaelZamudio/bd-practicas-9-12/blob/c802fded18dcca127ec5ba1738bd8785d957e9a8/practica9-12/almacen.md) |
| Espinosa Ramirez José Luis | Warehouse EER, dimensional normalization and domain checks | [d3ca1](https://github.com/GaelZamudio/practica-2-eer/commit/d3ca1349a64b33aead4652f27b00c3c15a56bc74) · [Normal forms](https://github.com/GaelZamudio/practica-6-7-8-normalizacion/blob/f5cc1321a4443ab9363b1fa272705ec7d0770e6b/practica6-8/almacen-y-formas-normales.md) · [a7fee](https://github.com/GaelZamudio/practica-4-y-5-implementacion/commit/a7feeab5b164dadbd64c30deb343c20dfb747a33) |

The upstream visualization is distributed under the [MIT license](https://github.com/GaelZamudio/Seismic-Data-Visualization-System/blob/5d50d9c0a07c7f3507bfa9429c35ae10474c430b/LICENSE). Earthquake data are credited to SSN, Instituto de Geofísica, UNAM (DOI 10.21766/SSNMX/EC/MX), population and economy to INEGI. [SSN terms](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/61bdf734d72bef9e43b2efb8d6c7c472b3b6576f/research-data/catalogs/ssn-mx/TERMS.txt) apply separately. Claude and Codex assisted with practice preparation. OpenAI Codex implemented the period comparison at Gael’s direction and assisted with testing, documentation and evidence collection.

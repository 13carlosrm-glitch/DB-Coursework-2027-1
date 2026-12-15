# Assigned project · Municipal Public Works Data Warehouse

[Back to the team portfolio](../README.md)

## Partial 1

**Article.** González Casiano, U., Maldonado Mejía, M. T., & Hurtado Avilés, G. (2026). *A Dimensional Data Warehouse for Geospatial Monitoring of Municipal Public Works, with an Evolution Path Toward a Lakehouse Architecture.* Source: <https://github.com/gabrielhuav/PublicMunicipalWorks_DWH>

**Revision reviewed:** commit `59a0f9d` of the original repository (2026-09-02), forked as <https://github.com/lisie02/PublicMunicipalWorks_DWH>.

**Problem and data.** The municipality of Temascaltepec needs to monitor public works (budget, physical and financial progress, delays) by community and month. The repository builds an operational schema and a dimensional warehouse (`warehouse.fact_obra_mensual` with time, region and work dimensions) and fills it with **synthetic** data (seed 42): 1,247 works, 55 communities and 29,928 work-month rows.

![Schema](docs/img/parcial-1/04-fuente-datos-esquema.png)

## Partial 2

- Reproducible build and three analytic queries with window functions (budget by community, monthly facts by quarter, C1–C3 anomalies by year), compared with the figures published by the project: [`practica9-12/almacen.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/almacen.md).
- Relational model of the assigned project: ![Relational model](docs/img/parcial-2/modelo-o-normalizacion.png)
- Analysis of the schema: [`proyecto-asignado/analisis-del-esquema.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/proyecto-asignado/analisis-del-esquema.md), [`proyecto-asignado/comparacion-eer-relacional.md`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/proyecto-asignado/comparacion-eer-relacional.md)
- Proposed improvements: filed as issues of the assigned project.

## Partial 3

**Finding used as the basis for an improvement.** Rebuilding the warehouse with the original generator reproduces every structural figure of the article (1,247 works, 55 communities, $127,400,000, 29,928 rows, 2,156 proposals, 8,723 votes), but the anomaly counts differ (C1 500 vs 519, C2 2,697 vs 2,481, C3 29 vs 24). The generator does not pin its Faker version and samples from lists read without `ORDER BY`, so the synthetic population depends on the environment.

**Change implemented in this delivery:** the Faker version is pinned (`almacen/requirements.txt`) and the build runs in a fixed container, so two rebuilds give identical results (500 / 2,697 / 29). Where it is: [`practica9-12/almacen/`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/almacen); how to run it:

```bash
docker compose --profile almacen up --abort-on-container-exit --exit-code-from almacen-runner almacen-db almacen-runner
```

Output: [`evidencias/3.4-almacen.txt`](https://github.com/lisie02/Practica-1-Modelo-entidad-relaci-n-/blob/503ca2ce86f16077bd51dd8e61615b5c1848ac1a/practica9-12/evidencias/3.4-almacen.txt).

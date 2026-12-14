# Query 4 · Selection over the water warehouse

**Question.** Which neighborhood records of development level ALTO had a billed consumption above 30,000 m³ in bimester 2 of 2019?

**Relational algebra** (RelaX syntax, file [`04-algebra.txt`](04-algebra.txt)):

```text
π alcaldia, colonia, consumo_total (σ anio = 2019 and bimestre = 2 and indice_des = 'ALTO' and consumo_total > 30000 (((fact_consumo_agua ⨝ dim_tiempo) ⨝ dim_ubicacion) ⨝ dim_indice_des))
```

**Operator tree.** Root operator: π. Core operator: σ over three natural joins that follow the star schema (the fact table joins its three dimensions).

```mermaid
flowchart TD
  P["π alcaldia, colonia, consumo_total"] --> S["σ anio=2019 ∧ bimestre=2 ∧ indice_des='ALTO' ∧ consumo_total>30000"]
  S --> J3["⨝ (id_indice_des)"]
  J3 --> J2["⨝ (id_ubicacion)"]
  J3 --> D["dim_indice_des"]
  J2 --> J1["⨝ (id_tiempo)"]
  J2 --> U["dim_ubicacion"]
  J1 --> F["fact_consumo_agua"]
  J1 --> T["dim_tiempo"]
```

**SQL** ([`04.sql`](04.sql)). `DISTINCT` matches the set semantics of relational algebra.

```sql
SELECT DISTINCT u.alcaldia, u.colonia, f.consumo_total
FROM fact_consumo_agua f
JOIN dim_tiempo t ON f.id_tiempo = t.id_tiempo
JOIN dim_ubicacion u ON f.id_ubicacion = u.id_ubicacion
JOIN dim_indice_des d ON f.id_indice_des = d.id_indice_des
WHERE t.anio = 2019 AND t.bimestre = 2
  AND d.indice_des = 'ALTO' AND f.consumo_total > 30000
ORDER BY f.consumo_total DESC;
```

**Result** ([`04-sql.csv`](04-sql.csv)): 15 rows.

| # | alcaldia | colonia | consumo_total (m³) |
| --- | --- | --- | --- |
| 1 | CUAJIMALPA DE MORELOS | PORTAL DEL SOL | 66,650.92 |
| 2 | MIGUEL HIDALGO | GRANADA | 62,553.86 |
| 3 | MIGUEL HIDALGO | CHAPULTEPEC POLANCO (POLANCO) | 60,509.68 |
| 4 | MIGUEL HIDALGO | GRANADA | 48,680.57 |
| 5 | CUAJIMALPA DE MORELOS | LAS TINAJAS | 45,814.32 |
| 6 | CUAJIMALPA DE MORELOS | CORREDOR SANTA FE | 43,780.66 |
| 7 | CUAJIMALPA DE MORELOS | LOMAS DE VISTA HERMOSA | 41,271.43 |
| 8 | COYOACAN | JARDINES DEL PEDREGAL | 36,355.16 |
| 9 | CUAJIMALPA DE MORELOS | CORREDOR SANTA FE | 33,835.98 |
| 10 | CUAJIMALPA DE MORELOS | BOSQUES DE LAS LOMAS | 32,469.27 |
| 11 | MIGUEL HIDALGO | ANZURES | 32,249.48 |
| 12 | MIGUEL HIDALGO | BOSQUES DE LAS LOMAS | 32,218.63 |
| 13 | ALVARO OBREGON | LA LOMA | 31,724.07 |
| 14 | LA MAGDALENA CONTRERAS | SAN JERONIMO ACULCO - LIDICE (PBLO) | 31,014.41 |
| 15 | CUAJIMALPA DE MORELOS | LOMAS DE VISTA HERMOSA | 30,175.19 |

**How it was checked.** PostgreSQL 16 was loaded with the fork's own `ddl/0_schema.sql` and `etl/*.sql` at commit `dd970dc`, whose `warehouse/` folder is unchanged in the submitted commit `6659d7f` (70,886 consumption facts, 4 development levels). The expression ran in the RelaX engine bundled in the team repository (`practica 6_8/relax/vendedor/relax.js`) over a group exported from that database ([`relax-grupo-agua.txt`](relax-grupo-agua.txt)). RelaX and SQL returned the same 15 rows. This check ran in a clean environment, not on a team member's computer: PENDIENTE, repeat it on your machine and add the RelaX and pgAdmin screenshots (`docs/img/parcial-2/consulta-04-relax.png` and `consulta-04-sql.png`).

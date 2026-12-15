# Portafolio de Bases de Datos — 2027-1

- **Grupo:** `3CV4`
- **Equipo / Integrante:** Angel Ignacio Saavedra Lopez (`@AngelSL1405`, trabajo individual)
- **Ficha del proyecto propio (`recibo-citas`):** [Ver proyecto propio](propio/README.md)
- **Ficha del proyecto asignado (`Data_Warehouse_IJCOPI`):** [Ver proyecto asignado](principal/README.md)
- **Video de demostración (YouTube):** https://youtu.be/Z9e3wlp_xv0

## Enlaces principales

| Proyecto | Repositorio | Versión publicada | Commit de referencia |
|---|---|---|---|
| **Proyecto propio** (Citas de recibo de materiales) | https://github.com/AngelSL1405/recibo-citas | https://angelsl1405.github.io/recibo-citas/ | [`a0c9eda`](https://github.com/AngelSL1405/recibo-citas/commit/a0c9eda) |
| **Proyecto asignado** (Consumo de agua CDMX — SACMEX) | https://github.com/AngelSL1405/Data_Warehouse_IJCOPI | https://angelsl1405.github.io/Data_Warehouse_IJCOPI/ | [`ec9579e`](https://github.com/AngelSL1405/Data_Warehouse_IJCOPI/commit/ec9579e) |

## Resumen por parcial

| Parcial | [Proyecto propio](propio/README.md) | [Proyecto asignado](principal/README.md) |
|---|---|---|
| **Primero** | Idea, modelos ER, EER, conversión al modelo relacional, DDL en PostgreSQL 16 y landing page en GitHub Pages | Fork y clon del repositorio base, lectura del artículo original (ICOKG 2026) y verificación de esquema/datos |
| **Segundo** | App Flask + PostgreSQL 16 expuesta vía Cloudflare Tunnel HTTPS, diagrama de arquitectura, normalización (3FN/FNBC) y RelaX (`E11`) | Manuscrito v3 actualizado, 3 consultas en álgebra relacional + SQL + RelaX (`Q2`), normalización de dimensiones y 2 mejoras propuestas |
| **Tercero** | Versión final con registro transaccional (Cita #100), detalle, filtro, cambio de estado (`EN_ANDEN` con rol `app_web`), pruebas unitarias (8/8 OK) y acceso desde Internet | Implementación y evidencia antes/después de **Mejora 1** (detector robusto `M_g`, datos sintéticos y reales) y **Mejora 2** (vista materializada: `51.413 ms → 1.665 ms`, `EXCEPT` = 0/0) |

## Aportaciones de integrantes

| Integrante | Usuario GitHub | Aportaciones |
|---|---|---|
| Angel Ignacio Saavedra Lopez | `@AngelSL1405` | Trabajo individual completo: modelado ER/EER/relacional, scripts SQL, roles de mínimo privilegio, migraciones, backend Flask, pruebas unitarias, landing page en GitHub Pages, despliegue público con Cloudflare Tunnel, montaje y consultas del almacén asignado, análisis del manuscrito v3, implementación y evaluación de Mejora 1 y Mejora 2, documentación y video de demostración. |

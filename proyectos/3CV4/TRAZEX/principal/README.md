# Assigned project · Water consumption in Mexico City

## Run and verify

- **Original repository.** [Data_Warehouse_static](https://github.com/gabrielhuav/Data_Warehouse_static), archived release [v1.5-icokg2026](https://github.com/gabrielhuav/Data_Warehouse_static/releases/tag/v1.5-icokg2026), commit [c4de86d76106](https://github.com/gabrielhuav/Data_Warehouse_static/tree/c4de86d76106ba6ad37b4016109cf37bfc6da1d4).
- **Setup.** The upstream repository documents reproduction in its [README](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/README.md). The warehouse directory contains the schema, ETL and container configuration. The original archived revision has not been newly executed for this portfolio.
- **Public demonstration.** [Original project demo](https://gabrielhuav.github.io/Data_Warehouse_static/). [Personal fork of the later expanded project](https://github.com/adamighti2/Data_Warehouse_IJCOPI) is distinct from the original archived version.

## Partial 1

- **Original reading.** [Original conference manuscript](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/paper/dw_agua_icokg2026_FINAL.pdf); [reading summary and APA reference](docs/articulos/lectura-original.md). The paper addresses territorial analysis of water consumption through the integration of SACMEX open data and a meteorological series in a dimensional warehouse. It reports 70,886 loaded consumption records from the first semester of 2019.
- **Schema.** [Original SQL](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/warehouse/ddl/0_schema.sql) and [local source copy](docs/articulos/esquema-original.sql), verified against the upstream Git blob. The schema contains three dimensions and two fact tables, as discussed in the reading summary.
- **Revision.** The archived upstream commit is identified. A screenshot establishing the original revision downloaded on the student's computer is not yet available.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| Original article | [Source PDF](https://github.com/gabrielhuav/Data_Warehouse_static/blob/c4de86d76106ba6ad37b4016109cf37bfc6da1d4/paper/dw_agua_icokg2026_FINAL.pdf); screenshot pending |
| Repository and revision | [Archived tree](https://github.com/gabrielhuav/Data_Warehouse_static/tree/c4de86d76106ba6ad37b4016109cf37bfc6da1d4); screenshot pending |
| Downloaded folder | Pending original local clone evidence |
| [Source schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Exported view of the exact original SQL source; not a local warehouse execution |

## Contributions and credits

The original warehouse and manuscript are credited to their authors in the [reading summary](docs/articulos/lectura-original.md); data sources are SACMEX and Open-Meteo. The reused upstream SQL is distributed under the [MIT License](docs/articulos/LICENSE). The student's later work on the expanded warehouse is documented in the [TRAZEX repository](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/aportaciones.md). ChatGPT assisted in the source review and documentation.

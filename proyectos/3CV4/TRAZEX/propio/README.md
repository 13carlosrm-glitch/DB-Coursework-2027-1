# Original project · TRAZEX

## Run and verify

- **Environment.** PostgreSQL 16 and Python web application with Docker Compose, documented in the [source repository](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5).
- **Setup and verification.** Follow [the existing project instructions](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/README-p2.md). Previous execution evidence is preserved in [evidencias](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/evidencias); it is not a new execution of this revision.
- **Submitted source reference.** [61bbc9dea95e](https://github.com/adamighti2/TRAZEX-Proyecto-P2/tree/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5).

## Partial 1

TRAZEX addresses the organization of customs operation files for personnel of a Mexican foreign-trade office. Its design covers clients, employees, documentary policies, operations, requirements, versioned documents, shipment items, shipments, incidents and events. Legal validation and tax calculation are outside its scope.

### Models and schema

- [ER diagram](docs/modelos/er.svg).
- [EER in Chen notation](docs/modelos/eer-chen.svg) and [EER in Crow’s Foot notation](docs/modelos/eer-crows-foot.svg).
- [Relational diagram](docs/modelos/relacional.svg) and [written relational schema](docs/modelos/esquema-escrito.svg).
- [EER-to-relational correspondence](docs/modelos/correspondencia.md), including keys, constraints, identifying relationships and cardinalities.
- [Base DDL](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/01_esquema.sql), [migration](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/sql/02_migracion.sql) and [data dictionary](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/documentacion/diccionario_de_datos.csv).

The specialization of `version_documento` into `factura_comercial` and `pedimento` is disjoint and partial. Both subtype tables use the inherited composite key as a primary and foreign key. Deferred triggers validate the subtype against the documentary category; indirect update coverage is incomplete in the referenced implementation, as documented in the correspondence. The diagrams preserve the current tables and columns. The global constraint corrections remain unverified and are not presented as implemented.

### Landing page

[Static landing page source](landing/index.html). Reconstructed for this portfolio, with links to the models and repositories. Public deployment and capture are pending; a local HTML file does not establish public access.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [ER](docs/img/parcial-1/01-er.png) | Current reconstructed conceptual model |
| [EER](docs/img/parcial-1/02-eer.png) | Extended model with weak entities, cardinalities and specialization |
| [Relational](docs/img/parcial-1/03-relacional.png) | Tables, keys and references corresponding to the source schema |
| Public landing page | Pending public URL and screenshot |

## Contributions and credits

Esparza Ramón Fernando Adán — individual project. See [documented contributions](https://github.com/adamighti2/TRAZEX-Proyecto-P2/blob/61bbc9dea95e2bf45112f5d4dfecbe4cbd3098c5/aportaciones.md). ChatGPT assisted substantially with design, code, diagrams and documentation. Diagram sources are revised reconstructions, not historical October submissions.

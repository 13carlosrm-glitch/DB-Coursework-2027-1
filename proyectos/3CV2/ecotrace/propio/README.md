# Original project · EcoTrace E-Waste

- **Public frontend (GitHub Pages):** https://tiagosanchezrod-ux.github.io/2da-Entrega-de-Proyectos/
- **Backend API (Render):** https://ecotrace-backend-rec9.onrender.com
- **YouTube demo:** https://youtu.be/mmbM-NZbid8

## Partial 1
Initial simulated landing page, operational interview with a recycling plant, problem statement, ER diagram, EER diagram (`DONANTE` specialization `d` and weak entities), relational model, and DDL.

- ![ER diagram](docs/img/parcial-1/01-er.png)
- ![EER diagram](docs/img/parcial-1/02-eer.png)
- ![Relational model](docs/img/parcial-1/03-relacional.png)
- ![Initial landing page](docs/img/parcial-1/04-landing-publica.png)

## Partial 2
Transition from simulated interface to local PostgreSQL + Docker and backend API, normalization analysis (1FN to FNBC), relational algebra queries in RelaX vs. SQL, and cloud deployment architecture diagram.

- ![Application entry](docs/img/parcial-2/01-app-entrada.png)
- ![Backend and PostgreSQL + Docker](docs/img/parcial-2/02-backend-docker.png)
- ![Normalization 1FN to FNBC](docs/img/parcial-2/03-normalizacion.png)
- ![Relational algebra in RelaX vs SQL](docs/img/parcial-2/04-relax-sql.png)
- ![Cloud deployment architecture](docs/img/parcial-2/arquitectura.png)

## Partial 3
Internet deployment with frontend on GitHub Pages (`https://tiagosanchezrod-ux.github.io/2da-Entrega-de-Proyectos/`), Node.js/Express backend on Render (`https://ecotrace-backend-rec9.onrender.com`), and PostgreSQL on Neon (`donantes`, `recepciones`, and `responsables_almacen`).

- ![Public application on GitHub Pages](docs/img/parcial-3/01-inicio-publico.png)
- ![Live registration in UI](docs/img/parcial-3/02-registro-ui.png)
- ![Updated table with generated folio](docs/img/parcial-3/03-tabla-actualizada.png)
- ![Render service live](docs/img/parcial-3/04-render-live.png)
- ![Neon SQL query confirming persisted data](docs/img/parcial-3/05-neon-select.png)

## Contributions and credits
- **Sánchez Rodríguez Santiago** ([@tiagosanchezrod-ux](https://github.com/tiagosanchezrod-ux)): initial simulated landing page, ER/EER/relational models, local PostgreSQL + Docker setup, Node.js/Express backend API on Render, GitHub Pages deployment, Neon schema/queries, architecture diagram, and demo video.
- **Casasola Avalos Diana Valeria** ([@val0444](https://github.com/val0444)): recycling plant interview, ER/EER/relational modeling, normalization (1FN–FNBC) & RelaX analysis, and presentation documentation.

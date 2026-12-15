# Database Projects · INOVA Software

**Semester 2027-1 · Group 3CV4 · IPN · ESCOM**

This repository documents the academic work developed by **INOVA Software** for the Database Systems course at the Escuela Superior de Cómputo (ESCOM), Instituto Politécnico Nacional (IPN).

The portfolio contains two projects:

1. **Personal Project – Bureau-Manager:** A condominium management system designed to manage condominiums, buildings, apartments, tenants, payment receipts, and financial information.
2. **Assigned Project – PublicMunicipalWorks_DWH:** A dimensional data warehouse for geospatial monitoring, financial analysis, and citizen participation in municipal public works.

Both projects were developed and documented throughout the three course partials, including database modeling, relational design, implementation, deployment, testing, and documentation.

---

## Team Members

| Team member | GitHub | Contribution |
|---|---|---|
| Gonzalez Carapia Brandon Uziel | [@Francesbran23](https://github.com/Francesbran23) | System foundation, database design, relational structure, and financial and operational dashboard development. |
| Jimenez Sanchez Taylin | [@taylinjimenez69-rgb](https://github.com/taylinjimenez69-rgb) | Report testing, normalization documentation, citizen participation improvements, and system verification. |
| Castillo Ruiz Adair Yerai | [@ruizyeraai-CD](https://github.com/ruizyeraai-CD)| Practices 9–11, deployment and service integration, financial analysis, and anomaly detection. |



**Team:** INOVA Software  
**Group:** 3CV4  
**Institution:** Escuela Superior de Cómputo – IPN  
**Semester:** 2027-1


---

## Project Overview

| Project | Type | Main technologies | Documentation |
|---|---|---|---|
| Bureau-Manager | Personal project | React 18, Node.js, Express, PostgreSQL, Neon, Vercel, Render, Resend | [Project README](https://github.com/Francesbran23/DB-Coursework-2027-1/blob/entrega/proyectos/3CV4/BureauProject/readme.md) |
| PublicMunicipalWorks_DWH | Assigned project | PostgreSQL 16, Python, Flask, Docker, Nginx, JavaScript | [Project README](https://github.com/Francesbran23/DB-Coursework-2027-1/blob/entrega/proyectos/3CV4/BureauProject/Principal/README.md) |

### Repository Structure

```text
TEAM_NAME/
│
├── README.md
│
├── propio/
│   ├── README.md
│   └── docs/
│       └── img/
│           ├── parcial-1/
│           ├── parcial-2/
│           └── parcial-3/
│
└── principal/
    ├── README.md
    └── docs/
        └── img/
            ├── parcial-1/
            ├── parcial-2/
            └── parcial-3/
```

---

# Partials



| Project | Documentation and evidence |
|---|---|
| [Personal Project – Bureau-Manager](https://github.com/Francesbran23/proyecto_condominios) | Project concept, problem statement, EER diagram, relational model, database structure, and public landing page. |
| [Assigned Project – PublicMunicipalWorks_DWH](https://github.com/Francesbran23/PublicMunicipalWorks_DWH/blob/main/README.md) | Original research article, source repository, downloaded project, dimensional model, and database architecture. |

## Personal Project – Bureau-Manager

**Project objective:**

Develop a condominium administration system to simplify the management of residential properties and automate the generation of monthly payment receipts.

The project addresses the administrative workload involved in managing multiple condominiums, buildings, apartments, tenants, and payment records.

The database design includes:

- Condominium, building, and apartment hierarchy.
- Tenant and administrator management.
- Payment receipt registration.
- Payment fee specialization.
- Referential integrity and database constraints.
- EER and relational modeling.

**Main evidence:**

| Evidence | Description |
|---|---|
| ER diagram | Initial entity-relationship model. |
| EER diagram | Extended model with specialization, weak entities, aggregation, and derived attributes. |
| Relational model | Tables, primary keys, foreign keys, and relationships. |
| Public landing page | Published project overview. |

**Project documentation:** [Bureau-Manager – Partial 1](https://github.com/Francesbran23/DB-Coursework-2027-1/blob/entrega/proyectos/3CV4/BureauProject/Propio/README.md)

## Assigned Project – PublicMunicipalWorks_DWH

**Project objective:**

Study and reconstruct a dimensional data warehouse designed to monitor municipal public works through geographical, financial, and administrative information.

The project is based on the original research article:

*A Dimensional Data Warehouse for Geospatial Monitoring of Municipal Public Works, with an Evolution Path Toward a Lakehouse Architecture.*

Original authors:

- Uriel González Casiano.
- Marco Tulio Maldonado Mejía.
- Gabriel Hurtado Avilés.

Institution: Escuela Superior de Cómputo, Instituto Politécnico Nacional.

Publication: ICOKG 2026.

The project includes:

- An operational database and a dimensional warehouse.
- 10 dimensions and 2 fact tables.
- Slowly Changing Dimensions (SCD) Types 0, 1, and 2.
- Analytical views and database triggers.
- Historical, financial, and geographical analysis.

**Main evidence:**

| Evidence | Description |
|---|---|
| Original research article | Identifies the authors and research proposal. |
| Original repository | Shows the source project and its history. |
| Downloaded project | Documents the local project files. |
| Warehouse architecture | Shows the operational and analytical database structure. |

**Project documentation:** [PublicMunicipalWorks_DWH – Partial 1](https://github.com/Francesbran23/DB-Coursework-2027-1/tree/entrega/proyectos/3CV4/BureauProject/Principal)



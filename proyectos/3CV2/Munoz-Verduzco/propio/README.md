# Original project · Veterinary Clinic

PostgreSQL 17 database and PHP web application for a veterinary clinic. [Back to the team portfolio](../README.md)

Evidence lives in the team repository: [jcmj3256-collab/Practica_2](https://github.com/jcmj3256-collab/Practica_2/blob/main/README.md).

## Partial 1

1. **Idea and scope.** TODO_CONFIRM: link the file with the problem, who it serves and its scope ([Ejercicio4.md](https://github.com/jcmj3256-collab/Practica_2/blob/main/Ejercicio4.md), [levantamiento.md](https://github.com/jcmj3256-collab/Practica_2/blob/main/levantamiento.md) if applicable).
2. **ER and EER diagrams.** [modelos_ejercicio4](https://github.com/jcmj3256-collab/Practica_2/blob/main/modelos_ejercicio4) (editable `.drawio.png`).
3. **Relational model and DDL.** [Practice 3](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica3/readme.md) · [Esquema.sql](https://github.com/jcmj3256-collab/Practica_2/blob/main/Practica_4/Practica4_Archivos/Esquema.sql). TODO_CONFIRM: add the EER-to-relational checklist (strong/weak entities, hierarchy Veterinario → Dermatólogo/Cirujano: partial and overlapping).
4. **Landing page.** <https://jcmj3256-collab.github.io/Practica_2/> (source: [docs/index.html](https://github.com/jcmj3256-collab/Practica_2/blob/main/docs/index.html)).

## Partial 2

1. **Public web application.** <https://grimace-platypus-stegosaur.ngrok-free.dev> (PHP 8.3 + Apache and PostgreSQL 17 in Docker Compose, exposed through ngrok). Test record and SELECT by key: see the gallery in the [portfolio](../README.md#gallery--partial-2).
2. **Architecture diagram.** [arquitectura.png](docs/arquitectura.png) · editable source [arquitectura.mmd](docs/arquitectura.mmd). Path: browser → ngrok (only entry point) → ngrok agent → `web` container (php:8.3-apache, 8080→80) → `db` container (postgres:17, `usr_app` role) on the internal Docker network. The DBMS is not published to the Internet (port 5435 is bound to 127.0.0.1).
3. **Practices 6, 7 and 8.** Normalization decision with dependencies, candidate keys, 3NF justification and BCNF check: [normalizacion.md](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/normalizacion.md). Query compared in RelaX and SQL: [algebra.md](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/algebra.md) (13 queries). Reproduce with `docker compose run --rm consultas` in [practica6-8](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica6-8/README.md).

## Partial 3

1. **Final system.** TODO_CONFIRM: describe the final version and how to reproduce it (`docker compose up -d --build`, then `ngrok http 8080`; credentials in `.env`, never committed).
2. **Practices 9-12.** Relational calculus and SQL queries: [practica9-12](https://github.com/jcmj3256-collab/Practica_2/blob/main/practica9-12) (TODO: confirm it is merged into `main` before the final PR). Triggers, stored procedures, CI workflow.
3. **Additional activity · SQL injection practice.** The app has a deliberately vulnerable search page and a parameterized version (`buscador_seguro.php`). TODO_CONFIRM: say what was tested and where the evidence is.
4. **Final models.** TODO_CONFIRM: if the EER or relational model changed, link the final editable and readable versions here.

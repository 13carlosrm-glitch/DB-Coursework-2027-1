# Project 3 submission

Databases · IPN · ESCOM · ISC and IIA · Semester 2027-1

Open one team pull request covering all three assessment periods and both projects. The original project is your team's own application. The assigned project is the data warehouse you worked on for earthquakes, water consumption in Mexico City, or municipal public works.

Use the [portfolio template](plantillas/README.md) to link your two project pages and show the contributions of each team member. Keep screenshots in the matching assessment period and write captions that explain what they verify. Use test data and keep credentials, connection strings, tokens, and personal data out of screenshots.

## Assessment period 1

**Original project**

- Explain the problem, intended users, and scope. Include the ER and EER diagrams from the course practices.
- Check the full mapping from EER to the relational model and include the matching DDL. Identify the tables, columns, keys, and constraints that preserve the entities, relationships, cardinalities, and attributes. For each generalization or specialization, show how the schema implements the supertype and subtypes, whether it is total or partial and disjoint or overlapping, and how those rules are enforced.
- Link the public landing page with the project description, readable diagrams, and repository. Refer to Practices 2, 3, and 3.1.
- Include **four screenshots** showing the ER diagram, EER diagram, relational model, and landing page at its public URL.

**Assigned project**

- Download or clone the assigned warehouse and read its original article. Link the revision and summarize the problem and data.
- Include **four screenshots** showing the original article with title, authors, and DOI or source, the original repository and revision, the downloaded project folder, and a view of the data or schema that connects the repository to the article.

## Assessment period 2

**Original project**

- Connect the web application to the database through the backend or API. From outside your local network, open the public URL, submit a test record, and use a `SELECT` with the same key to confirm it was saved.
- Attach the actual deployment architecture diagram. Show the browser, web application, backend or API, and DBMS, where each component runs, its technologies and versions, containers when used, and how the application receives traffic from the Internet. Document the relevant hosting, DNS and domain, tunnel such as Cloudflare Tunnel or ngrok, or port forwarding. The database can stay on a private network.
- Include **four screenshots**. Show the public application when it opens and after submitting the test record, evidence that the backend connects to the DBMS, and the `SELECT` for the same record. Attach the architecture diagram separately.
- Link the relevant work from Practices 6–8. Include a normalization decision with dependencies, candidate keys, the 3NF rationale and BCNF check, and a query you compared in RelaX and SQL.

**Assigned project**

- Use the updated manuscript and the associated revision of the system and data. Explain what changed since the original article.
- For the three queries from Practices 6–8, include the question, relational algebra, operator tree, main operator, equivalent SQL, and results on the updated warehouse. Use selection, projection, and at least one join across the three queries. Check the expressions RelaX supports.
- Document the normal form of the dimensions, the dependencies you retained, and the reasons for any denormalization. Link each proposed improvement, the limitation it addresses, and how you would test it.
- Include screenshots of the updated manuscript, the local clone opened on **each team member's computer**, the three relational algebra queries and their results, and the relational model or normalization analysis. Identify the team member in each clone caption.

Updated manuscripts

- [Earthquakes · R3](https://github.com/gabrielhuav/Seismic_Data_Geosciences/blob/main/paper/manuscript/out/Seismic_CG_manuscript_R3.pdf)
- [Water consumption · v3 with graph](https://github.com/gabrielhuav/Data_Warehouse_IJCOPI/blob/main/paper/ijcopi/dw_agua_IJCOPI_v3_grafo.docx)
- [Municipal public works · extended manuscript](https://github.com/gabrielhuav/PublicMunicipalWorks_IJCOPI/blob/main/paper/ijcopi/Paper37_IJCOPI_v1_extendida.docx)

## Assessment period 3

**Original project**

- Publish the finished application and verify its main database-backed operation from the Internet. Keep the evidence from the previous periods and document how to reproduce the submitted revision. Update the architecture diagram if deployment changed.
- Include **five distinct screenshots** of the finished system in use. Show meaningful flows or results such as public access, the main operation, saved data, another feature, and a validation or representative result.

**Assigned project**

- Implement the improvements you proposed in the second period. For each improvement, link the change and the exact revision, document how to run it, and show comparable before-and-after results.
- Include **at least one screenshot per improvement** showing it in use.

For either project, if the EER or relational model changed, attach the revised editable diagram and a readable export. Verify that the relational model matches the implemented schema and DDL. Link applicable work through Practice 11 or 12, depending on your group. If you completed additional work, such as the SQL injection lab or a data cube, include its evidence and results on the relevant project page.

## YouTube demos

Explain and demonstrate both complete projects. Use one video or two and aim for up to **15 minutes per project**. If you combine the projects, link to the start of each demo. Check that anyone with the video link can watch it.

## Submit your pull request

1. Fork [DB-Coursework-2027-1](https://github.com/gabrielhuav/DB-Coursework-2027-1) and create a submission branch. Use `proyectos/<group>/<team>/` for your portfolio and both project pages. Keep links to prior deliverables, including the first-period presentation and reading notes. Include your source and SQL or link to the exact commit or tag.
2. Open **one pull request per team** to `main`. Write its title and description in English, name both projects, explain how to verify them, and identify each member's contributions.
3. **Every student submits the URL in their own Classroom assignment.** Team members can submit the same pull request URL.
4. Address feedback in the same branch. After the merge, check that both project pages and all three periods' evidence open from `main`.

[Word instructions in Spanish](docs/bdProyectoParcial3ISC_IIA_2027-1.docx) · [Portfolio template](plantillas/README.md) · [Android course example](https://github.com/gabrielhuav/MobileApp-Coursework-2027-1)

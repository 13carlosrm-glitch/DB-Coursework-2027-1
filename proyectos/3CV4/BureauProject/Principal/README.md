
# Assigned project · PublicMunicipalWorks_DWH

<!-- Replace the placeholder links and paths with your team's work. -->

## Run and verify

- **Tested environment.** Specify the DBMS and version (e.g., MySQL/PostgreSQL/SQL Server and its version), the ETL and app stack, ports, and prerequisites needed to load and query the PublicMunicipalWorks_DWH data warehouse.
- **Setup.** Paste the exact commands to start the DBMS, create the warehouse schema (fact and dimension tables), apply any new migrations, run the ETL or load the test data, and verify the improvements. Link a [sample configuration file](SAMPLE_CONFIG_URL) with placeholders (host, port, user, password, database name) and no real credentials.
- **Submitted revision.** Link the [fork at the submitted commit or tag](ASSIGNED_SOURCE_TREE_URL) and identify the upstream revision of PublicMunicipalWorks_DWH.
- **Public demo.** Link [GitHub Pages](ASSIGNED_PAGES_URL) and specify how to reproduce features that need the DBMS or backend (ETL, analytical queries, dashboards).

<p>
  <a href="#partial-1"><img alt="See Partial 1" src="https://img.shields.io/badge/Partial%201-6F1D46?style=for-the-badge"></a>
  <a href="#partial-2"><img alt="See Partial 2" src="https://img.shields.io/badge/Partial%202-6F1D46?style=for-the-badge"></a>
  <a href="#partial-3"><img alt="See Partial 3" src="https://img.shields.io/badge/Partial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Back to the portfolio" src="https://img.shields.io/badge/Portfolio-116466?style=for-the-badge"></a>
</p>

## Partial 1

- **Download.** Link the [original PublicMunicipalWorks_DWH repository](UPSTREAM_URL) and the [commit or tag you downloaded](UPSTREAM_REVISION_URL). Link your [fork](FORK_URL) if you used one.
- **Original reading.** Link the [original article](P1_ARTICLE_URL) on the public municipal works data warehouse. Identify its title, authors, and DOI or publication source, cite it in APA 7, and explain the problem (e.g., analysis of municipal public works), data (sources and granularity), model (data warehouse design), and result your team identified.
- **Reconstructed model.** Link the [EER domain model and its correspondence with the published schema](P1_EER_MAPPING_URL) if you documented them in the practices.

### Evidence for Partial 1

| Screenshot | What it verifies |
| --- | --- |
| [Original article](docs/img/parcial-1/01-articulo-original.png) | Title, authors, and DOI if available, or the publication source |
| [Original repository and revision](docs/img/parcial-1/02-repositorio-revision.png) | Project location and the commit or tag downloaded |
| [Downloaded folder](docs/img/parcial-1/03-carpeta-descargada.png) | Project files on the computer |
| [Source, data, or schema](docs/img/parcial-1/04-fuente-datos-esquema.png) | Where the repository or article shows or describes the data and the warehouse schema |

## Partial 2

- **Updated article.** Link the [updated manuscript](P2_ARTICLE_URL) and cite the version you used in APA 7. Link the corresponding code and data revision. Compare the problem, data, method, and result with the reading from Partial 1.
- **Local clones.** Each team member clones the repository on their own computer and provides a screenshot identified with their GitHub username.
- **Relational algebra and SQL.** Link the [three queries from the backend or documentation](P2_ALGEBRA_SQL_URL). Provide the question, algebraic expression, operator tree, runnable SQL, and results from the database you set up.
- **Relational model or normalization.** Link the [relational model or normalization analysis](P2_MODEL_OR_NORMALIZATION_URL). Since this project is a warehouse, identify the normal form of each dimension, the transitive dependencies it retains (e.g., hierarchies such as neighborhood → borough → municipality), and how those dependencies support analysis.
- **Proposed improvements.** Link the [issues for the proposed improvements](P2_PROPOSALS_URL). For each, describe the limitation, proposed change, and how you would verify it.

### Evidence for Partial 2

| Screenshot | What it verifies |
| --- | --- |
| [Updated article](docs/img/parcial-2/01-articulo-actualizado.png) | Identity and version of the manuscript used |
| [Repository cloned by GITHUB_USER](docs/img/parcial-2/clon-GITHUB_USER.png) | Repository cloned on this team member's own computer |
| [Relational algebra query and result](docs/img/parcial-2/consulta-01.png) | Executed expression and its result |
| [Relational model or normalization](docs/img/parcial-2/modelo-o-normalizacion.png) | Project schema or analysis of the normal forms |

Include one clone screenshot per team member and screenshots of the relational algebra queries and their results.

## Partial 3

- **Implementation.** Build on the proposals from Partial 2. For each improvement, link the issue, the pull request or commit that implements it, and the evidence used to verify the change.
- **Verification.** Use comparable data and criteria. Record the steps and results before and after the change. Link the scripts and any configuration adjustments needed to reproduce the results.
- **Final models.** If the design changed, link both the [editable](FINAL_EDITABLE_MODELS_URL) and [exported](FINAL_EXPORTED_MODELS_URL) versions of the final EER and relational models. Explain how they map to the [implemented schema](FINAL_SCHEMA_URL).
- **Demo.** Link the [submitted revision](ASSIGNED_SOURCE_TREE_URL), the [complete project demo on YouTube](ASSIGNED_YOUTUBE_URL), and any [applicable analytical queries](ANALYTICAL_QUERIES_URL) that compare results with the article or dashboard. Include applicable work through Practice 11 or 12, depending on the group. Aim for up to 15 minutes for the demo. If one video covers both projects, link to the timestamp where the PublicMunicipalWorks_DWH demo starts.
- **Completed extras.** Where applicable, link the [SQL injection lab report](ASSIGNED_SQL_INJECTION_LAB_URL) with lab evidence free of sensitive data, and the [data cube evidence](ASSIGNED_DATA_CUBE_URL).

### Evidence for Partial 3

| Proposed improvement | Implementation | Screenshot | Verification |
| --- | --- | --- | --- |
| [Issue from Partial 2](IMPROVEMENT_ISSUE_URL) | [Pull request or commit](IMPROVEMENT_CHANGE_URL) | [Result of the improvement](docs/img/parcial-3/mejora-01.png) | [Test with before-and-after results](IMPROVEMENT_TEST_URL) |

Include at least one screenshot per implemented improvement. Describe what it shows and link reproducible evidence for the before-and-after comparison.

[Automated checks](CHECKS_URL), when available.

## Contributions and credits

| Team member | Contribution | Evidence |
| --- | --- | --- |
| FULL_NAME | CONTRIBUTION_AND_PARTIAL | [Commits or pull requests](CONTRIBUTIONS_URL) |

Credit the original PublicMunicipalWorks_DWH team, data sources, reused code, and their licenses. Disclose any use of generative AI tools in the README.

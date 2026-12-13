# Proyecto propio · NOMBRE_DEL_PROYECTO

<!-- Completen esta ficha y reemplacen los enlaces y rutas de ejemplo. -->

## Run and verify

- **Tested environment.** Specify the DBMS and version, app stack, ports and prerequisites.
- **Setup.** Paste the exact commands to start the system, apply migrations, load test data, and run the checks. Link a sample configuration file with placeholders.
- **Submitted revision.** Link the [source tree at the submitted commit or tag](ORIGINAL_SOURCE_TREE_URL).
- **Public demo.** Link the [public application](ORIGINAL_APP_URL) and [GitHub Pages](ORIGINAL_PAGES_URL). Identify the functions available in each and explain how to verify that the online database saved a test record.

<p>
  <a href="#parcial-1"><img alt="Ir al Parcial 1" src="https://img.shields.io/badge/Parcial%201-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-2"><img alt="Ir al Parcial 2" src="https://img.shields.io/badge/Parcial%202-6F1D46?style=for-the-badge"></a>
  <a href="#parcial-3"><img alt="Ir al Parcial 3" src="https://img.shields.io/badge/Parcial%203-6F1D46?style=for-the-badge"></a>
  <a href="../README.md"><img alt="Volver al portafolio" src="https://img.shields.io/badge/Portafolio-116466?style=for-the-badge"></a>
</p>

## Parcial 1

- **Idea.** Describan el problema, a quién afecta y qué propone su equipo.
- **Modelos.** Enlacen el [ER](ER_DIAGRAM_URL), el [EER](EER_DIAGRAM_URL) y el [modelo relacional completo](P1_RELATIONAL_MODEL_URL) con tablas, claves y restricciones. Expliquen cómo preservaron cada generalización o especialización, incluidas la completitud y la disyunción. Incluyan la [versión editable de los diagramas](EDITABLE_MODELS_URL) y el [script del esquema ejecutado](P1_SCHEMA_URL).
- **Publicación.** Enlacen la [landing page en GitHub Pages](P1_LANDING_URL) y el [código en la revisión del parcial](P1_SOURCE_TREE_URL).

## Parcial 2

- **Aplicación pública conectada al SGBD.** Enlacen la [aplicación de este parcial](P2_APP_URL). Comprueben desde fuera de su red local el recorrido formulario → backend o API → SGBD. Usen datos de prueba y comprueben el registro por su clave.
- **Arquitectura.** Enlacen el [diagrama del despliegue real](P2_ARCHITECTURE_URL). Indiquen tecnologías, hosts, contenedores cuando apliquen, y el acceso desde Internet por alojamiento público, túnel, dominio/DNS o reenvío de puertos, según lo que usaron. El SGBD puede permanecer en la red privada.
- **Esquema.** Enlacen el [diagrama relacional actualizado](P2_RELATIONAL_DIAGRAM_URL), las [migraciones y datos de prueba](P2_MIGRATIONS_URL) y la [justificación de normalización e integridad](P2_DESIGN_EVIDENCE_URL). Indiquen qué tablas y claves intervienen en el registro.
- **Evidencia.** Enlacen la [evidencia del registro](docs/img/registro.png), el [SQL de verificación](P2_REGISTRATION_QUERY_URL) y el [resultado del SELECT](docs/img/consulta-sql.png). Usen la misma clave o valor identificable en ambas pruebas.

## Parcial 3

- **Aplicación terminada.** Enlacen la [aplicación pública final](ORIGINAL_APP_URL) y la [revisión entregada](ORIGINAL_SOURCE_TREE_URL). Describan qué puede hacer la versión final y cómo demuestra los requisitos de los dos primeros parciales.
- **Reproducción.** Enlacen el [modelo y los scripts finales](FINAL_SCHEMA_URL), las [consultas y pruebas de las Prácticas 9–12](PRACTICES_9_12_URL) y las [comprobaciones automatizadas](CHECKS_URL), cuando estén disponibles. Indiquen cómo reproducir con datos de prueba un registro válido y el rechazo de una operación inválida.
- **Demostración.** Enlacen el [video en YouTube](ORIGINAL_YOUTUBE_URL) con la demostración completa del proyecto y una [prueba de integridad](docs/img/prueba-integridad.png). Procuren que dure hasta 15 minutos. Si un mismo video reúne los dos proyectos, enlacen al minuto donde empieza el proyecto propio.

## Evidencias / Evidence

| Evidencia / Evidence | Qué comprueba / What it verifies |
| --- | --- |
| [Registro desde la aplicación](docs/img/registro.png) | VALOR_CAPTURADO_Y_CLAVE |
| [Consulta SQL del mismo registro](docs/img/consulta-sql.png) | CLAVE_Y_VALORES_GUARDADOS |
| [Resultado de una prueba de integridad](docs/img/prueba-integridad.png) | REGLA_PROBADA_Y_RESULTADO |

## Aportaciones y créditos / Contributions and credits

| Integrante / Team member | Aportación / Contribution | Evidencia / Evidence |
| --- | --- | --- |
| NOMBRE | APORTACIÓN_Y_PARCIAL | [Commits o Pull Requests](CONTRIBUTIONS_URL) |

Reconozcan las fuentes de datos, el código reutilizado y sus licencias. Declaren en el README el uso de herramientas de inteligencia artificial generativa si las emplearon.

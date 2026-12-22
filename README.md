# proto-catalog

Generated from Protopipe Scaffold. Start the reference walking skeleton with
`podman-compose --profile dev up --build`.

Run acceptance tests with
`podman-compose --profile test up --build --abort-on-container-exit --exit-code-from test-bdd`.

Run performance tests with
`podman-compose --profile load up --build --abort-on-container-exit --exit-code-from test-load`.

The initial rust-example service exposes /health, /ready and /hello on port
8080. WireMock supplies the upstream dependency. Replace the example through
Grill Sessions. Start at skills/grill-session/SKILL.md.

Keep .copier-answers.yml for updates. Commit local work, install the supported
Copier version (9.4.1) in a virtual environment and run `copier update`.
Review changes and conflicts before running acceptance and performance tests.
Review project-specific decisions in doc/adr before adopting new defaults.

## Product purpose

ProtoCatalog presents versioned product behavior from Gherkin features and
verification evidence. See Noesis Enterprise Pitch slides 21 and 22.
The current bootstrap provides the reference walking skeleton only.
Catalog ingestion, branch comparison and evidence presentation are the next
product discovery topics. They are not implemented by the example service.

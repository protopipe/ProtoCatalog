# ADR 0010: Evaluate behaviour-derived contract verification

## Status

Proposed — no framework selected.

## Context

The scaffold adopts Cucumber for blackbox acceptance tests ([ADR 0006](0006-use-cucumber-for-blackbox-acceptance-tests.md)). ProtoCatalog needs versioned behaviour and contract evidence from autonomous components. Feature ownership, fixture semantics and compatibility are described in the [arc42 concepts](../arc42/README.md). The accepted scaffold remains unchanged.

## Proposed decision

Evaluate composable, open-source tools using a small reference scenario spanning an HTTP boundary and an asynchronous event boundary. Treat interface specifications and concrete scenario expectations as complementary artifacts, not competing truths.

| Candidate | Question to validate |
|---|---|
| Pact OSS | Can a local Cucumber run emit concrete consumer expectations with scenario/step provenance, prepare independent provider states, and produce version-pair verification evidence? |
| Specmatic OSS / Enterprise | Can an agreed standard specification generate mocks, conformance checks and compatibility results? Which required protocol and report capabilities are available in OSS? |
| Microcks | Can standard HTTP and event specifications drive isolated mocking and conformance checks with usable evidence and acceptable infrastructure overhead? |
| Specialized CLI checks | Can focused spec-diff or generative-testing tools complement the above without introducing duplicate authoritative artifacts? |

No named tool is assumed to satisfy all requirements, and no commercial tier is adopted. Verify current license and protocol coverage before selection.

Evaluation criteria: reproducible typed Given fixtures; meaningful When and Then assertions; stable provenance and revision identities; actual producer and consumer verification for relevant protocols; independent execution and compatibility matrix evidence; machine-readable reports; predictable local/CI operation under the scaffold; failure diagnostics; inspectability, replacement and licensing.

Demonstrate a compatible pair, a deliberately incompatible pair and an unverified pair. Verify that a changed contract or component build does not inherit any verification result attached only to a different build or contract revision, including earlier successes. Include an async consumer processing assertion, not only payload schema validation. Measure runtime and effort under recorded conditions. Document the selected tool(s), limitations and exit path in a subsequent accepted ADR.

## Consequences

We retain current scaffold defaults and can evaluate alternatives without committing ProtoCatalog to a test execution platform. A spike and measurable acceptance criteria remain to be agreed through product discovery. This ADR neither implements contract testing nor changes the Tech Radar in Noesis.

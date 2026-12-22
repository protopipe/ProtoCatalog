# ProtoCatalog Architecture (arc42)

**Status:** Proposed product architecture, 2026-12-22. The Rust walking skeleton is the existing engineering baseline; catalog behavior is not implemented. Use this document to guide product discovery and Grill Sessions, not as an accepted implementation specification.

## 1. Introduction and goals

ProtoCatalog presents versioned, executable product behavior and the evidence that supports it. Gherkin feature files replace separately maintained feature tickets and manual progress reports where appropriate. They serve as living specifications, shared by Product and Development. The catalog connects behavior to independently evolving release units, interface contracts, and verification results.

| Stakeholder | Goal |
|---|---|
| Process / Product Owner | Navigate user-visible behavior and its progress, without needing backend implementation details. |
| Developer / Domain Owner | Discover local scenarios, required interactions, missing implementations and verification failures. |
| Architect | Navigate scenario-specific dependencies, participants, and contract changes across boundaries. |
| Quality / Release Owner | Assess compatibility of explicit build combinations and identify missing evidence. |
| Experiment Owner | Compare behavior and contract deltas across experiment branches and inspect readiness. |

## 2. Architecture constraints

Noesis is the canonical constraint system, not a project backlog or architecture specification. Relevant mechanics are [M-001 Explicit Technology Positioning](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-001_explicit-technology-decisions_over_implicit-defaults.md), [M-002 Open Source](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-002_open-source_by-default_closed-source-by-exception.md), [M-003 Composability](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-003_composability_over_convenience.md), [M-004 One-Way Context Flow](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-004_one-way-context-flow_over_bidirectional-dependencies.md), [M-006 Eventual Consistency](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-006_eventual-consistency_over_global-process-engines.md), [M-007 Observable Feedback](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-007_no-release_without_observable-feedback.md), [M-008 Validation](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-008_no-release_without_synthetic-or-real-validation.md), [M-013 Versioned Events](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-013_event-carried-versioning_over_best-effort-consistency.md), [M-017 Shared Meaning](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-017_no-coordination_without_explicit-shared-meaning.md) and [M-020 Stable Invariants](https://github.com/protopipe/noesis/blob/main/doc/07_mechanics/approved/M-020_no-experiment_without_stable-invariants.md).

- Prefer open, inspectable artifacts and replaceable adapters. Do not introduce a mandatory vendor platform.
- Keep behavior ownership and test execution within autonomous release units. Centralize visibility, not execution.
- Observe evidence rather than inventing status. Missing evidence is not a success.
- Preserve existing scaffold conventions and accepted ADRs. The architecture and implementation choices below are proposals.

## 3. Context and scope

| External participant | Exchange |
|---|---|
| Git hosting | Repository identities, refs, commit snapshots, feature files, contract specifications and metadata |
| Component CI/CD | Cucumber and contract verification reports, immutable build identities, artifact references |
| Deployment inventory | Environment and deployed build identities, when available |
| Process and Product Owners | User-facing behavior, progress and evidence drill-down |
| Developers and Architects | Scenario graph, local obligations, contracts, compatibility and deltas |
| ProtoPortfolio / experiment context | Experiment identity and selected target revisions; readiness evidence back to the experiment |

ProtoCatalog is an observer and evidence projection. It does not execute tests, author contracts, control domain processes, deploy services, or select experiment variants. External systems remain authoritative for their artifacts. How to register repositories and exchange experiment context is open.

## 4. Solution strategy

Connect three views over one versioned evidence model:

- **Behaviour graph:** Feature, scenario, step, business actor, owner and relationships between scenarios.
- **Contract graph:** Interface, contract revision, interaction, producer, consumer, declared relevance and observed verification.
- **Version graph:** Repository, commit, branch observation, build, release and deployment context.

A user-facing scenario is normally owned by its UI boundary; independently meaningful domain scenarios belong to the corresponding backend boundary. Non-UI flows also have an observable entry point. The graphs allow a role-appropriate view without copying specifications. See [Behaviour ownership and derived contracts](concepts/behaviour-ownership.md).

Maintain separate local behavior and distributed contract verification lines. Correlate exact artifacts and versions, then expose a Pact-style compatibility matrix plus feature/experiment readiness projections. See [Compatibility and evidence](concepts/compatibility-evidence.md).

## 5. Building block view (logical proposal)

| Building block | Responsibility |
|---|---|
| Source discovery | Discover configured repositories, refs and commit snapshots; report coverage gaps |
| Artifact adapters | Parse Gherkin, interface specs, generated contracts and supported verification reports; preserve provenance |
| Identity and correlation | Resolve stable declared IDs and exact version references; retain ambiguous/unresolved links |
| Evidence index | Store or reference immutable evidence; build navigable behavior, contract and version relationships |
| Compatibility evaluation | Evaluate applicable evidence by exact producer/consumer build and contract revision |
| Projection API and UI | Provide feature/step progress, scenario architecture, matrix, branch evolution and readiness drill-down |

These are logical responsibilities, not a prescribed microservice split or storage schema. Begin with a minimal deployable implementation; choose physical boundaries through discovery and ADRs.

## 6. Runtime view

1. A source snapshot identifies the repository, ref and commit. Discovery reads feature declarations and contracts. An inaccessible source is recorded, not silently omitted.
2. A component pipeline executes its own Cucumber checks at the declared level. Given data tables prepare typed fixtures. When exercises the real boundary; Then asserts independent expected results. A contract-aware adapter may emit concrete contract obligations linked to source scenarios and steps.
3. A participating component verifies its side using the agreed versioned contract. It does not need to import the original feature. Its independent pipeline publishes results and exact build identity.
4. ProtoCatalog correlates artifacts and evidence, shows local progress separately from contract compatibility and identifies required unverified participants.
5. A viewer selects a feature, scenario, ref comparison or explicit deployment/build set. The catalog projects the relevant graph and matrix, with links back to the evidence. An incompatible or missing required check prevents a verified-readiness claim.

No global orchestration is required. Selected E2E or real validation remains a separate quality gate.

## 7. Deployment view

The current baseline is the Rust HTTP walking skeleton, Compose profiles and GitHub Actions defined by the scaffold. No catalog ingestion, index, UI, storage, authentication or deployment topology has been implemented. Design the initial integration and data boundaries in a Grill Session; keep GitHub Actions thin and the local/CI runtime contract consistent.

### Walking skeleton (existing scaffold)

The generated project and reference project share a Rust HTTP service, WireMock, Cucumber acceptance tests and a k6 performance test. The greeting endpoint combines local logic with an upstream response. Readiness returns 503 when the required dependency fails. The HTTP client has a two-second timeout. The /health endpoint reports process health independently.

The initial load budget is p95 below 100 ms at five concurrent clients for 30 seconds on the Compose network, with zero unexpected failures and all content assertions passing. These are starter targets, not measured product requirements. Record runner conditions with measurements. No test results are asserted here.

## 8. Crosscutting concepts

- [Behaviour ownership, fixture semantics, test pyramid and actor discovery](concepts/behaviour-ownership.md)
- [Evidence, source identity, compatibility and branch-aware readiness](concepts/compatibility-evidence.md)

The UI should separate business actors from architecture participants and local checks from distributed verification. Start with a feature and its scenarios, provide step-level evidence, and allow drill-down into relevant components and contract edges. The compatibility matrix selects exact builds or deployment targets. Avoid an aggregate percentage without a defined denominator and scope.

## 9. Architecture decisions

See the [ADR index](../adr/README.md) and [bootstrap ADR](../adr/0009-bootstrap-protocatalog-from-scaffold.md). The [contract verification evaluation ADR](../adr/0010-evaluate-behaviour-derived-contract-verification.md) is Proposed. Existing Cucumber blackbox acceptance tests remain intact; UI, persistence, formats, adapters and concrete framework selection remain open.

## 10. Quality requirements (proposed acceptance scenarios)

| Quality | Observable requirement |
|---|---|
| Traceability | Given a reported failed interaction, navigate to its source contract revision, scenario/step, build and CI result, or see why the link is unresolved. |
| Correctness | Given an unverified version pair, never report it compatible based on a different pair. |
| Reproducibility | Reingesting the same source/run does not double-count progress or change its historical identity. |
| Branch awareness | Resolving a moving ref to a new commit does not rewrite historical evidence. |
| Transparency | Missing, stale, failed, skipped and not-applicable obligations are distinguishable. |
| Scalability | Discover a bounded repository set and incrementally update affected projections; establish volume and latency budgets through measurement. |
| Security | Respect repository and artifact access; do not expose secrets or sensitive fixture payloads through reports. |

No numeric product targets have yet been agreed.

## 11. Risks and technical debt

- A generated contract may capture accidental behavior rather than agreed expectations. Compare to explicit contracts and independently specified assertions.
- Source discovery is incomplete by nature: an absent edge is not proof of no dependency.
- Name-based mappings, mutable branch refs and inconsistent IDs can create false traceability. Flag ambiguity rather than guessing.
- Pairwise compatibility does not prove cross-service workflows, event delivery timing, security, performance or complete E2E behavior.
- Unsupported protocols or proprietary features can limit an adapter. Evaluate open-source coverage, especially asynchronous contracts.
- Fixture state leakage, inconclusive infrastructure checks and outdated or conflicting reports can falsely signal readiness.
- A central evidence index may become a bottleneck. Design ingestion to be asynchronous, idempotent and recoverable.

## 12. Glossary

| Term | Meaning |
|---|---|
| Behaviour owner | Component responsible for the observable behavior at its boundary |
| Business actor | Person, role or external system initiating or receiving behavior |
| Contract participant | Producer/provider or consumer with an obligation at an interface boundary |
| Behaviour projection | Selected view of the behavior graph and relevant evidence |
| Contract revision | Immutable identity of a specific interface agreement |
| Evidence | Attributable output of an executed verification or observed deployment |
| Release unit | Independently versioned and deployable component |
| Compatibility | Scope-limited assessment of an exact build combination against a contract revision |
| Readiness | Projection of applicable evidence against explicitly required obligations, not release authorization |

## Accepted first slice — CI publication

The [CI publication decision](../adr/0011-order-ci-publications-by-catalog-acceptance.md)
narrows the earlier proposed source-discovery and historical-evidence design.
The first ingestion path is a provider-neutral notifier container run at CI
start and after tests. Both calls are required CI gates.

Catalog acceptance order selects the current publication per repository and
branch. Unknown is retained until current evidence arrives. No deadline infers
failure. Only the latest report is retained permanently. Minimal start identity
records prevent duplicate delivery from resurrecting old publications.
Earlier historical evidence and branch-comparison concepts remain future
proposals and are not capabilities of this first slice.

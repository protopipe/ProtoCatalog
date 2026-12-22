# Compatibility and evidence

**Status:** Proposed

## Purpose

ProtoCatalog observes Git repositories, branches and CI results. Test execution remains with owning repositories and their pipelines. Two independent lines provide local scenario verification and distributed contract evidence. A contract links to originating feature, scenario and relevant steps. These relationships are many-to-many and independently inspectable. Neither line provides a complete end-to-end proof.

## Evidence and provenance

| Field | Meaning |
|---|---|
| Scope | Local scenario, interface contract or separately identified end-to-end check; declared test level and actual test boundary |
| Source | Repository identity, source path, Git ref, commit SHA, CI run and artifact reference |
| Identity | Component / release unit and immutable build or artifact identifier |
| Behaviour | Stable feature/scenario/step IDs, exact feature revision, example row if applicable |
| Contract | Contract ID, immutable revision or content digest, interaction ID and direction |
| Participants | Producer/provider and consumer identities and their exact build identities |
| Context | Environment and deployment identities for claims about deployed versions; experiment ID where available |
| Result | Outcome, execution timestamp, observation timestamp, evidence source and relevant failure reason |

A branch name is a moving reference. Evidence attaches to the commit and build observed in the CI run. Preserve the ref as observed and resolve branch heads separately. If the build cannot reliably be mapped to a commit, provenance remains incomplete. Environment names alone do not establish which versions were deployed together.

Preserve source records and distinguish execution time from ingestion time. Repeated observations of the same run must not create independent successes. Inaccessible repositories, unsupported formats and missing artifacts appear as discovery gaps. Sanitize evidence and avoid indexing sensitive fixture content unnecessarily.

## Compatibility assessment

A Pact-style matrix evaluates an exact producer/provider build, consumer build and contract revision. Each cell exposes the underlying evidence. A successful result for one pair does not establish compatibility for another pair merely because versions share a branch or label.

| Status | Interpretation |
|---|---|
| Verified compatible | All required producer/provider and consumer obligations in the selected interaction scope have applicable successful verification for the exact pair and contract revision |
| Incompatible | Applicable verification reports an actual contract violation for that combination |
| Unverified | Combination is identified but applicable evidence is absent, skipped or incomplete |
| Unknown | Required identities, contract revisions or evidence provenance cannot be established |
| Stale | Evidence exists but no longer satisfies an explicit applicability/freshness policy |

Freshness is separate from the recorded outcome. A stale failure remains visible historically. Conflicting results must retain the relevant runs and use a documented selection policy; until resolved, do not claim verified readiness. Infrastructure errors are not automatically contract incompatibility.

An absent edge does not prove no dependency exists. Declared architecture may include required interactions without observed evidence. Show intended and observed relationships separately and flag discrepancies. A contract-level pass does not prove domain-rule or transport-level correctness beyond its tested scope.

Illustrative matrix for a single interface revision:

| Consumer build / Provider build | P1 | P2 |
|---|---|---|
| C1 | Verified | Incompatible |
| C2 | Unverified | Verified |

Production and experiment target build sets are overlays, not assumptions that every version on a branch works together.

## Branch comparison and readiness

Resolve both refs to commit snapshots, then identify changed scenarios, contracts, builds and dependency declarations. Distinguish newly verified combinations, changed outcomes, missing evidence and changes that invalidate earlier applicability. A branch delta does not itself prove a release will be safe.

Feature and experiment readiness is a projection over explicitly required scenarios, participants and contracts for selected build sets and, where applicable, a declared environment. Every required obligation must have applicable successful evidence before the projection can report verified readiness. Failed, skipped, conflicting or otherwise inconclusive required checks prevent a verified-readiness claim. Unknown, stale and unverified requirements remain visible with reasons. Readiness does not authorize deployment or replace other required release gates and feedback.

Progress reports must identify their denominator: local implemented/verified steps or required scenario obligations, not arbitrary counts of runs. Keep distributed contract status and E2E evidence separate. Show both levels of matrix: component-pair compatibility and a feature/experiment view over required checks.

## Tool independence

Adapters may support Cucumber Messages, Pact, OpenAPI, AsyncAPI and tools such as Specmatic or Microcks. Selection remains open. Preserve source-specific evidence and report unsupported claims explicitly. ProtoCatalog evaluates evidence consistently across adapters, leaving execution and contract verification to owning pipelines.

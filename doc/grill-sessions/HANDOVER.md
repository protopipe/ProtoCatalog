# Resume CI publication discovery

Branch: feature/feature-file-discovery. Base: docs/protocatalog-architecture
at 559ec3771be7c68cd6374aae4c410efbd00acf1d. Do not start from main without
checking whether the proposed architecture has merged.

Read ci-publication.md, ../adr/0011-order-ci-publications-by-catalog-acceptance.md
and ../../tests/bdd/features/ci-publication.feature.

## Accepted behavior

A provider-neutral notifier container runs start and report as required CI
gates. Start sends source and run-attempt identity only. Catalog assigns a
tracking ID and atomically orders first accepted starts per repository/branch.
The newest accepted start becomes current with result unknown. Duplicate
starts return the old ID without changing current state. New attempts are
distinct even for the same SHA. Old reports cannot overwrite current state.
No deadlines. Missing reports remain unknown. Keep only the latest report
permanently, plus minimal deduplication identities. Reject malformed reports,
preserve state and fail the notifier step. Both commands fail after bounded
retries without acknowledgement.

## Current stage

Discovery specification only, tagged @WIP. Format validation is available.
No notifier or ingestion implementation, test bindings or product performance
tests exist. Existing readiness/greeting BDD belongs to the scaffold.
No implementation PR has been opened for this feature.

## Next work

Complete Three Amigos review of the final specification. Then follow Grill
Design. Agree payload/report format, authentication, persistence, retry bounds,
limits and measurable targets. Reflect the design in arc42 before BDD
implementation. Defer repository API enumeration, Cockpit, intermediate updates
and historical compatibility views.

## Agent efficiency

Coordinator inherits the user-selected session model. Small tasks use Luna,
review uses Sol. Use minimal context briefs and terse internal language only
when unambiguous. Read agents/communication.md. Avoid loading the previous
chat. Repository documents contain the accepted decisions.

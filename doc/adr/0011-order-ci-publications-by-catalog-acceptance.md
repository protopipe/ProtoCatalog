# Order CI publications by Catalog acceptance

## Status

Accepted during the CI publication Grill Session.

## Context

Providers use different run identifiers. Commit timestamps do not order rebuilds
or delivery. CI calls can be retried or arrive out of order. Product discovery
selected a latest-publication view per repository and branch.

## Decision

Use one provider-neutral notifier with start and report commands.
Start publishes source and run-attempt identity only. Acknowledgement returns
a tracking identifier. Both commands fail their CI step after bounded retries
when no acknowledgement is obtained.

Atomically assign each first accepted start a sequence within its repository
and branch. The latest accepted sequence becomes current with unknown result.
A duplicate start returns its original identifier without changing current
state. A new attempt may reference the same commit and becomes a new publication.
Reports must reference their start. Old reports cannot overwrite current state.

No deadline changes unknown into failure. Compilation without evidence leaves
verification unknown. Report delivery success and test success are separate.

Retain only the current publication report permanently. Retain the minimal
identities required for deduplication separately from report payloads.
The retention implementation and bounds remain to be designed.

Malformed reports are rejected with a validation error. Rejection leaves
the current publication unchanged and makes the notifier CI step exit nonzero.

## Consequences

First delivery order determines current state, including a delayed first start.
It does not claim to reflect provider creation order or Git ancestry.

This narrows the proposed historical evidence model in arc42 for this first
slice. Durable history and arbitrary historical compatibility queries are
outside this scope. Future history support requires an explicit decision.
Repository pull adapters, CI-provider-specific discovery and Cockpit integration
remain future work.

# CI publication discovery

## Story

As a Product Owner, I want CI runs to publish their source identity and
verification evidence to ProtoCatalog in order to track work and progress
across repositories independently of the Git hosting provider.

## Agreed behavior

- One notifier container exposes start and report commands.
- Start sends only repository, observed branch/ref, commit SHA, run and
  attempt identity. Catalog acknowledges it with a tracking identifier.
- Report submits feature files, Cucumber evidence and the pipeline outcome
  for the same publication. The final CI step runs after any test outcome.
- Both commands are required CI gates. Failure to obtain acknowledgement
  after bounded retries fails the corresponding CI step.
- A started publication without a final report retains an unknown result.
  No deadline or automatic overdue state is required.
- Publication status and verification outcomes remain separate. A received
  report is not proof that tests passed.
- Future intermediate updates may extend the protocol.
- Physical worker topology, storage and transport choices remain open.

## Accepted ordering and retention

Catalog atomically orders first accepted starts per repository and branch.
The source commit SHA identifies content and never determines order.
A start identity contains the CI source, run and attempt within that repository.
A duplicate start returns its original tracking identifier without changing
which publication is current. Concurrent first starts receive distinct
sequence numbers in Catalog acceptance order.

A new attempt becomes current with an unknown result, even for the same SHA.
Only the current tracking identifier may update the branch result.
A late report from an older publication cannot replace current state.
Only the latest publication report is retained permanently. Keep minimal
deduplication identities separately so a delayed retry cannot resurrect an
old publication. Cleanup policy and capacity limits belong in design.

If compilation stops before verification evidence exists, retain unknown.
No synthetic failed test result is published. Both notifier calls remain
required CI gates whenever they execute.

## Remaining design work

Agree on bounded retry settings, payload limits, authentication, persistence,
acknowledgement semantics and measurable registration/report targets.
Intermediate updates and report format adapters can extend the protocol.
No product implementation has started.

## Scope

The initial repository-pull discovery proposal has evolved into CI publication.
Provider-specific repository enumeration and Cockpit integration are deferred.
No product implementation has started.

## Accepted report validation

Reject malformed reports with a validation error. Leave current state unchanged
and make the notifier step fail visibly. Invalid content is not an acknowledged
publication. Transport retries cannot turn malformed content into valid evidence.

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

## Open acceptance question

If a build fails before producing Cucumber reports, should the final
publication accept the known pipeline failure and available feature files,
while showing verification evidence as missing?

## Proposed reliability behavior

Retrying delivery should not duplicate a publication or its evidence.
Repeated start calls for the same run attempt should return the same tracking
identifier. A new run attempt must retain a separate identity.
These examples require final acceptance during discovery.

## Scope

The initial repository-pull discovery proposal has evolved into CI publication.
Provider-specific repository enumeration and Cockpit integration are deferred.
No product implementation has started.

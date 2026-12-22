@WIP
Feature: CI verification publication
  As a product owner, I want to publish CI run identities and Gherkin verification outcomes in order to track behavior evidence for each repository revision.

  Rule: A CI start creates unknown verification tracking for a repository and branch.

    Example: A CI start records minimal run identity
      Given a CI run starts with repository, ref, commit SHA, CI source, run ID, and attempt
      When the start is accepted
      Then the notifier receives a tracking ID
      And the current verification status is unknown

    Example: A duplicate CI start preserves tracking
      Given a CI start with the same repository, ref, commit SHA, CI source, run ID, and attempt was accepted
      When the same start is accepted again
      Then the notifier receives the same tracking ID
      And current verification status is unchanged

    Example: A new attempt replaces previous tracking for the branch
      Given a CI attempt for a repository and branch has a tracking ID
      When a new attempt starts for the same repository, branch, and commit SHA
      Then the notifier receives a new tracking ID
      And current verification status is unknown

  Rule: Catalog acceptance order determines the current publication.

    Example: Two different starts are accepted in sequence
      Given run A and run B target the same repository and branch
      When Catalog first accepts A and then accepts B
      Then B is current even if A has a newer commit timestamp

    Example: An old start retries after a newer publication
      Given Catalog accepted run A and then made run B current
      When run A repeats its original start
      Then the notifier receives A's original tracking ID
      And B remains current

  Rule: Superseded reports are not retained as permanent branch history.

    Example: A new start replaces the last completed publication
      Given a completed publication A is current for a repository and branch
      When Catalog accepts a new publication B for that branch
      Then B is current with an unknown verification result
      And A's report is not retained as permanent history
      And A's start identity still prevents duplicate creation

  Rule: CI reports update verification only when they match current tracking.

    Example: A current run reports Gherkin verification outcomes
      Given a current CI tracking ID for a repository and branch
      When the run reports discovered features and Cucumber outcomes
      Then the current verification reflects those outcomes

    Example: An older attempt report cannot overwrite current status
      Given a newer CI attempt is current for a repository and branch
      When an older attempt reports verification outcomes
      Then current verification status is unchanged

    Example: A report with an unknown tracking ID cannot change current status
      Given a tracking ID is not current for a repository and branch
      When a report is submitted with that tracking ID
      Then current verification status is unchanged

    Example: Missing evidence remains unknown
      Given a CI run has started without a verification report
      When no report is received
      Then current verification status remains unknown

  Rule: Both CI notifier steps use bounded retries and fail when no acknowledgement arrives.

    Example: Start publication is acknowledged after a retry
      Given CI start publication receives no initial acknowledgement
      When the notifier retries within its configured bound
      Then start publication succeeds after acknowledgement

    Example: Start publication exhausts bounded retries
      Given CI start publication receives no acknowledgement
      When the notifier exhausts its configured retry bound
      Then the CI step exits nonzero

    Example: Report publication is acknowledged after a retry
      Given CI report publication receives no initial acknowledgement
      When the notifier retries within its configured bound
      Then report publication succeeds after acknowledgement

    Example: Report publication exhausts bounded retries
      Given CI report publication receives no acknowledgement
      When the notifier exhausts its configured retry bound
      Then the CI step exits nonzero

  Rule: Malformed reports cannot change publication state.

    Example: A current publication receives a malformed report
      Given a current publication with an unknown verification result
      When the notifier submits a malformed report
      Then Catalog rejects the report with a validation error
      And current publication state is unchanged
      And the notifier CI step exits nonzero

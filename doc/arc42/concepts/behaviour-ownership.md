# Behaviour ownership and behaviour-derived contracts

**Status:** Proposed

## Purpose and ownership

Feature files serve as tickets and living specifications. The component responsible for an observable boundary owns the corresponding feature and its scenarios. User-facing behavior normally starts at the UI: the Process Owner specifies visible actions and outcomes, not internal service rules. Domain behavior that is independently observable starts at the relevant API or event boundary. A process without a GUI may begin at a command, scheduled trigger or other observable entry point.

Backend scenarios specify domain rules and boundary outcomes. They do not repeat entire user journeys. A user-facing scenario may depend on backend behavior while retaining ownership of its own observable outcome.

Scenarios form a graph, not a tree. A scenario may depend on several domain scenarios, and several scenarios may depend on the same domain rule. Contract edges identify the relevant feature, scenario and step through stable identities, participating boundaries and the observable agreement. IDs should survive wording and file-location changes. An agreement change requires review of affected edges and participant checks. Repositories exchange contracts and identity references without importing each other's Cucumber source.

## Two quality assurance lines

- **Local behaviour verification:** Run the owning repository's scenarios. Tags select unit, integration or E2E suites; the runner and actual test boundary determine the execution level. Reuse behavior text where meaningful with different glue/adapters. Never mark an irrelevant step passed through a no-op. Keep required but unimplemented, skipped, failed and not-applicable steps distinct.
- **Distributed contract verification:** Independently verify producer/provider and consumer obligations. A participant can verify its own side without executing the originating feature. It may own a separate, more detailed scenario at its own boundary.

The test pyramid emerges through scenario decomposition and scope selection. Most fine-grained business rules can be tested close to the domain; component integration validates meaningful interfaces; representative end-to-end checks validate selected complete journeys. Passing the first two lines is not proof of end-to-end correctness. Cucumber tags operate on features, rules, scenarios and examples, not individual steps; any step-level relevance mappings must be explicit and independently reviewable.

## Given, When, Then

| Phase | Role |
|---|---|
| Given | Establish preconditions from shared, typed fixture data. Materialize as domain objects, local database fixtures, mock state or provider state. Setup is not itself a behavior interaction unless the scenario is explicitly testing it. |
| When | Exercise the actual stimulus on the component under test. Capture relevant requests, responses and emitted/received messages. |
| Then | Assert explicit expected outcomes, including selected fields, domain invariants and eventual observations. Attach evidence and contract references to the relevant steps. |

A contract-aware mock can provide data initialized by Given steps and record interaction expectations from When and Then. Do not bless the implementation's observed response as the expected value. Reconcile proposed consumer expectations with the accepted interface specification; conflicting requirements require review rather than silent regeneration.

Provider state is prepared independently for each verified interaction, including the applicable fixture values at that interaction. No implicit dependency on prior interaction order. Setup and cleanup prevent state leakage across scenarios. For asynchronous contracts, a producer's output is a consumer's input, which may act as its own When stimulus. Define event payload semantics and test applicable ordering, idempotence, correlation, versions and bounded waiting explicitly. An interface schema cannot alone prove these runtime properties.

## Participant discovery

Use named business actors and domain terminology consistently, optionally linked to a glossary or explicit registry. Natural language detection can suggest actor links but must not decide required technical obligations. Distinguish:

- declared business actors and architectural responsibilities;
- discovered producer/consumer interfaces and step-level bindings;
- actual participants exercised by a test run, reported with provenance.

Show discrepancies and missing links. Do not assume that all identified components execute the originating Cucumber scenario.

## Example (illustrative)

```gherkin
@feature:discounted-products
Feature: Discounted products

  @scenario:apply-discount @integration @e2e
  Scenario: Applying a product discount
    Given the following product exists:
      | id | price | currency |
      | A  | 20.00 | EUR      |
    When the Pricing Manager applies a 10% discount
    Then the Customer sees the product price of 18.00 EUR
```

The UI feature owns visible behavior and tests it against a controlled Pricing API mock. Its glue binds the When to a discount request and the Then to an expected price. The Pricing participant verifies its API contract independently; its own domain feature covers discount boundary conditions. A PriceChanged event published by Pricing has producer expectations and independently verified consumer obligations in Product. Product's own domain feature may start when that event arrives. The Given data can seed both the UI mock and relevant provider fixtures without copying the user journey.

A selected E2E run additionally tests the deployed journey. Example actors and tag syntax are proposals, not a mandatory naming standard.

## Consequences and open questions

Ownership stays close to observable behavior and stable edges support traceability over repositories. Maintaining identifiers, agreements, fixture bindings and isolated verification adds work. The [PactCucumber prototype](https://github.com/alwinmark/PactCucumber) is a reference for exploring scenario-derived contracts, not a verified production implementation.

The contract tool, fixture and ID conventions, adapter protocol, exact placement of feature suites and how to represent scenario-to-scenario links remain open. See [contract evaluation ADR](../../adr/0010-evaluate-behaviour-derived-contract-verification.md).

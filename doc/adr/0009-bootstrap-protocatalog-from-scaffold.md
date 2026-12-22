# Bootstrap ProtoCatalog from Protopipe Scaffold

## Status

Accepted

## Context

ProtoCatalog needs a runnable engineering baseline before its first product
feature. Noesis defines its intended purpose as a versioned behavior model
with observable feature progress.

## Decision

Generate from scaffold revision 4691995 using the rust-http profile.
Preserve the reference walking skeleton to prove HTTP, upstream integration,
BDD and performance execution. Keep the recorded GitHub source and generation
answers for later updates. Product behavior will be discovered through Grill
Sessions and introduced on separate feature branches.

## Consequences

The rust-example name describes the reference slice. It does not implement
catalog behavior. Initial template ADRs document adopted defaults and may be
superseded by product decisions. No product storage model is chosen here.

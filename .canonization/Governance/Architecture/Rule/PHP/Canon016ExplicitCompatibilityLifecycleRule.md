# Canon016ExplicitCompatibilityLifecycleRule — Compatibility Surfaces Require an Explicit Lifecycle

## Identity

Canon: `Canon016`
Gating coverage: pending deterministic enforcement.
Inspection evidence: `php-compatibility-lifecycle`.

## Requirement
A legacy alias, deprecated API, compatibility wrapper, transitional mapping, or migration bridge must state why it exists and the condition under which it is removed.

## Prohibited
Do not preserve duplicate old/new architecture indefinitely without an explicit compatibility purpose, deprecation signal, migration owner, or removal condition.

## Rationale
Unbounded compatibility turns a migration into permanent dual architecture and makes both contracts appear equally canonical.

## Exceptions
Long-lived public backward compatibility may remain when it is an intentional supported product contract; it still requires explicit status and ownership rather than accidental survival.

## Guardability
The lifecycle requirement remains mandatory. Inspecting reports PHP filenames suggesting compatibility without recognized text markers. Neither a filename nor a marker establishes actual compatibility ownership or lifecycle completeness. No deterministic metadata schema or mandatory predicate is qualified.

Inspection findings are evidence for review; they are not a PASS or FAIL for this Canon. The owner requirement remains active independent of automation coverage.

## Evidence Contract
```yaml
evidence_contract:
  gating_coverage: pending
  inspection_analyzers: [php-compatibility-lifecycle]
  coverage: "all tracked current source and configuration surfaces capable of carrying compatibility APIs or mappings"
  extraction: [deprecated_markers, legacy_aliases, wrappers, transitional_mappings, lifecycle_metadata]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [compatibility_candidate_without_lifecycle, public_backward_compatibility_claim, removal_condition_ambiguous]
  executable_evidence: ["Inspecting php-compatibility-lifecycle findings"]
```

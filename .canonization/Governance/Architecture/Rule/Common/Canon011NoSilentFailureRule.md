# Canon011NoSilentFailureRule — Mandatory Failures Must Not Be Silenced

## Identity

Canon: `Canon011`
Independent Gating rules: `PHP/Canon011NoSilentFailureRule.php` (`canon.011.no_silent_failure`), `Python/Canon011NoSilentFailureRule.php` (`canon.011.python.no_silent_failure`).

## Requirement
When an operation is required by the active contract, failure must remain observable. Propagate, translate, or explicitly report the failure. A fallback is valid only when fallback behavior is itself part of the declared contract.

## Prohibited
Do not use empty `catch` blocks, blanket exception swallowing, or `catch` branches that silently return empty/null/false success-like values for mandatory operations. The same requirement applies to equivalent Python exception handlers (for example, a handler containing only `pass` or a silent empty-value return).

## Rationale
Silent failure destroys causality and converts infrastructure or domain defects into misleading business state.

## Exceptions
Best-effort telemetry, optional enrichment, probing, and other explicitly non-authoritative operations may suppress failure when the contract states that behavior and the suppression remains diagnosable where appropriate.

## Guardability
Hard for empty catches and known swallow patterns; semantic for deciding whether a fallback is contractually valid. The existing PHP check retains its scope and result semantics. The PHP and Python rules are selected, executed and reported independently. The Python rule requires explicitly declared production source roots; it never invokes the PHP rule. A selected Python scan must fail rather than report a pass if its declared roots cannot be inventoried or parsed.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python]
  coverage: "all production PHP files (existing src/ contour); all Python source files within explicitly declared component.python_source_roots when configured"
  extraction: [catch_blocks, exception_suppression_patterns, fallback_return_patterns, error_handling_candidates, python_except_handler_locations_and_body_shapes, python_source_inventory_and_parse_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [fallback_contract_ambiguous, candidate_behavior_depends_on_callee, indirect_error_translation, python_source_coverage_or_parse_failure]
  executable_evidence: ["Gating Canon011 existing PHP candidate paths and patterns", "Gating Canon011 Python AST candidate paths and line numbers when explicitly configured"]
```

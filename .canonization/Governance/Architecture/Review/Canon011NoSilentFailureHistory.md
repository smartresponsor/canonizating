> Historical record only. Explicit owner decision: industry quality, not active architecture. Original identity reserved. Inspecting PR #32 merged f225c782f626df5ebe214cc79bcef3ea33f2032e owns php-silent-failure, python-silent-failure, typescript-silent-failure, javascript-silent-failure. The original document follows verbatim for provenance.

---

# Canon011NoSilentFailureRule — Mandatory Failures Must Not Be Silenced

## Identity

Canon: `Canon011`
Independent Gating rules: `PHP/Canon011NoSilentFailureRule.php` (`canon.011.no_silent_failure`), `Python/Canon011NoSilentFailureRule.php` (`canon.011.python.no_silent_failure`), `TypeScript/Canon011NoSilentFailureRule.php` (`canon.011.typescript.no_silent_failure`), `JavaScript/Canon011NoSilentFailureRule.php` (`canon.011.javascript.no_silent_failure`).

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

The independent TypeScript and JavaScript AST rules examine catch clauses in their respective explicit production roots. Empty or inert catch handlers fail; direct empty-value returns and syntactically empty or empty-return .catch callbacks are review candidates. A .catch call is not proof of a Promise or a mandatory operation. No consumer code, configuration, dependency or plugin is executed. Invalid scope, parser unavailability or reported parser diagnostics fail closed. The initial contour is syntactic evidence, not a proof of error propagation or complete language validity.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "all production PHP files (existing src/ contour); all Python source files within explicitly declared component.python_source_roots when configured; TypeScript and JavaScript catch syntax in respective declared production roots"
  extraction: [catch_blocks, exception_suppression_patterns, fallback_return_patterns, error_handling_candidates, python_except_handler_locations_and_body_shapes, python_source_inventory_and_parse_status, js_ts_catch_ast_locations, parser_evidence_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [fallback_contract_ambiguous, candidate_behavior_depends_on_callee, indirect_error_translation, python_source_coverage_or_parse_failure, js_ts_scope_or_parser_failure, catch_callback_receiver_ambiguous]
  executable_evidence: ["Gating Canon011 existing PHP candidate paths and patterns", "Gating Canon011 Python AST candidate paths and line numbers when explicitly configured", "Gating TypeScript Canon011 AST findings", "Gating JavaScript Canon011 AST findings"]
```

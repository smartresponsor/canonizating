# Canon015NoToolingArchitectureLeakRule — Tooling Must Not Become a Shadow Runtime Architecture

## Identity

Canon: `Canon015`
Gating coverage: pending deterministic enforcement.
Inspection evidence: `php-tooling`, `python-tooling`, `typescript-tooling`, `javascript-tooling`.

## Requirement
Temporary migration, maintenance, and repository tooling may live outside `src/`, but stable reusable runtime/business behavior belongs in the corresponding typed `src/<Role>/...` tree.

## Prohibited
Do not keep persistent parsers, resolvers, repositories, policies, domain/application services, or other reusable runtime classes under `tool/`, `tools/`, `script/`, or equivalent utility roots as an alternative architecture.

## Rationale
Tool roots have weaker lifecycle and dependency contracts. Allowing stable application logic to accumulate there creates an ungoverned second source tree.

## Exceptions
One-shot migration helpers, repository automation, build/release scripts, diagnostics, generators, and maintenance entry scripts may remain tooling when their implementation is genuinely tooling-specific.

## Guardability
Stable runtime/business behavior must remain in the typed source tree; legitimate engineering tooling remains allowed. Inspecting reports the existing independent PHP/Python/TypeScript/JavaScript tooling type candidates. Declaration evidence does not establish runtime use, import closure or function-only leakage. No deterministic runtime dependency predicate is qualified.

Inspection findings are evidence for review; they are not a PASS or FAIL for this Canon. The owner requirement remains active independent of automation coverage.

## Evidence Contract
```yaml
evidence_contract:
  gating_coverage: pending
  inspection_analyzers: [php-tooling, python-tooling, typescript-tooling, javascript-tooling]
  coverage: "existing PHP tooling contour; Python, TypeScript and JavaScript named top-level type candidates under four repository-root tooling directories"
  extraction: [relative_path, namespace, declared_type_name, role_suffix, imports, ast_declaration_locations, tooling_inventory_and_parser_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [namespaced_reusable_type_candidate, runtime_usage_reference, tooling_vs_runtime_role_ambiguous, scope_or_parser_failure]
  executable_evidence: ["Inspecting php-tooling findings", "Inspecting python-tooling findings", "Inspecting typescript-tooling findings", "Inspecting javascript-tooling findings"]
```

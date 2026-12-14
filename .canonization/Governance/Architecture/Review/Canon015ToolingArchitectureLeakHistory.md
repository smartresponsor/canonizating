> Historical record only. Final explicit owner classification: industry code quality, not an active Canonization rule. The prior temporary restoration is superseded. The original identity is reserved; review guidance and independent analyzers belong to Inspecting.

# Canon015NoToolingArchitectureLeakRule — Tooling Must Not Become a Shadow Runtime Architecture

## Identity

Canon: `Canon015`
Independent Gating rules: `PHP/Canon015NoToolingArchitectureLeakRule.php` (`canon.015.no_tooling_architecture_leak`), `Python/Canon015NoToolingArchitectureLeakRule.php` (`canon.015.python.no_tooling_architecture_leak`), `TypeScript/Canon015NoToolingArchitectureLeakRule.php` (`canon.015.typescript.no_tooling_architecture_leak`), `JavaScript/Canon015NoToolingArchitectureLeakRule.php` (`canon.015.javascript.no_tooling_architecture_leak`).

## Requirement
Temporary migration, maintenance, and repository tooling may live outside `src/`, but stable reusable runtime/business behavior belongs in the corresponding typed `src/<Role>/...` tree.

## Prohibited
Do not keep persistent parsers, resolvers, repositories, policies, domain/application services, or other reusable runtime classes under `tool/`, `tools/`, `script/`, or equivalent utility roots as an alternative architecture.

## Rationale
Tool roots have weaker lifecycle and dependency contracts. Allowing stable application logic to accumulate there creates an ungoverned second source tree.

## Exceptions
One-shot migration helpers, repository automation, build/release scripts, diagnostics, generators, and maintenance entry scripts may remain tooling when their implementation is genuinely tooling-specific.

## Guardability
Known reusable types in tooling roots are review candidates (the existing PHP executor emits warning); semantic evidence is required to establish that a tool has become stable runtime behavior.

## Independent language evidence

Existing PHP behavior is unchanged. Python, TypeScript and JavaScript independently inventory their own source extensions under the repository-root directories `tool/`, `tools/`, `script/` and `scripts/`. Absent roots or roots containing no selected source files are valid. Aliased, inaccessible or malformed tooling roots and incomplete parser evidence fail. No production source-root configuration is required. The neutral inventory utility permits empty inventories only for this explicitly optional scope; ordinary production-root requirements are unchanged.

Python examines top-level named class declarations. TypeScript examines top-level named classes, interfaces, enums and type aliases; JavaScript examines top-level named classes. Both ECMAScript stacks also examine direct variable-bound class expressions with identifier bindings. These are advisory candidates regardless of export status; a genuine tooling-specific type may remain after review. Function-only one-shot entry scripts are not flagged by this contour. No generic stub-file exemption is introduced for non-PHP source: selected files must be parseable. No target code, dependency or configuration is executed.

This initial AST contour does not establish whether a declaration is called by runtime, resolve imports, inspect build/deployment manifests, classify function-only runtime logic, or scan arbitrary nested utility roots. It therefore cannot prove absence of shadow runtime architecture. PHP's existing stub exclusions remain unchanged. NodeJS selects its actual source language. No rule invokes another rule.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP tooling contour; Python, TypeScript and JavaScript named top-level type candidates under four repository-root tooling directories"
  extraction: [relative_path, namespace, declared_type_name, role_suffix, imports, ast_declaration_locations, tooling_inventory_and_parser_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [namespaced_reusable_type_candidate, runtime_usage_reference, tooling_vs_runtime_role_ambiguous, scope_or_parser_failure]
  executable_evidence: ["Gating PHP Canon015 findings", "Gating Python Canon015 AST candidates", "Gating TypeScript Canon015 AST candidates", "Gating JavaScript Canon015 AST candidates"]
```

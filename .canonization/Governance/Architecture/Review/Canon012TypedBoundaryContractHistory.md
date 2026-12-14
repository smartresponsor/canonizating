> Historical migration record. The retirement of the normative rule was superseded by the owner clarification; the active original identity is restored in Rule/Common/Canon012TypedBoundaryContractRule.md. Only the advisory executor was transferred.

# Retired Canon012 — historical architecture guidance

Retired from the active normative inventory after destination parity qualification. This identity remains reserved and must not be reused. Inspecting PR #29 merged c274f5f4232e91359da04ba0583a4bb32744467a owns independent php-typed-boundary, python-typed-boundary, typescript-typed-boundary and javascript-typed-boundary analyzers. Broad annotations are candidates, not proof of a forbidden stable internal contract. Explicit scope and parser errors are inspection completeness concerns. Original rule retained verbatim below for provenance.

---

# Canon012TypedBoundaryContractRule — Dynamic Boundaries Must Become Typed Contracts

## Identity

Canon: `Canon012`
Independent Gating rules: `PHP/Canon012TypedBoundaryContractRule.php` (`canon.012.typed_boundary_contract`), `Python/Canon012TypedBoundaryContractRule.php` (`canon.012.python.typed_boundary_contract`), `TypeScript/Canon012TypedBoundaryContractRule.php` (`canon.012.typescript.typed_boundary_contract`), `JavaScript/Canon012TypedBoundaryContractRule.php` (`canon.012.javascript.typed_boundary_contract`).

## Requirement
Dynamic external or framework data may enter as arrays or mixed values at a real boundary, but meaningful application contracts must be translated into typed DTOs, value objects, enums, entities, or other explicit typed structures before they become stable internal API.

## Prohibited
Do not use `array<string, mixed>`, unshaped arrays, or `mixed` as the normal long-lived contract between application services when the structure has stable business meaning. In Python, equivalent broad dynamic annotations (such as `Any`, `object`, a bare mapping/container, or a mapping with an unrestricted value type) on stable internal signatures require the same architectural review.

## Rationale
Static analysis can validate declared types; this canon decides where architectural typing is required and prevents transport/config shapes from leaking through the application.

## Exceptions
Configuration readers, decoded external payloads, framework metadata, generic serialization infrastructure, and intentionally dynamic extension points may remain dynamic at their boundary.

## Guardability
Semantic with hard candidates. Gating may identify public mixed/array contracts in selected internal role roots, while profiles define legitimate dynamic boundaries. Python independently examines explicit parameter and return annotations of module-level functions and class methods (including async, excluding double-underscore names) in declared `component.python_typed_boundary_internal_roots`. Broad dynamic shapes are review candidates, not proven violations. Missing annotations and ordinary type errors remain native static-analysis concerns. Local nested functions are outside this contour. Selected Python checks fail on invalid, empty, unreadable or unparseable scope.

TypeScript and JavaScript independently inspect explicit internal signatures within `component.typescript_typed_boundary_internal_roots` and `component.javascript_typed_boundary_internal_roots`. TypeScript uses native annotations; JavaScript uses attached JSDoc parameter/return annotations. Known broad shapes (any, unknown, object, unrestricted common containers and broad index signatures) are review candidates. Inspect top-level function declarations, direct top-level variable function/arrow initializers, and non-private methods/accessors/constructors of top-level classes (TS interface methods also). No type checker, arbitrary aliases, missing annotations, inferred contracts or nested signatures are covered. Invalid scope, unavailable parser or reported parser diagnostics fail. NodeJS uses the actual source language.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP internal role roots; Python module functions and class methods except double-underscore names in explicitly declared python_typed_boundary_internal_roots; TS explicit annotations and JS JSDoc on selected internal signatures"
  extraction: [relative_path, declared_type, method_signature, parameter_types, return_type, phpdoc_shape_types, python_explicit_annotation_shapes, python_signature_locations, python_inventory_and_parse_status, ts_explicit_type_nodes, js_jsdoc_type_nodes, js_ts_signature_locations, parser_evidence_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [mixed_or_unshaped_array_candidate, framework_boundary_ambiguity, intentionally_dynamic_extension_point, python_scope_or_parse_failure, js_ts_scope_or_parser_failure]
  executable_evidence: ["Gating PHP Canon012 findings", "Gating Python Canon012 AST signature candidates", "Gating TypeScript Canon012 AST candidates", "Gating JavaScript Canon012 JSDoc AST candidates"]
```

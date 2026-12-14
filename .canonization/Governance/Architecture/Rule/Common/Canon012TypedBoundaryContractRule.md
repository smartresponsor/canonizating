# Canon012TypedBoundaryContractRule — Dynamic Boundaries Must Become Typed Contracts

## Identity

Canon: `Canon012`
Gating coverage: pending deterministic enforcement.
Inspection evidence: `php-typed-boundary`, `python-typed-boundary`, `typescript-typed-boundary`, `javascript-typed-boundary`.

## Requirement
Dynamic external or framework data may enter as arrays or mixed values at a real boundary, but meaningful application contracts must be translated into typed DTOs, value objects, enums, entities, or other explicit typed structures before they become stable internal API.

## Prohibited
Do not use `array<string, mixed>`, unshaped arrays, or `mixed` as the normal long-lived contract between application services when the structure has stable business meaning. In Python, equivalent broad dynamic annotations (such as `Any`, `object`, a bare mapping/container, or a mapping with an unrestricted value type) on stable internal signatures require the same architectural review.

## Rationale
Static analysis can validate declared types; this canon decides where architectural typing is required and prevents transport/config shapes from leaking through the application.

## Exceptions
Configuration readers, decoded external payloads, framework metadata, generic serialization infrastructure, and intentionally dynamic extension points may remain dynamic at their boundary.

## Guardability
Explicit internal typing remains mandatory where the normative rule applies. Inspecting identifies broad PHP return contracts and Python/TypeScript/JavaScript signature candidates within explicitly configured internal roots. These findings require contextual review; parser/scope failures are inspection errors. Ordinary type errors remain native-tooling concerns. No deterministic predicate proving a forbidden stable contract is qualified.

Inspection findings are evidence for review; they are not a PASS or FAIL for this Canon. The owner requirement remains active independent of automation coverage.

## Evidence Contract
```yaml
evidence_contract:
  gating_coverage: pending
  inspection_analyzers: [php-typed-boundary, python-typed-boundary, typescript-typed-boundary, javascript-typed-boundary]
  coverage: "existing PHP internal role roots; Python module functions and class methods except double-underscore names in explicitly declared Python internal roots in .inspecting-typed-boundary.json; TS explicit annotations and JS JSDoc on selected internal signatures"
  extraction: [relative_path, declared_type, method_signature, parameter_types, return_type, phpdoc_shape_types, python_explicit_annotation_shapes, python_signature_locations, python_inventory_and_parse_status, ts_explicit_type_nodes, js_jsdoc_type_nodes, js_ts_signature_locations, parser_evidence_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [mixed_or_unshaped_array_candidate, framework_boundary_ambiguity, intentionally_dynamic_extension_point, python_scope_or_parse_failure, js_ts_scope_or_parser_failure]
  executable_evidence: ["Inspecting php-typed-boundary findings", "Inspecting python-typed-boundary findings", "Inspecting typescript-typed-boundary findings", "Inspecting javascript-typed-boundary findings"]
```

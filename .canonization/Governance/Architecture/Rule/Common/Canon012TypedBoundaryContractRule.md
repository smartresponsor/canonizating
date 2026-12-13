# Canon012TypedBoundaryContractRule — Dynamic Boundaries Must Become Typed Contracts

## Identity

Canon: `Canon012`
Independent Gating rules: `PHP/Canon012TypedBoundaryContractRule.php` (`canon.012.typed_boundary_contract`), `Python/Canon012TypedBoundaryContractRule.php` (`canon.012.python.typed_boundary_contract`).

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

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python]
  coverage: "existing PHP internal role roots; Python module functions and class methods except double-underscore names in explicitly declared python_typed_boundary_internal_roots"
  extraction: [relative_path, declared_type, method_signature, parameter_types, return_type, phpdoc_shape_types, python_explicit_annotation_shapes, python_signature_locations, python_inventory_and_parse_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [mixed_or_unshaped_array_candidate, framework_boundary_ambiguity, intentionally_dynamic_extension_point, python_scope_or_parse_failure]
  executable_evidence: ["Gating PHP Canon012 findings", "Gating Python Canon012 AST signature candidates"]
```

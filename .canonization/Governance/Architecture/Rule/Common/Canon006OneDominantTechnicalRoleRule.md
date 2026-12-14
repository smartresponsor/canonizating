# Canon006OneDominantTechnicalRoleRule — One Class Has One Dominant Technical Role

## Identity

Canon: `Canon006`
Independent Gating rules: `PHP/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.dominant_technical_role`), `Python/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.python.dominant_technical_role`), `TypeScript/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.typescript.dominant_technical_role`), `JavaScript/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.javascript.dominant_technical_role`).

## Requirement
Class name and filesystem location must express one dominant technical role. First-class roles such as Builder, Responder, Policy, Repository, or Service must use their own role suffix and role tree.

## Language-native responsibilities

The PHP class suffix requirement and its existing enforcement remain unchanged. In Python, TypeScript and JavaScript a cohesive module or function may own a technical responsibility without introducing a class or repeating its directory role. Whenever a module filename explicitly expresses a technical role, that role must precede its context: `builder/builder_invoice.py`, `builder/builder.invoice.ts`, `builder/builderInvoice.js`. The inverse `builder/invoice_builder.py`, `builder/invoice.builder.ts`, `builder/invoiceBuilder.js` is prohibited even inside the correct role directory. `service/builder_invoice.py` also fails because the explicit role conflicts with its root. A neutral module such as `builder/invoice.py` or `service/billing/calculate.py` needs no repeated role. No mandatory extra directory level is introduced. This module-token ordering does not revise PHP or Python class-name suffix conventions.

In the initial Python implementation, inspect source filenames and top-level class names using the native AST without importing target code. TypeScript and JavaScript independently inspect module filenames (camelCase, PascalCase, snake_case, kebab-case or dotted role tokens) and AST names of top-level class declarations and direct top-level variable-bound class expressions. Both the identifier binding and an explicitly different class expression name are inspected. Leading and trailing recognized role tokens in class names are location evidence; multiple distinct roles require review. Class names are not subject to the module-only token-order prohibition. Nested classes, anonymous classes without an identifier binding, interfaces, arbitrary function names, imports, aliases and behavioral role inference are outside this contour. A recognized role at the end of a module name after any context token is a hard token-order failure, even when another role already appears first. Prefix roles are checked against the directory root; a recognized single role versus a different known role root fails. Adjacent compound prefix roles or an explicit prefix role under an unrecognized directory root are review candidates. Python top-level classes retain their existing suffix-based comparison. Interior-only role words without a prefix or suffix are not deterministically classified by this contour. Flat modules still obey explicit module-token order but have no directory-role comparison; their first-token topology remains Canon001's concern. The recognized role vocabulary is explicit and reviewable, not an exhaustive ontology. NodeJS uses the applicable JS/TS rule.

## Prohibited
Do not hide first-class builders/responders/policies in `Service/`, combine technical-role suffixes merely as taxonomy workarounds, or place a class in a tree that contradicts its role suffix.

## Rationale
The dominant role should be visible before implementation details are read, preventing `Service/` from becoming a generic application-code bucket.

## Good examples
`Builder/Listing/FacetListingCriteriaBuilder.php`, `Responder/Api/FacetResponder.php`, `Policy/Access/FacetAccessPolicy.php`.

## Bad examples
`FacetingListingCriteriaBuilderService`, `OfferResponderService`, `GatewayAdapterService` when the compound name only hides a first-class role.

## Exceptions
Compound names are allowed when the compound responsibility is real and evidenced by behavior/usage, not naming preference.

## Guardability
Semantic with hard checks for known conflicting suffix/path combinations. Selected non-PHP checks require explicit production package/source roots. Invalid, overlapping, aliased, individually empty or inaccessible roots fail. Python parse failure, TS/JS reported parser diagnostics, unavailable parser or incomplete bounded evidence also fail. None of the independent checks invokes another rule; no pass proves semantic cohesion.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP source contour; Python module paths and top-level class names; TypeScript and JavaScript module paths and top-level named class evidence within respective declared source roots"
  extraction: [relative_path, declared_type_name, role_root, role_suffixes, module_role_prefix_and_suffix_tokens, extends_implements, language_native_role_tokens, python_top_level_class_locations, js_ts_top_level_class_locations, source_inventory_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [compound_role_name, module_role_token_order_conflict, suffix_root_conflict, ambiguous_real_responsibility, unknown_role_root, source_scope_failure, python_parse_failure, js_ts_parser_or_scope_failure]
  executable_evidence: ["Gating PHP Canon006 findings", "Gating Python Canon006 AST/name findings", "Gating TypeScript Canon006 module-name and AST class findings", "Gating JavaScript Canon006 module-name and AST class findings"]
```

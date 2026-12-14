# Canon006OneDominantTechnicalRoleRule — One Class Has One Dominant Technical Role

## Identity

Canon: `Canon006`
Independent Gating rules: `PHP/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.dominant_technical_role`), `Python/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.python.dominant_technical_role`), `TypeScript/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.typescript.dominant_technical_role`), `JavaScript/Canon006OneDominantTechnicalRoleRule.php` (`canon.006.javascript.dominant_technical_role`).

## Requirement
Class name and filesystem location must express one dominant technical role. First-class roles such as Builder, Responder, Policy, Repository, or Service must use their own role suffix and role tree.

## Language-native responsibilities

The PHP requirement and its existing enforcement remain unchanged. In Python, TypeScript and JavaScript a cohesive module or function may own a technical responsibility without introducing a class or mandatory role suffix. Explicit role tokens at the end of module/type names provide deterministic evidence. For example, `builder/invoice_builder.py`, `builder/invoice.builder.ts` and `builder/invoiceBuilder.js` align an explicitly named role with the role root. `service/invoice_builder.py`, `service/invoice.builder.ts` and `service/invoiceBuilder.js` conflict with that role. Ordinary `service/billing/calculate.py` (or .ts/.js) does not require a suffix or wrapper class.

In the initial Python implementation, inspect source filenames and top-level class names using the native AST without importing target code. TypeScript and JavaScript initially inspect module filenames only (camelCase, PascalCase, snake_case, kebab-case or dotted role tokens); they do not attest declarations, syntax, imports or behavior. Known explicit single role versus a different known role root fails. Adjacent compound role tokens or an explicit role under an unrecognized directory root are review candidates. Flat modules have no directory-role comparison; their first-token topology remains Canon001's concern. The recognized role vocabulary is explicit and reviewable, not an exhaustive ontology. NodeJS uses the applicable JS/TS rule.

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
Semantic with hard checks for known conflicting suffix/path combinations. Selected non-PHP checks require explicit production package/source roots. Invalid, overlapping, aliased, individually empty or inaccessible roots fail. Python parse failure also fails. None of the independent checks invokes another rule; no pass proves semantic cohesion.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP source contour; Python module paths and top-level class names; TypeScript and JavaScript module paths within respective declared source roots"
  extraction: [relative_path, declared_type_name, role_root, role_suffixes, extends_implements, language_native_role_tokens, python_top_level_class_locations, source_inventory_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [compound_role_name, suffix_root_conflict, ambiguous_real_responsibility, unknown_role_root, source_scope_failure, python_parse_failure]
  executable_evidence: ["Gating PHP Canon006 findings", "Gating Python Canon006 AST/name findings", "Gating TypeScript Canon006 module-name findings", "Gating JavaScript Canon006 module-name findings"]
```

# Canon019NoAlternativeLayerTaxonomyRule — Do Not Introduce a Competing Layer Taxonomy

## Identity

Canon: `Canon019`
Independent Gating rules: `PHP/Canon019NoAlternativeLayerTaxonomyRule.php` (`canon.019.no_alternative_layer_taxonomy`), `Python/Canon019NoAlternativeLayerTaxonomyRule.php` (`canon.019.python.no_alternative_layer_taxonomy`), `TypeScript/Canon019NoAlternativeLayerTaxonomyRule.php` (`canon.019.typescript.no_alternative_layer_taxonomy`), `JavaScript/Canon019NoAlternativeLayerTaxonomyRule.php` (`canon.019.javascript.no_alternative_layer_taxonomy`).

## Requirement
Platform Symfony components use technical-role topology rather than a parallel Domain/Application/Infrastructure or Port/Adapter/Adaptor architecture. Stable concepts belong under their actual technical role roots.

## Prohibited
Do not introduce `src/Domain/`, `src/Application/`, `src/Infrastructure/`, `src/Port/`, `src/Adapter/`, or `src/Adaptor/` as competing architectural layer roots.

## Python source topology

The same prohibition applies to competing layer directories immediately below each declared Python production package root (`component.python_source_roots`). The independent Python check rejects case-insensitive singular and plural spellings of domain, application, infrastructure, port, adapter and adaptor at that level, including empty directories. For example, `src/app/domain/` and `src/app/adapters/` are prohibited; `src/app/service/domain/` is not a root-layer violation. Deeper contextual names and terminal module names are not automatically classified as layers. The check reads paths only; it does not attest semantic responsibility or invoke Canon001. Invalid, aliased, overlapping, inaccessible or individually empty package scopes fail rather than reduce coverage.

## TypeScript and JavaScript source topology

The independent TS and JS checks reject case-insensitive singular/plural domain, application, infrastructure, port, adapter and adaptor directories directly below their own declared production roots, including empty directories. A deeper contextual directory or a terminal module is not automatically an architectural layer. Invalid, overlapping, aliased, inaccessible or individually empty roots fail. No source bodies are read, and no other rule is executed. NodeJS selects the actual source language rather than a duplicate runtime-topology rule.

## Rationale
Those taxonomies can be valid in other systems, but in this platform they create a second organizing principle that conflicts with the role-first component canon and makes placement ambiguous for both humans and agents.

## Exceptions
Words such as Domain or Application may appear deeper in a path when they are genuine semantic context rather than an architectural root. Explicit external-library namespaces are unaffected.

## Guardability
Hard at `src/` root; semantic only for suspicious deeper reuse of layer vocabulary.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP src/ contour; direct directory children of declared Python, TypeScript and JavaScript production roots, including empty directories"
  extraction: [top_level_directory_names, deeper_layer_vocabulary_hits, python_package_relative_directory, python_inventory_status, js_ts_root_directory_names, js_ts_inventory_status]
  body_read: prohibited
  reasoning: candidates_only
  escalation: [deeper_layer_token_with_contextual_meaning, python_scope_failure, js_ts_scope_failure]
  executable_evidence: ["Gating PHP Canon019 findings", "Gating Python Canon019 package-relative forbidden root findings", "Gating TypeScript Canon019 forbidden root findings", "Gating JavaScript Canon019 forbidden root findings"]
```

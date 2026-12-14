# Canon004SubjectFolderPlacementRule — Subject Follows Technical Role

## Identity

Canon: `Canon004`
Independent Gating rules: `PHP/Canon004SubjectFolderPlacementRule.php` (`canon.004.subject_folder_placement`), `Python/Canon004SubjectFolderPlacementRule.php` (`canon.004.python.subject_folder_placement`), `TypeScript/Canon004SubjectFolderPlacementRule.php` (`canon.004.typescript.subject_folder_placement`), `JavaScript/Canon004SubjectFolderPlacementRule.php` (`canon.004.javascript.subject_folder_placement`).

## Requirement
Technical role comes first. A real subject, business context or coherent family may follow that role directly. No minimum numeric depth or mandatory intermediate technical-direction directory is required. Operation and Operations are prohibited directory tokens (case-insensitive) in production source paths below the source root. There is no contextual exception to this prohibition. Terminal type and module names are unaffected. A subject may instead appear in the terminal type or module name. Canon001 owns general role-first recognition; Canon005 owns meaningful grouping and redundant buckets.

For Cruding (configured subject Crud), `src/Service/Crud/CrudApiCreateOperation.php` and `src/Service/CrudApiCreateOperation.php` are valid. `src/Service/Operation/Crud/CrudApiCreateOperation.php` is prohibited; remove the Operation directory level. `src/Crud/Service/CrudApiCreateOperation.php` is subject-first and prohibited. A meaningful Category or Billing directory may follow Service directly.

For Python, `src/app/service/category/create.py` and `src/app/service/billing.py` are valid. TypeScript and JavaScript use the same rule relative to their own declared application source roots, e.g. `src/service/category/create.ts` or `src/service/billing.js`. NodeJS selects the applicable JS/TS rule; no runtime-specific depth invariant exists. Rust and other future stacks follow the same normative principle but require their own admitted executable implementation.

## Rationale
The hierarchy is technical role, optional meaningful context or specialization, then implementation. Neither mandatory depth nor mandatory flattening establishes semantic quality.

## PHP Entity infrastructure
Preserve the existing Doctrine-specific restrictions: flat `src/Entity/FacetEntity.php` or `src/Entity/Attachment/AttachmentEntity.php` are valid. A mapping/domain grouping directly below Entity is allowed; another directory beneath that grouping is not. The terminal persistence class and filename must end in Entity. This PHP-specific constraint does not impose a numeric depth on ordinary role trees or other stacks.

## Natural component vocabulary
Use configured subject vocabulary rather than mechanical stemming: Faceting -> Facet, Cataloging -> Catalog, Carting -> Cart; Billing remains Billing. A redundant component-name bucket remains a Canon005 review concern, not a placement violation solely because it follows a role directly. Canon019 still prohibits competing architectural layers.

## Guardability
Independent path-only checks reject Operation/Operations directory tokens at any depth in selected production source file paths, even without subject vocabulary, and detect configured subject directory tokens in the first role position. PHP retains existing profile/Composer subject discovery and Entity checks. Python, TypeScript and JavaScript require their respective explicit production roots and declared subject_tokens or subject_prefix, without guessing vocabulary. Missing subject vocabulary skips only when no prohibited Operation/Operations path is found after successful source inventory; invalid, empty, overlapping, aliased or inaccessible scope fails. A path-only pass does not prove grouping is meaningful. Other rules are selected separately.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP source paths; Python, TypeScript and JavaScript files within their respective declared production roots"
  extraction: [relative_path, directory_tokens, component_subject_identity, first_semantic_role_token, prohibited_operation_directory_token, php_entity_depth_and_suffix, source_inventory_status]
  body_read: prohibited
  reasoning: candidates_only
  escalation: [subject_first_token, context_meaning_ambiguous, php_entity_mapping_candidate, source_scope_failure]
  executable_evidence: ["Gating independent PHP Canon004 findings", "Gating independent Python Canon004 findings", "Gating independent TypeScript Canon004 findings", "Gating independent JavaScript Canon004 findings"]
```

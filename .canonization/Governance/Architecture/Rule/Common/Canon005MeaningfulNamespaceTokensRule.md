# Canon005MeaningfulNamespaceTokensRule — Every Namespace Token Must Add Meaning

## Identity

Canon: `Canon005`
Independent Gating rules: `PHP/Canon005MeaningfulNamespaceTokensRule.php` (`canon.005.meaningful_namespace_tokens`), `Python/Canon005MeaningfulNamespaceTokensRule.php` (`canon.005.python.meaningful_namespace_tokens`), `TypeScript/Canon005MeaningfulNamespaceTokensRule.php` (`canon.005.typescript.meaningful_namespace_tokens`), `JavaScript/Canon005MeaningfulNamespaceTokensRule.php` (`canon.005.javascript.meaningful_namespace_tokens`).

## Requirement
Every directory/namespace token must identify a real technical role, stable context, coherent family, or meaningful specialization. The goal is not to flatten everything; remove meaningless depth and add meaningful depth where a stable distinction exists.

## Prohibited
Do not create ceremonial folders only for depth, semantic dumping buckets for unrelated concepts, redundant component-name directories, or single-file folders without an expected coherent family.

## Rationale
Namespaces are architecture. Every token should help an engineer predict responsibility.

## Good example
`Service/Category/...` and `Service/Billing/...` when the context distinguishes responsibilities. Operation/Operations directory tokens are prohibited by Canon004; no semantic exception. Do not insert any other intermediate token merely to reach a numeric depth.

`Service/Resolver/Ordering/...` when `Resolver` is a stable family and `Ordering` is a real specialization.

## Bad example
`Service/Domain/Application/Data/...` when those tokens do not distinguish responsibilities.

## Exceptions
A generic-looking token is not forbidden by spelling alone. `Value/` can be valid for a coherent transport/context value family distinct from `ValueObject/`.

## Guardability
Primarily semantic/advisory; automation may detect known dumping patterns, redundant tokens, or ceremonial single-file folders.

## Independent language evidence

Existing PHP enforcement is unchanged. Python, TypeScript and JavaScript independently scan directory tokens of their respective declared production source files. The same known ceremonial sequences (Service/Domain/Application/Data, Event/Domain, Service/Application/Data) are review candidates with the existing failed/warning-severity convention, matched case-insensitively on complete directory tokens, not substrings. Adjacent identical directory tokens are additional advisory candidates, not proof of redundant responsibility. A single-file folder, generic-looking name, or direct business context alone is not a finding. A repeated role in a terminal filename is not an adjacent directory repetition. Operation/Operations remains a separate unconditional Canon004 check.

No minimum depth or folder-count threshold is imposed. Invalid, overlapping, aliased, inaccessible or individually empty source roots fail at error severity. Source bodies are not read. NodeJS selects its actual source language. No check invokes another rule. The contour does not prove that every grouping is meaningful or assess empty directories.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP source contour; Python, TypeScript and JavaScript directory tokens of files in respective explicit production roots"
  extraction: [relative_path, namespace_tokens, sibling_counts, known_redundant_tokens, adjacent_directory_token_candidates, source_inventory_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [unknown_generic_token, single_file_folder_candidate, context_meaning_ambiguous, adjacent_repeated_directory, source_scope_failure]
  executable_evidence: ["Gating PHP Canon005 candidates", "Gating Python Canon005 path candidates", "Gating TypeScript Canon005 path candidates", "Gating JavaScript Canon005 path candidates"]
```

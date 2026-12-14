# Canon001TechnicalRoleFirstRule — Technical Role Comes First

## Identity

Canon: `Canon001`
Independent Gating rules: `PHP/Canon001TechnicalRoleFirstRule.php` (`canon.001.technical_role_first`), `Python/Canon001TechnicalRoleFirstRule.php` (`canon.001.python.technical_role_first`), `TypeScript/Canon001TechnicalRoleFirstRule.php` (`canon.001.typescript.technical_role_first`), `JavaScript/Canon001TechnicalRoleFirstRule.php` (`canon.001.javascript.technical_role_first`).

## Requirement
Inside `src/`, the first semantic directory must identify the technical role of the PHP type. Business context, family, specialization, or subject comes after that role. This rule defines only the first semantic token; subsequent subject placement remains constrained by Canon004. A meaningful business or component subject may follow the technical role directly. No intervening technical direction is mandatory. Canonical role roots include `Controller/`, `Service/`, `ServiceInterface/`, `Repository/`, `RepositoryInterface/`, `Entity/`, `DTO/`, `Form/`, `FormInterface/`, `Policy/`, `Builder/`, `BuilderInterface/`, `Responder/`, `Command/`, `Enum/`, `Event/`, `Snapshot/`, `Voter/`, `VoterInterface/`, `ValueObject/`, and other explicit technical-role roots such as `Accessor/`, `Cache/`, `Configurator/`, `Discovery/`, `Extractor/`, `Filter/`, `Formatter/`, `Generator/`, `Inspector/`, `Reader/`, `Renderer/`, `Scorer/`, `Stringifier/`, `Workflow/`, and `Writer/`. The list is not a closed catalog; an unknown root is an escalation candidate, not evidence by itself that the tree is business-subject-first.

## Python source topology

The same role-first invariant applies relative to each explicitly declared Python production package root (`component.python_source_roots`). For example, `src/app/service/order/submit.py` expresses a technical role before a business context. A role may also be a terminal module, for example `src/app/service.py`, where a separate directory would add no meaning. Package identity (`src/app`) is not a semantic role. Use singular snake_case role tokens and ordinary Python functions or classes; no artificial classes, PHP suffix conventions, or empty role directories are required.

Package-level `__init__.py`, `__main__.py` and `__version__.py` are recognized structural modules; this path-only rule does not attest their contents. An approved role as first token passes. A known role hidden after an unrecognized first token fails; a flat subject module or unknown first role without such evidence is a review candidate, not automatically a violation. Canon004 owns subsequent subject placement; Canon006 owns dominant responsibility; neither is invoked by this check. Invalid, overlapping, inaccessible, aliased or empty declared roots fail rather than reduce coverage.

## TypeScript and JavaScript source topology

Apply the role-first invariant independently relative to `component.typescript_source_roots` and `component.javascript_source_roots`. For example, `src/service/billing/calculate.ts` and `src/builder/builderInvoice.js` are role-first. A flat module with an explicit leading role token is also admissible; a subject-first name such as `invoiceBuilder.ts` is not. Root-level `index` and `main` modules are structural exceptions to this path-only contour; their contents are not attested. Known role directories use singular semantic names, with native casing and separators. The initial role vocabulary includes shared technical roles and explicit frontend roles (component, hook, view, layout, store, reducer, selector). A recognized role hidden after an unknown first directory or after context in a terminal module fails; unrecognized first tokens without such evidence warn. Unknown role roots remain review candidates. Canon004 and Canon006 remain independent. Invalid, overlapping, aliased, inaccessible or individually empty roots fail. No target source bodies are read.

## Prohibited
Do not use business-subject-first trees that hide the technical role behind an early context directory.

## Rationale
Symfony-oriented component trees must reveal what an object is before what business context it serves.

## Platform example
For repository/component `Cruding`, the configured subject token is `Crud`.

Canonical flat form, with the subject carried by the terminal class:
`src/Service/CrudApiCreateOperation.php`

Canonical grouped form when an explicit subject directory is genuinely useful:
`src/Service/Crud/CrudApiCreateOperation.php`

Here `Service` is the technical role, `Crud` is the optional component subject directory, and `CrudApiCreateOperation` is the terminal type. An `Operation/` or `Operations/` directory level is prohibited by Canon004 without exception.

## Bad examples
`src/Crud/Service/CrudApiCreateOperation.php` is subject-first.


The repository name `Cruding` is not itself a directory requirement. Repository/component identity, configured subject token, technical role, technical direction, and terminal type are distinct concepts.

## Exceptions
No general subject-first exception is accepted. Infrastructure exceptions must be explicitly documented elsewhere in the canon.

## Guardability
Hard for approved role roots; semantic where a repository introduces a legitimate new role root.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP src/ contour; all Python, TypeScript and JavaScript source paths below their respective declared production roots"
  extraction: [relative_path, first_semantic_directory, python_package_relative_path, python_first_role_token, later_known_role_token, python_inventory_status, js_ts_package_relative_paths, js_ts_role_tokens, js_ts_inventory_status]
  body_read: prohibited
  reasoning: candidates_only
  escalation: [unknown_role_root, framework_required_root_not_in_canon, python_unknown_or_flat_role, python_scope_failure, js_ts_unknown_role, js_ts_scope_failure]
  executable_evidence: ["Gating PHP Canon001 findings", "Gating Python Canon001 path findings", "Gating TypeScript Canon001 path findings", "Gating JavaScript Canon001 path findings"]
```

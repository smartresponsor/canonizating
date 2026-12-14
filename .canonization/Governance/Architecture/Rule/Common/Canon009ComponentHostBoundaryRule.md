# Canon009ComponentHostBoundaryRule — Standalone Component Does Not Depend on Host Implementation Classes

## Identity

Canon: `Canon009`
Independent Gating rules: `PHP/Canon009ComponentHostBoundaryRule.php` (`canon.009.component_host_boundary`), `Python/Canon009ComponentHostBoundaryRule.php` (`canon.009.python.component_host_boundary`), `TypeScript/Canon009ComponentHostBoundaryRule.php` (`canon.009.typescript.component_host_boundary`), `JavaScript/Canon009ComponentHostBoundaryRule.php` (`canon.009.javascript.component_host_boundary`).

## Requirement
A standalone component repository must remain independently installable from Host implementation details. The component may declare a public interface or extension point; the Host may implement and wire it through Symfony DI, but the component must not compile against private Host classes.

## Prohibited
Do not import Host-only implementation classes, inherit from Host private bases, use Host filesystem presence as an integration contract, or move component business capability into Host merely to satisfy coupling.

## Rationale
Host owns orchestration and integration implementations. Components own business capability and public contracts.

## Good example
The component defines `CartOfferProviderInterface`; Host supplies its implementation through DI.

## Bad example
A component class extends `App\\DataFixtures\\AbstractFakerFixture` when that base belongs only to Host.

## Exceptions
The Host repository itself is not subject to the standalone side of this boundary. Shared implementation must become a declared package rather than an implicit exception.

## Guardability
Hard plus semantic profile configuration identifying Host-owned namespaces.

## Independent language evidence

Existing PHP enforcement is unchanged. The Python, TypeScript and JavaScript rules are separately selected and consume the corresponding explicit production source roots and `component.python_host_modules`, `component.typescript_host_modules` or `component.javascript_host_modules` list of private Host module prefixes. Prefixes are case-sensitive and matched on complete module segments (dot for Python, slash for ECMAScript); e.g. host.private does not match host.private_public. A public shared package is not forbidden merely by its vendor or scope. Missing or empty Host vocabulary skips rather than attests autonomy; nonempty malformed vocabulary fails. Once configured, invalid, overlapping, inaccessible, aliased or individually empty source roots and parser failures fail closed.

Python absolute import and from-import names (including a named imported member qualified by its module) are hard evidence. Literal __import__ and importlib.import_module calls are review candidates because binding identity is not resolved. TS/JS static imports, re-exports, import-equals external references, import-type references and literal dynamic import() specifiers are hard evidence. Literal require() calls are review candidates without binding resolution. No target code or configuration is executed. Relative imports, aliases resolved through consumer config, computed module names, package manifest dependency closure, filesystem coupling and transitive calls remain outside this initial executable contour. NodeJS selects its actual source language. No rule invokes another rule.

## Evidence Contract
```yaml
evidence_contract:
  gating_profiles: [PHP, Python, TypeScript, JavaScript]
  coverage: "existing PHP namespace contour; Python absolute import AST and TS/JS literal module references in declared production roots"
  extraction: [imports, fully_qualified_names, extends_implements, host_namespace_profile, explicit_host_module_prefixes, ast_import_locations, source_inventory_and_parser_status]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [unknown_host_ownership, extension_point_ambiguity, indirect_cross_component_call_chain, dynamic_module_binding, unresolved_module_ownership, scope_or_parser_failure]
  executable_evidence: ["Gating PHP Canon009 findings", "Gating Python Canon009 import AST findings", "Gating TypeScript Canon009 import AST findings", "Gating JavaScript Canon009 import AST findings"]
```

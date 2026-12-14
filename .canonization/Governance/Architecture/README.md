# Platform Architecture Canon

This directory is the authoritative non-executable architecture canon for the multi-domain SaaS platform.

The platform baseline is Symfony 8 and PHP 8.4. `App\\` is the platform namespace root; canonical component code is scoped beneath it as `App\\<ComponentToken>\\...`, where `<ComponentToken>` is the component identity from the first token of `composer.json:name` (for example, `ordering/order` maps to `App\\Ordering\\...`). Bare `App\\...` component code is not the component identity model, except for framework bootstrap types explicitly exempted by the canon. Alternative domain namespace roots are not part of the canon. `src/Domain/` and Port/Adapter/Adaptor taxonomies are not default platform structures.

## Contents

- `Rule/Common/` — cross-stack platform architecture rules, with existing declared applicability preserved.
- `Rule/PHP/` — PHP/Symfony and current PHP-specific architecture rules.
- Discover normative rules by `CanonNNN` across the profile directories; there is exactly one normative document per identity. Profile placement is not automatic enablement. Existing executable coverage and rule-set selection remain authoritative. Additional admitted profile names are `Python`, `TypeScript`, `JavaScript`, and `NodeJS` (runtime overlay); they do not contain accepted rules until those rules are individually implemented and reviewed. Rust is deferred. No empty profile directories are required.
- `CANONICAL_RULES_JOURNAL.md` — evidence and decision history used while consolidating rules from component repositories.
- `GUARD_MATRIX.md` — mapping from normative rules to executable checks in Gating.

## Authority model

Canonization owns normative meaning. Gating owns executable enforcement. Canonization's local `.gate/` is a self-validation/distributed gate pack and is not a second source of normative architecture rules.

### Deterministic enforcement and semantic inspection

Owner decision (2026-12-13): Canonization owns all owner-authored platform-specific architecture requirements, including topology, naming, technical-role organization, component ownership, dependency restrictions and lifecycle constraints. Their normative force is independent of whether a deterministic acceptance criterion is currently implementable. Gating owns PASS/FAIL enforcement of applicable invariants. Inspecting owns semantic review, design quality, code smells, architectural leakage candidates, SOLID, maintainability, confidence and remediation. A heuristic is not elevated to a mandatory violation merely because a parser can detect it.

Non-applicability is a distinct technical state, not a PASS. Missing or invalid mandatory evidence for an applicable rule must fail rather than be hidden by SKIPPED or a warning. Operational/reporting metadata is distinct from the normative outcome. A confirmed applicable violation may not be downgraded or suppressed by reporting configuration; an actual normative exception must be explicitly defined by the owner contract and deterministically evaluated. Objective thresholds and required evidence remain gating concerns; subjective quality judgments belong to Inspecting.

Migration is staged. Existing semantic/advisory findings and their tests must remain preserved until independent destination analyzers are qualified. Mixed rules retain their deterministic predicates, and review-only branches move to Inspecting. Industry-only quality checks belong to Inspecting. Owner-authored normative rules must not be retired, weakened, replaced or reclassified as optional because a detector is heuristic. For an active owner rule without a qualified deterministic predicate, preserve the original identity, requirements, prohibitions and exceptions, declare explicit pending Gating coverage and link independent inspection evidence. Any actual change to normative policy requires a separate owner decision. This decision sets the target boundary; existing executor behavior is not claimed to have completed cutover. Do not admit additional advisory rules to Gating during migration. Inspecting does not invoke Gating executors or depend on Gating at runtime to generate its findings.

Track: smartresponsor/canonizating#9, smartresponsor/gating#26, smartresponsor/inspecting#26. The implementation inventory is maintained in Gating's `docs/canon-inspection-migration-inventory.md`.


Agent-facing summaries such as root `AGENTS.md` may project the canon for a specific tool or workflow, but must not become an independent competing source of truth.

## Rule identity and mirror contract

Every accepted architecture rule uses a stable `CanonNNN` identity. The semantic name follows that identity and the technical role `Rule` is the final token.

```text
Canonization: Canon003DtoIsExplicitRule.md
Gating:       Canon003DtoIsExplicitRule.php
```

The shared foreign key is `Canon003`; the mirrored semantic name makes human navigation immediate. File paths and repository-relative links are not part of the cross-repository identity contract.

## Cross-language architecture expansion

The following crosswalk is a development guide to existing normative rules, not an independent canon or an activation of additional language checks. Existing requirements remain authoritative except where explicitly revised in the normative rules and decision journal. Each extension must establish which part is language-independent, which part is stack-specific, and which parser or native tool can supply reliable evidence. Reuse an existing identity where normative meaning is shared; introduce a new ID only for a distinct invariant. A shared normative rule may live in Common while its independent executable rules live under their own stack directories in Gating. Declare those stack names in its Evidence Contract as `gating_profiles`. Every stack rule has its own registered ID, selection, execution, result and tests; no stack rule calls another and no composite Common executor dispatches language checks. Existing rule IDs remain stable when applicable.

| Architectural concern | Existing Canon anchors | Extension direction |
| --- | --- | --- |
| Visible technical responsibility | Canon001, Canon004, Canon006, Canon020 | Role-first source organization and explicit Python/TS/JS module role tokens before context, with language-native casing; optional meaningful context immediately after role, no Operation/Operations directory levels, mandatory intermediate direction, artificial classes or empty role directories. |
| Explicit boundary contracts | Canon003, Canon012 | Explicit typed internal contracts; semantic evidence belongs to Inspecting when deterministic enforcement is pending. |
| Independent component ownership | Canon009, Canon015, Canon019, Canon021 | Explicit dependencies, no shadow runtime tree or competing layer taxonomy, and exclusive generic CRUD ownership by Cruding. |
| Failure and workflow responsibility | Canon011, Canon014, Canon016 | Observable mandatory failures, typed subordinate responsibilities and explicit compatibility lifecycle. |
| Persistence and effects | Canon049, Canon050, Canon051 | Keep persistence and state models separate from orchestration; make effectful dependencies explicit. |
| Documentation and migration | Canon010, Canon017, Canon036, Canon055, Canon069 | Preserve shared governance and existing scope; extend evidence only where the target language requires it. |

The PHP/Symfony role vocabulary remains authoritative for PHP. Python modules and TypeScript/JavaScript files may express corresponding roles through functions or types without copying PHP naming mechanically. Server, Facade and Consumer are component responsibilities, not new mandatory source-directory layers. A server owns its functional capability, a facade exposes or delegates a declared capability, and a consumer orchestrates its use; the actual boundary and permitted dependencies must be established from component contracts rather than inferred from its name alone. NodeJS-specific lifecycle checks are an overlay for JavaScript or TypeScript, not a replacement for either language profile.

Profile admission is structural only: exactly one normative document per Canon ID, an exact-basename executable rule in every explicitly declared Gating profile (otherwise in the normative document profile), except for explicitly pending deterministic coverage with independent inspection evidence, and no unknown or undeclared profiles or mixed legacy flat/profiled inventories. Existing Common and PHP inventories remain required; optional profiles need not exist until they own rules. Rule-set selection and evidence contracts determine enforcement; an admitted directory name by itself is not a quality claim.

## Canon admission boundary

Canonization does not duplicate stable commodity checks already owned by standard ecosystem tooling. Formatting/style belongs to tools such as PHP-CS-Fixer or PHPCS; analyzable type/code defects belong to PHPStan/Rector-class tooling. A platform Canon rule is justified when it defines platform-specific architecture, topology, ownership, lifecycle, or semantic behavior that ordinary tooling cannot determine from language syntax/types alone.

## Evidence and read contour contract

Every Canon rule carries an inline `Evidence Contract`. It is normative execution guidance for repository-reading automation and is part of the rule rather than a second registry.

The contract separates concerns that must not be conflated:

- **coverage** — the complete repository population that must be checked so the rule cannot become false-green;
- **extraction** — the minimum facts that may be deterministically extracted from that population;
- **body_read** — whether full artifact bodies may be exposed to semantic agent/LLM reading (`prohibited`, `candidates_only`, or a rule-specific targeted condition); deterministic parsers may still read bytes needed to extract the explicitly declared facts;
- **reasoning** — whether semantic agent/LLM reasoning is permitted (`none` or `candidates_only` unless the rule explicitly says otherwise);
- **escalation** — concrete evidence that invalidates the cheap contour and permits broader reading;
- **executable_evidence** — deterministic gate/tool output that should replace semantic reasoning when available.

Full coverage does not imply full semantic reading. Repository-wide deterministic traversal is valid when the rule needs complete population coverage, but automation must extract only the fields named by the rule and must not broaden the read contour merely "just in case".

`body_read: prohibited` is a hard prohibition for ordinary evaluation of that rule. `body_read: candidates_only` permits reading only artifacts surfaced by the extraction/gate stage. Semantic reasoning must not be performed when `reasoning: none`.

Automation may broaden beyond the declared contour only after observing a rule-specific escalation condition. Parse failure, ambiguous ownership, unknown extension points, custom source roots/bootstrap, cross-component call-chain dependence, or another explicit escalation signal may justify broader reading; repository familiarity or uncertainty alone does not.

When executable evidence is declared, applicability must be established cheaply first, then the executable evidence should be run. Semantic inspection follows only when that evidence fails, is unavailable, or is explicitly classified as ambiguous by the rule.


## Owner rule preservation and pending deterministic coverage

The owner decision supersedes retirement of Canon012, Canon014, Canon015 and Canon016. All four are restored to the active Rule inventory with their original Requirement, Prohibited, Rationale and Exceptions sections unchanged. Only their advisory executors moved to Inspecting. Existing Canon021 and all other normative requirements remain unchanged.

For these rules the Evidence Contract explicitly declares `gating_coverage: pending` and a nonempty `inspection_analyzers` list. This is an automation coverage gap, not a waiver, not a SKIPPED compliance result and not a PASS. The structural mirror reports pending IDs separately from executable mirrors; it does not verify analyzer implementation or certify target conformity. Ordinary mirror requirements remain unchanged for all other rules. Admission of any additional pending mapping requires owner-reviewed evidence and must not be inferred from a missing executor.

Industry-standard SOLID, cohesion/coupling, generic design-pattern quality and complexity measurements belong in Inspecting. Platform-specific architecture policies remain in Canonization. No wholesale removal of owner rules or promotion of heuristics to hard failures.

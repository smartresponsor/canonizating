> Historical migration record. The retirement of the normative rule was superseded by the owner clarification; the active original identity is restored in Rule/PHP/Canon014ExecutableResponsibilityRule.md. Only the advisory executor was transferred.

# Retired Canon014 — historical architecture guidance

Retired from the active normative inventory after independent Inspecting parity qualification. This identity is reserved and must not be reused. The executable size heuristic is now owned by Inspecting, analyzer `php-executable-responsibility`, finding `architecture.executable-responsibility-size`. Inspecting PR #27, merged c024b4e50928cfce4418dc2e0346479017ac44ed. Size is not a deterministic architecture violation. The following original rule is retained verbatim for provenance only.

---

# Canon014ExecutableResponsibilityRule — Executable Objects Orchestrate Instead of Accumulating Roles

## Identity

Canon: `Canon014`
Gating mirror: `Canon014ExecutableResponsibilityRule.php`

## Requirement
Commands, runners, handlers, invokers, and similar executable entry objects may orchestrate a workflow, but stable subordinate technical responsibilities must be delegated to typed collaborators.

## Prohibited
Do not let one executable object simultaneously own unrelated parsing, persistence, validation, policy, report formatting, transport, retry, and filesystem implementation merely because it is the entry point.

## Rationale
Orchestration is a legitimate responsibility. Accumulating unrelated implementation roles creates a procedural monolith and defeats the role-first architecture.

## Exceptions
Small cohesive executable objects may directly perform trivial local transformations when extracting a collaborator would add no stable responsibility or reusable concept.

## Guardability
Semantic. Gating may flag unusually large executable objects or excessive collaborator/implementation breadth for review but cannot prove responsibility boundaries from size alone.

## Evidence Contract
```yaml
evidence_contract:
  coverage: "command, handler, runner, invoker, and executable-entry PHP declarations"
  extraction: [relative_path, declaration_name, method_count, size_metrics, collaborator_types, responsibility_markers]
  body_read: candidates_only
  reasoning: candidates_only
  escalation: [size_or_breadth_outlier, multiple_stable_responsibility_markers]
  executable_evidence: ["Gating Canon014 candidates"]
```

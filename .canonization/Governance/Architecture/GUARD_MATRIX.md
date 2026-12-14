# Architecture Guard Matrix

This matrix describes enforcement opportunities. It does not define normative meaning; the corresponding `Rule/<profile>/` file does.

Repository-reading automation must also use the inline `## Evidence Contract` in that same `Rule/` file. The matrix intentionally does not duplicate coverage, extraction, body-read, reasoning, escalation, or executable-evidence contours; `CanonNNN` is the join key between Gating output and the normative rule-level contract.

| Canon | Gating mirror | Guardability | Current status |
| --- | --- | --- | --- |
| Canon000 | `Canon000ComponentPrefixRule.php` | semantic + partial hard | implemented; profile-gated by `subject_prefix` |
| Canon001 | `PHP/Canon001TechnicalRoleFirstRule.php`, `Python/Canon001TechnicalRoleFirstRule.php`, `TypeScript/Canon001TechnicalRoleFirstRule.php`, `JavaScript/Canon001TechnicalRoleFirstRule.php` | hard + semantic | independent checks; PHP/Python unchanged; TS/JS path-only role-first validation |
| Canon002 | `Canon002InterfaceTreeMirrorsImplementationRule.php` | hard | implemented for typed mirror roots |
| Canon003 | `Canon003DtoIsExplicitRule.php` | hard | implemented |
| Canon004 | `PHP/Canon004SubjectFolderPlacementRule.php`, `Python/Canon004SubjectFolderPlacementRule.php`, `TypeScript/Canon004SubjectFolderPlacementRule.php`, `JavaScript/Canon004SubjectFolderPlacementRule.php` | hard + semantic | independent subject-first and unconditional Operation/Operations directory rejection; direct meaningful context allowed; PHP Entity constraints retained |
| Canon005 | `PHP/Canon005MeaningfulNamespaceTokensRule.php`, `Python/Canon005MeaningfulNamespaceTokensRule.php`, `TypeScript/Canon005MeaningfulNamespaceTokensRule.php`, `JavaScript/Canon005MeaningfulNamespaceTokensRule.php` | semantic/advisory | independent checks; PHP unchanged; known ceremonial sequences and adjacent repeated directory candidates for other stacks |
| Canon006 | `PHP/Canon006OneDominantTechnicalRoleRule.php`, `Python/Canon006OneDominantTechnicalRoleRule.php`, `TypeScript/Canon006OneDominantTechnicalRoleRule.php`, `JavaScript/Canon006OneDominantTechnicalRoleRule.php` | semantic + hard suffix cases | PHP unchanged; Python AST/name evidence; TS/JS module-name and top-level class AST evidence; explicit module roles must precede context |
| Canon007 | `Canon007Psr4IdentityRule.php` | hard | implemented |
| Canon008 | `Canon008ComposerDependencyIntegrityRule.php` | hard | implemented; profile-gated by `namespace_packages` |
| Canon009 | `PHP/Canon009ComponentHostBoundaryRule.php`, `Python/Canon009ComponentHostBoundaryRule.php`, `TypeScript/Canon009ComponentHostBoundaryRule.php`, `JavaScript/Canon009ComponentHostBoundaryRule.php` | hard + semantic | independent checks; PHP unchanged; explicit private host module prefixes and AST import evidence |
| Canon010 | `Canon010ArchitectureMigrationCompletenessRule.php` | composite | implemented; profile-gated by `forbidden_legacy_tokens` |
| Canon011 | `PHP/Canon011NoSilentFailureRule.php`, `Python/Canon011NoSilentFailureRule.php`, `TypeScript/Canon011NoSilentFailureRule.php`, `JavaScript/Canon011NoSilentFailureRule.php` | hard + semantic | independent PHP/Python/TS/JS; inert catches fail, empty fallback candidates warn; incomplete AST evidence fails |
| Canon012 | Pending deterministic coverage; Inspecting: `php-typed-boundary`, `python-typed-boundary`, `typescript-typed-boundary`, `javascript-typed-boundary` | owner norm; semantic evidence | Active normative requirement; inspection is not a compliance verdict. |
| Canon013 | `Canon013NoPlaceholderProductionLogicRule.php` | hard + semantic | implemented; explicit placeholders fail, TODO/FIXME comments review |
| Canon014 | Pending deterministic coverage; Inspecting: `php-executable-responsibility` | owner norm; semantic evidence | Active normative requirement; inspection is not a compliance verdict. |
| Canon015 | Pending deterministic coverage; Inspecting: `php-tooling`, `python-tooling`, `typescript-tooling`, `javascript-tooling` | owner norm; semantic evidence | Active normative requirement; inspection is not a compliance verdict. |
| Canon016 | Pending deterministic coverage; Inspecting: `php-compatibility-lifecycle` | owner norm; semantic evidence | Active normative requirement; inspection is not a compliance verdict. |
| Canon017 | `Canon017DocumentationMatchesRuntimeRule.php` | composite | implemented; profile-gated by `stale_documentation_tokens` |
| Canon018 | `Canon018ComposerIdentityMappingRule.php` | hard | implemented; derives namespace and subject identity from `composer.json:name` |
| Canon019 | `PHP/Canon019NoAlternativeLayerTaxonomyRule.php`, `Python/Canon019NoAlternativeLayerTaxonomyRule.php`, `TypeScript/Canon019NoAlternativeLayerTaxonomyRule.php`, `JavaScript/Canon019NoAlternativeLayerTaxonomyRule.php` | hard + semantic | independent checks; PHP/Python unchanged; TS/JS forbidden root directories including empty |
| Canon020 | `Canon020TypedSymfonyRoleRootRule.php` | hard + semantic | implemented for known generic responsibility roots |
| Canon021 | `Canon021CrudingOwnsGenericCrudRule.php` | semantic + hard candidates | implemented; EasyAdmin CRUD explicitly exempt |
| Canon022 | `Canon022StandaloneApplicationDependencyBaselineRule.php` | hard | implemented; standalone detected by Symfony boot surfaces |
| Canon023 | `Canon023DevelopmentComposerSymlinkRule.php` | hard | implemented; local sibling `path` repositories require `symlink: true` |
| Canon024 | `Canon024ProductionComposerBundleRule.php` | hard | implemented; requires `composer.prod.json` for canonical App components and forbids path/symlink repos |
| Canon025 | `Canon025ComponentDualRuntimeModeRule.php` | hard | implemented; verifies standalone boot surfaces plus bundle class |
| Canon026 | `Canon026PlatformVersionBaselineRule.php` | hard | implemented; PHP 8.4+ and Symfony 8.1+ within Symfony 8.x |
| Canon027 | `Canon027DatabaseEngineBaselineRule.php` | hard + contextual | implemented; rejects known non-canonical Doctrine relational drivers |
| Canon028 | `Canon028DualDoctrineConnectionRule.php` | hard + semantic | implemented; checks `data`/PostgreSQL and `infra`/SQLite roles when persistence is present |
| Canon029 | `Canon029MandatoryPhpQualityToolingRule.php` | hard local + orchestration external | local Gating requires PHP-CS-Fixer + PHPStan dependencies/config/scripts; autonomous RC/nightly verification additionally consumes external Inspecting evidence without making Inspecting a consumer dependency |
| Canon030 | `Canon030DoctrineSchemaParityRule.php` | hard + runtime | implemented; requires an executable Doctrine schema-parity contract for ORM+migrations repositories |
| Canon031 | `Canon031PhpDocCoverageRule.php` | warning | meaningful class + contract-method PHPDoc coverage >=70%; private helpers, magic methods, constructors/destructors, and conventional accessors excluded and reported separately |
| Canon032 | `Canon032BundleRegistrationRule.php` | hard | implemented; requires reusable component bundle registration in standalone mode |
| Canon033 | `Canon033ComposerManifestIdentityParityRule.php` | hard | implemented; compares development/production Composer identity without requiring identical dependencies |
| Canon034 | `Canon034GitignoreBaselineRule.php` | hard + warning | implemented; missing `.gitignore` fails and incomplete ignore categories warn |
| Canon035 | `Canon035SymfonyContainerReuseRule.php` | hard + warning | implemented; blocks request-time container invalidation and reviews custom container identity |
| Canon036 | `Canon036DocumentationProducerOwnershipRule.php` | hard + semantic | implemented; blocks component-owned root Antora site descriptors while leaving narrative duplication to semantic review |
| Canon037 | `Canon037GeneratedReferenceArtifactRule.php` | hard | implemented; blocks tracked `config/reference.php` generated source artifacts |
| Canon038 | `Canon038ConfigYamlSubjectPrefixRule.php` | hard + semantic exception | implemented; namespaces component-owned YAML filenames while exempting framework/vendor bootstrap conventions |
| Canon039 | `Canon039PhpTestToolingRule.php` | hard | PHPUnit dependency/config/source/branch/persistent text-summary execution contract |
| Canon040 | `Canon040PhpTestCoverageRule.php` | runtime + warning | line >=80%, method >=80%, branch >=70%; HIGH_TEST_DEBT below 50/50/40 |
| Canon041 | `Canon041BehavioralUiTestToolingRule.php` | hard | Symfony Test Pack + Panther + Playwright dependencies/config/execution contract |
| Canon042 | `Canon042BehavioralUiCoverageRule.php` | runtime + warning | schema-v2 repository-script provenance + explicit eligible/covered inventories; functional >=80%, behavioral >=80%, UI >=70%, critical =100%; legacy counter-only evidence is unverifiable |
| Canon043 | `Canon043DevelopmentComposerDependencyVersionRule.php` | hard | local sibling Composer path dependencies must use exact `dev-master` constraints and path-version identity |
| Canon044 | `Canon044ObjectingSystemFieldNamingRule.php` | hard | Objecting system fields use entity-native Doctrine field/column names without `object` or `objecting` ownership prefixes |
| Canon045 | `Canon045DevelopmentComposerRepositoryClosureRule.php` | hard | root development Composer manifest must expose the complete reachable local first-party path-repository closure |
| Canon046 | `Canon046VendorIdentityRule.php` | hard + semantic | active platform identity uses `VendorEntity.id`, `vendorId`, and `vendor_id`; tenant identity aliases are non-canonical |
| Canon047 | `Canon047RepositoryOwnsDoctrineManagerRule.php` | hard | direct Doctrine manager infrastructure is repository-owned |
| Canon048 | `Canon048EntityDoesNotCrossAsyncBoundaryRule.php` | hard | project Entity types do not cross asynchronous Message transport boundaries; Symfony Console Command is not transport |
| Canon049 | `Canon049EntityHasNoOrchestrationDependencyRule.php` | hard | Entity classes do not depend on orchestration/runtime side-effect roles |
| Canon050 | `Canon050NoRuntimeContainerAccessRule.php` | hard | runtime container/service-locator access is restricted to bootstrap integration |
| Canon051 | `Canon051RepositoryHasNoOrchestrationDependencyRule.php` | hard | Repository classes do not depend on application orchestration roles |
| Canon052 | `Canon052GatingIntegrationRule.php` | hard | canonical consumers install Gating, symlink it in development, package it in production metadata, and include it in aggregate quality verification |
| Canon053 | `Canon053SiblingComposerSymlinkIsolationRule.php` | hard | `smartresponsing/app` composition host is exempt; all other components may expose only Gating, Cruding, Viewing, Interfacing, Collectioning, Objecting, Tabling, Runtime, Indexing, Discovering, Administering, Accessing, and Configuring as symlinked sibling Composer path repositories |
| Canon054 | `Canon054DoctrinePhysicalIdentifierNamingRule.php` | hard | Doctrine physical identifiers use lower_snake_case; standalone ORM uses underscore_number_aware; legacy `sr_` table names are prohibited |
| Canon055 | `Canon055PlatformIdentityTerminologyRule.php` | composite | consumer aliases cannot name the platform/shared ecosystem; explicit consumer/domain references and machine identifiers are exempt |
| Canon056 | `Canon056ExternalApiOpenApiParityRule.php` | hard + contextual | external Symfony API paths and canonical OpenAPI paths must mirror bidirectionally; method parity is owned by Canon063 |
| Canon057 | `Canon057ExternalApiVersionPrefixRule.php` | hard + contextual | versioned external API routes place `vN` immediately after `/api`; grammar-backed routes strip `/api/vN` before grammar resolution |
| Canon058 | `Canon058CanonicalOpenApiSourceRule.php` | hard + contextual | canonical OpenAPI source must live under `config/openapi/` and use Canon038 subject-prefixed YAML filename |
| Canon059 | `Canon059OpenApiParityCanonicalSourceRule.php` | hard + contextual | external API/OpenAPI parity must consume only the Canon058-compatible canonical OpenAPI source |
| Canon060 | `Canon060OpenApiVersionPrefixRule.php` | hard + contextual | versioned OpenAPI paths place `vN` immediately after `/api` |
| Canon061 | `Canon061OpenApiNelmioProducerDependencyRule.php` | hard + contextual | repositories that own OpenAPI sources/config declare direct `nelmio/api-doc-bundle` runtime dependency |
| Canon062 | `Canon062OpenApiProfileCanonicalPathAliasRule.php` | hard + warning + contextual | OpenAPI profile path aliases must not drift; `canonical_openapi_path` is the preferred declaration key |
| Canon063 | `Canon063ExternalApiMethodParityRule.php` | hard + contextual | declared runtime `METHOD + path` operations and canonical OpenAPI operations must mirror bidirectionally |
| Canon064 | `Canon064FailureContractOwnershipRule.php` | hard + semantic | Failing owns generic failure mechanism; consumers own concrete failure vocabulary and operation membership |
| Canon065 | `Canon065NoFrameworkFailureReimplementationRule.php` | hard + semantic | Failing may integrate Symfony/RFC 9457 but must not replace framework exception, HTTP, response, routing, security, or error-protocol machinery |
| Canon066 | `Canon066FailureDeclarationInventoryRule.php` | hard + contextual | explicit consumer failure declarations and operation membership produce deterministic METHOD + path + failure code + HTTP status evidence without control-flow guessing |
| Canon067 | `Canon067RepositoryRootEntityRule.php` | hard + contextual | canonical Symfony component repositories own a Composer-subject root Entity; Interfacing, Viewing, and Gating are explicitly exempt |
| Canon068 | `Canon068LocalRuntimeEndpointTopologyRule.php` | hard repository + runtime orchestration | Windows/Ubuntu share App `127.0.0.1:8000`, Mobile Edge `127.0.0.1:8080`, OAuth/public tunnel `3333`, local Codex bearer `3334`, primary CDP `9223`, reserved standby CDP `9222`; substitutions/collisions are non-canonical |
| Canon069 | `Canon069MergedMasterBranchIntegrityRule.php` | hard Git ancestry + orchestration freshness | unmerged local/fetched remote commits block GREEN; final certification requires fresh remotes, clean master and quality checks |

## Classification

- **hard** — deterministic failure can be expressed without architectural interpretation.
- **semantic** — automation can identify suspicious cases, but architectural intent must be interpreted.
- **advisory** — primarily a review rule; automation may provide hints only.

## Coverage debt

Canon012, Canon014, Canon015 and Canon016 are active owner rules with pending deterministic Gating coverage. Their independent Inspecting analyzers preserve advisory evidence. The structural mirror validates this explicit mapping; it does not certify conformity or imply these rules are optional. Canon021 is unchanged.

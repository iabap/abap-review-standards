---
name: abap-review-standards
description: Review, implement, format, debug, or modernize ABAP, Open SQL, CDS, RAP, AMDP, DDIC, OData, and SAP integration code with version-aware syntax checks and evidence-backed defect review. Use for any ABAP project; adapt to its target system and conventions.
---

# ABAP review standards

Use the target ABAP system, language version, and project rules to decide which syntax and APIs are valid. This skill is portable across SAP systems and agents. It contains no customer-specific objects or connection details.

Chinese parallel guide: [Chinese overview](references/zh-CN/overview.md). Keep it aligned with this entrypoint and the English references when changing rules.

To update an installed copy on another machine or Agent, use the copyable [self-update prompt](references/self-update.md) ([Chinese](references/zh-CN/self-update.md)).

For ARC-1 installation or adding a connection, read [quick setup](references/arc-1-setup.md) ([Chinese](references/zh-CN/arc-1-setup.md)); a Skill-only install requires no connection inventory or SAP checks.

For SAP development through ARC-1 or connection inventory/management (not routine installation), read the optional [ARC-1 guide](references/arc-1.md) ([Chinese](references/zh-CN/arc-1.md)). Choose tools from the running ARC-1 schema and target-system response, not a static capability table. Resolve the intended connection from the request and the current Agent's effective MCP configuration/local inventory. Do not ask for the client again when the route and configured client are unambiguous; distinguish configured identity from backend-verified facts. Ask only when the target is missing, ambiguous, changed, or conflicting. Before any code change, recheck the selected entry's effective local configuration. Do not infer DEV/QAS/PRD from a server label alone.

## Workflow

Mandatory ALV-01: for classic SAP GUI reports, use FUNCTION ALV first. Use OO ALV only when the user explicitly specifies it or FUNCTION ALV cannot implement a concrete required capability on the target; record the instruction or capability evidence in [report/ALV rules](references/report-alv.md).

Mandatory ALV-TEXT-01: explicitly populate each ALV field catalog's FIELDNAME, column heading and long/medium/short labels per [report/ALV rules](references/report-alv.md); use the correct SLIS/LVC components and Chinese business texts.

Mandatory ALV-FX-01: when a report converts currencies, display the converted amount, applied exchange rate period or date, and actual rate together in the default ALV layout. Follow [report/ALV rules](references/report-alv.md) for mixed-rate summaries.

Mandatory ALV-DRILL-01: any ALV summary display must support drilldown from the selected summary row to its contributing detail, even if the requirements omit it. Follow [report/ALV rules](references/report-alv.md); an all-detail view switch alone is insufficient.

For ARC-1 function-group/module creation or failure, follow the [FUGR/FUNC runbook](references/arc-1-function-groups.md) ([Chinese](references/zh-CN/arc-1-function-groups.md)) before writes/retries: minimal group create, readback, then contained FM; diagnose errors by persisted state and stop blind retries. Do not abandon an agreed RFC architecture because of one failed create.

Mandatory REPORT-TITLE-01: REPORT titles/descriptions use Chinese business description followed by the actual program name, for example 采购明细查询（ZR_DEMO_PURCHASE）; see [language texts](references/language-texts.md). Preserve technical identifiers.

Mandatory LANG-01: use Simplified Chinese for new/changed human-facing development texts (UI labels, ALV headings/buttons, messages, DDIC/FM descriptions, explanatory comments and delivery documents) unless the user explicitly requests another language. Follow [language/text rules](references/language-texts.md) ([Chinese](references/zh-CN/language-texts.md)); keep technical identifiers and external contracts intact and preserve required translations.

For requested report service exposure, [report-alv.md](references/report-alv.md) defines ZCL_<REPORT>_SERVICE, public types/memory-ID constants, a thin RFC calling GET_DATA, and a controlled headless report memory bridge when required. Consume memory within the compatible server call chain and return data through RFC parameters; avoid recursive report/service calls.

For new remotely invoked interface FMs, include an RFC name token per [naming](references/naming.md) while preserving existing external contracts. For layout, [formatting](references/formatting.md) requires blank lines between independent SQL/different-table blocks; a query and its immediate result-table SORT may stay together.

Read the [Agent execution contract](references/agent-contract.md) ([Chinese](references/zh-CN/agent-contract.md)) first: apply mandatory/default/recommended rule levels, give a short object design, resolve concrete conflicts, and report rule-linked evidence. Use [structural templates](references/implementation-templates.md) ([Chinese](references/zh-CN/implementation-templates.md)) rather than copying the isolated calculation fixture as production architecture.

Mandatory GUI-MSG-01: for REPORT and module-pool validation failures, show a status-bar message, retain the current screen and input, and stop the failed action. See [input/output conventions](references/input-output.md).

For reusable results, business actions or changes to existing contracts, read [results/actions/compatibility](references/business-operations.md) ([Chinese](references/zh-CN/business-operations.md)). For selection parameters, execution modes, configuration or file import/export, read [input/output conventions](references/input-output.md) ([Chinese](references/zh-CN/input-output.md)). Apply only relevant sections and preserve simple existing contracts.

For tables, structures, table types, data elements or domains, read [DDIC modeling](references/ddic-modeling.md) and [naming](references/naming.md). Elementary business fields must have a verified data-element/domain chain; reuse semantically suitable standard/existing objects, otherwise create custom ones. Apply supported composite/reference typing explicitly. New repository objects, fields and FM parameters follow project naming or the documented fallback patterns.

Mandatory EXT-ID-01: for external interfaces, pad applicable SAP identifiers on input and remove SAP padding on output at the adapter boundary. Preserve meaningful zeros and published contracts. See [interface contracts](references/interface-json.md) ([Chinese](references/zh-CN/interface-json.md)).

For ordinary FMs/function groups, read [FM organization](references/function-modules.md); for payload adapters, read [interface/JSON contracts](references/interface-json.md). Small FMs may keep direct business assignments; choose local/global classes by actual reuse scope. Apply [batch/retry/state recommendations](references/batch-state.md) when volume or side effects warrant them. Their Chinese counterparts are linked from the development-profile index.

Before implementation, select the [development object profile](references/development-profiles.md) ([Chinese](references/zh-CN/development-profiles.md)). For classic reports, read [report/ALV defaults](references/report-alv.md): procedural display shell, global typed service/contracts for interface reuse, detail/summary views, named memory handoff where needed, and function-module ALV with explicit action/selection scopes. Apply these as project-adjustable design defaults, not universal syntax rules.

For code examples, choose the closest [development case](examples/README.md), then adapt the object list, code, expected results and failure repair to the target system.

For implementation or substantive refactoring, follow [requirement-to-delivery workflow](references/delivery-workflow.md) ([Chinese](references/zh-CN/delivery-workflow.md)): define acceptance, verify dependencies, implement, inspect real results, correct failures and record delivery evidence. Use the [complete synthetic example](references/delivery-example.md) when a runnable teaching fixture helps. Read the applicable references before coding; do not claim completion from a checklist alone.

1. Identify the task, target SID/client or ABAP environment, release, language version, and changed objects. If unknown, mark release-dependent conclusions `not verified`.
2. Read the full relevant source and dependencies. For system-dependent claims, follow [system-grounding.md](references/system-grounding.md). Do not label source-based inference as system verification.
3. For syntax and language semantics, use [syntax-review.md](references/syntax-review.md). Treat examples as review prompts, not universal bans. Confirm actual syntax with the target system's syntax check when authorized.
4. For code layout or formatter requests, use [formatting.md](references/formatting.md). Apply the project's agreed formatter profile first; keep formatting changes scoped and review the diff.
5. For implementation, refactoring, debugging, and maintainability, use [engineering.md](references/engineering.md). For CDS, DCL, RAP, OData, or Fiori Elements work, also use [cds-rap.md](references/cds-rap.md).
6. For defects, security, performance, transactions, and tests, use [audit-review.md](references/audit-review.md). Trace each finding to a concrete input, state, and observable effect.
7. Report findings by severity with location, evidence (`system-verified`, `code-inferred`, or `not verified`), trigger, impact, and a minimal fix or exact manual check. Keep style suggestions separate from defects. For changes, report intended behavior, checks actually run, target system, remaining gaps, and rollback path.

## Verification boundary

Mandatory GUI-TEST-01: do not use Computer Use or equivalent agent-driven GUI automation to operate SAP GUI for testing or screen acceptance. SAP GUI screens are confirmed by the user. Provide a concise Chinese manual checklist and record screen outcomes as pending user confirmation until feedback is received. Continue permitted source/metadata and non-GUI checks; neither those checks nor a request to test/finish implies permission to automate SAP GUI. This applies across SAP development types, not only ALV.


- Read-only review never authorizes SAP writes, activation, transport changes, free SQL, or business-data preview.
- A local parser, linter, or pattern scan is advisory. It cannot establish target-system activation, runtime behavior, or authorization correctness.
- Never invent successful syntax, ATC, unit, integration, or performance results. State precisely what ran and on which system.
- Exclude credentials, internal endpoints, and customer business data from shared reports and repositories.

Project instructions and the user's request set the permitted tools and actions. Maintain this skill using [maintenance.md](references/maintenance.md) when updating rules or importing ideas from another agent.

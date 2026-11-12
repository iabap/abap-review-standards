# Applying the standards as an Agent

Read this contract for implementation and substantive changes. Apply the relevant object profile before writing code. A short fix needs a short record, not a ceremony.

## Rule levels and conflicts

- Mandatory (M): preserve until the user explicitly changes the applicable requirement. A model's preferred style is not an exception.
- Default (D): apply automatically when applicable. Follow an established project convention when compatible; state a material departure and why.
- Recommendation (R): use when its risk/volume benefit is real. Do not create a framework merely to satisfy an optional recommendation.

The current user's explicit instructions determine scope and can change prior conventions. Do not silently resolve a conflict between an adopted mandatory requirement and an existing project constraint. Identify that specific conflict and seek a decision before the dependent change; continue independent work. Existing project conventions take priority over fallback names and default style, but do not grant permission to weaken an explicit requirement. Authorization requirements for system writes, activation and transports remain applicable. Already agreed decisions should not be repeatedly requested.

## Stable rule register

| ID | Level | Application and evidence |
| --- | --- | --- |
| CORE-01 | M | Identify object type and read its applicable profile. Give a concise object/responsibility map before implementation; a few lines suffice. |
| GUI-MSG-01 | M | For REPORT and module-pool validation failures, show a status-bar message, keep the current screen and input, and stop the failed action. See input-output.md. |
| GUI-TEST-01 | M | No Computer Use or equivalent agent-driven SAP GUI test/screen automation. Users confirm screens; provide a Chinese checklist and mark UI outcomes pending until confirmed. Continue only permitted non-GUI checks. |
| CORE-02 | M | Respect target, authorization, baseline and package/transport gates in system-grounding.md and arc-1.md where applicable. |
| LANG-01 | M | language-texts.md: Simplified Chinese human-facing texts/comments/descriptions and delivery documents unless explicitly overridden; preserve technical contracts and required translations. |
| REPORT-TITLE-01 | M | REPORT title/description: Chinese business description followed by actual program name; apply to report-owned visible titles and check length/display. |
| DDIC-01 | M | Elementary business fields follow the element/domain chain in ddic-modeling.md; structural/reference exceptions must be explicit. |
| RESULT-01 | M | No failure disguised as empty success, stale payload or fabricated completion. Apply business-operations.md and delivery-workflow.md. |
| REPORT-01 | D | report-alv.md: procedural presentation, reusable typed processing and detail/summary where meaningful. |
| ALV-01 | M | For classic GUI reports, use FUNCTION ALV first; OO ALV only when explicitly specified by the user or FUNCTION ALV cannot implement a concrete required capability on the target. Record the exception evidence per report-alv.md; keep action/selection scopes explicit. |
| ALV-TEXT-01 | M | Every field catalog explicitly sets FIELDNAME, heading and long/medium/short labels per report-alv.md; use Chinese human-facing texts and check final merged catalogs. |
| ALV-FX-01 | M | For report-side currency conversions, show the converted amount, actual rate period/date and rate together in ALV per report-alv.md. Mixed-rate or mixed-period summaries expose the applied basis in detail. |
| ALV-DRILL-01 | M | Any ALV summary display requires row-specific drilldown to its contributing details, even if omitted from requirements; follow report-alv.md and verify reconciliation. |
| FM-01 | D | function-modules.md: keep small FMs direct; select local/global classes by reuse and complexity. |
| NAME-01 | D | Preserve project names/contracts; use naming.md only as fallback. |
| EXT-ID-01 | M | External interfaces normalize applicable SAP identifiers on input and remove padding on output per interface-json.md. Preserve meaningful zeros and existing public contracts. |
| RFC-DATA-01 | D | Prefer an RFC TABLES parameter with a structured DDIC row type for large detail outputs. Verify client compatibility and performance per interface-json.md. |
| RFC-01 | D | New remotely called interface FMs carry an RFC token under naming.md and omit a redundant Z_/Y_ before an already prefixed source object; existing external names require a migration decision. |
| FORMAT-DECL-01 | D | Put explicit global and local declarations first in their own declaration areas. Retain inline declarations at their use sites. See formatting.md. |
| FORMAT-01 | D | formatting.md: separate SQL/table-processing groups with a blank line; a query and preparation of the same result table may remain together. |
| CONTRACT-01 | D | Define result/message/count semantics and request modes, scaled to the task. |
| INPUT-01 | D | input-output.md: selection, file and configuration behavior must be designed when those features apply. |
| COMPAT-01 | M | Preserve an existing public contract unless its change is in scope; deliver all changed dependencies. |
| RECOVERY-01 | R | batch-state.md: recovery, retry and cache infrastructure proportional to side effects/volume. |

Keep these IDs stable; references remain the detailed source. New advice is not mandatory just because it was added to a file.

## Accurate requirements and efficient execution

Apply these as execution defaults within the existing authorization and rule levels; they add no approval gate.

- Turn the request into a concrete outcome, change boundary and observable acceptance. Reuse delivery-workflow.md for detailed acceptance; a small fix needs only a short statement. For example, renaming a connection means changing the existing name, with a diff showing that connection settings are preserved.
- Reuse agreed decisions and relevant project context before asking again. Treat historical notes as discovery hints; verify current files, configuration and target-system facts when they determine correctness. Ask only when an unresolved answer changes behavior, compatibility, target or authorization; continue independent work while waiting.
- Resolve the uncertainty that could change the solution first. Inspect exact local files for local facts and use the selected SAP system for system-dependent facts. Start with focused search and relevant source/dependencies; broaden when evidence warrants it. Avoid repeated broad inventories and loading unrelated references.
- Batch independent read-only searches and reads when tools permit. Sequence dependent operations and writes; parallel reads do not authorize parallel writers, extra SAP access or additional agents. Use a result already obtained until the underlying state changes or evidence makes it suspect.
- Make the smallest complete change that meets acceptance and applicable rules. Preserve existing structure and contracts where suitable; leave unrelated refactoring and cosmetic cleanup outside the diff. Report a separately discovered material issue without silently expanding scope.
- Choose verification by the affected behavior and risk. For a name/documentation edit, inspect the diff and relevant integrity checks; for business logic, use the meaningful checks in delivery-workflow.md. Do not add tests that merely repeat wording or implementation. After relevant checks pass, repeat or broaden them only for new changes, failures or unresolved concerns.

Report the result, actual verification and material gaps concisely. Speed comes from reducing uncertainty, redundant work and rework; required SAP gates and behavior evidence still apply.

## Execution and delivery

1. Identify the profile, target and scope; inspect existing patterns and reusable objects.
2. State the short design: objects/responsibilities, existing versus new types, request/results, UI/action behavior and meaningful checks. Use implementation-templates.md. Proceed within agreed scope without requiring approval of routine choices.
3. Implement the applicable mandatory/default rules. Ask only for unresolved business decisions, concrete conflicts or required authorizations.
4. Inspect the diff against the design and run permitted meaningful checks. Record rule -> object/source evidence -> observed check -> remaining gap. Code inspection and runtime verification are different evidence.
5. Deliver applicable rule results as satisfied, deviated (with reason/decision), not applicable (with reason), or unverified. Do not label unverified as satisfied. Link the implementation and actual test evidence, not only a checklist.

An Agent that cannot load references or inspect the target must report that limitation and the resulting incomplete checks. Reading this Skill cannot itself prove compliance or authorize deployment.

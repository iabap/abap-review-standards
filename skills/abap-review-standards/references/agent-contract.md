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
| CORE-02 | M | Respect target, authorization, baseline and package/transport gates in system-grounding.md and arc-1.md where applicable. |
| LANG-01 | M | language-texts.md: Simplified Chinese human-facing texts/comments/descriptions and delivery documents unless explicitly overridden; preserve technical contracts and required translations. |
| REPORT-TITLE-01 | M | REPORT title/description: Chinese business description followed by actual program name; apply to report-owned visible titles and check length/display. |
| DDIC-01 | M | Elementary business fields follow the element/domain chain in ddic-modeling.md; structural/reference exceptions must be explicit. |
| RESULT-01 | M | No failure disguised as empty success, stale payload or fabricated completion. Apply business-operations.md and delivery-workflow.md. |
| REPORT-01 | D | report-alv.md: procedural presentation, reusable typed processing and detail/summary where meaningful. |
| ALV-01 | D | Function-module ALV and explicit action/selection scope for applicable classic GUI reports. |
| FM-01 | D | function-modules.md: keep small FMs direct; select local/global classes by reuse and complexity. |
| NAME-01 | D | Preserve project names/contracts; use naming.md only as fallback. |
| RFC-01 | D | New remotely called interface FMs carry an RFC token under naming.md; existing external names require a migration decision. |
| FORMAT-01 | D | formatting.md: separate SQL/table-processing groups with a blank line; a query and preparation of the same result table may remain together. |
| CONTRACT-01 | D | Define result/message/count semantics and request modes, scaled to the task. |
| INPUT-01 | D | input-output.md: selection, file and configuration behavior must be designed when those features apply. |
| COMPAT-01 | M | Preserve an existing public contract unless its change is in scope; deliver all changed dependencies. |
| RECOVERY-01 | R | batch-state.md: recovery, retry and cache infrastructure proportional to side effects/volume. |

Keep these IDs stable; references remain the detailed source. New advice is not mandatory just because it was added to a file.

## Execution and delivery

1. Identify the profile, target and scope; inspect existing patterns and reusable objects.
2. State the short design: objects/responsibilities, existing versus new types, request/results, UI/action behavior and meaningful checks. Use implementation-templates.md. Proceed within agreed scope without requiring approval of routine choices.
3. Implement the applicable mandatory/default rules. Ask only for unresolved business decisions, concrete conflicts or required authorizations.
4. Inspect the diff against the design and run permitted meaningful checks. Record rule -> object/source evidence -> observed check -> remaining gap. Code inspection and runtime verification are different evidence.
5. Deliver applicable rule results as satisfied, deviated (with reason/decision), not applicable (with reason), or unverified. Do not label unverified as satisfied. Link the implementation and actual test evidence, not only a checklist.

An Agent that cannot load references or inspect the target must report that limitation and the resulting incomplete checks. Reading this Skill cannot itself prove compliance or authorize deployment.

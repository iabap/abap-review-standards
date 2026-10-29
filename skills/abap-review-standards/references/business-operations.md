# Results, business actions and compatibility

Use this convention when a task returns multiple rows, performs actions or exposes a reusable business result. Preserve an existing compatible contract instead of replacing it merely to match field names below.

## Result contract

For a report/service, consider typed detail, summary, messages and statistics. Small FMs may return a small established result; do not force an envelope everywhere. Define empty-success separately from failure, and keep transport/serialization status separate from business outcome.

Messages should identify severity/code/text, business key or input row, failed step and correlation where useful. Reuse the project's verified message structures/classes if suitable. Retain machine-readable identifiers and actionable explanations; do not require a modal dialog. A failure clears obsolete outgoing payload/success. In partial success, retain valid results and per-item outcomes under an explicit contract rather than discarding all results blindly.

Define each count and its grain: read input rows, validated/rejected inputs, attempted/succeeded/failed/skipped actions. Do not compare summary-row count with detail-row count as a reconciliation equation. Multiple messages may concern one row; message count is not rejected-row count. Only assert count equations for disjoint exhaustive categories.

## State/action design

Before coding an operational report/interface, define state -> allowed action -> preconditions/authorization -> expected outcome -> retry behavior. Status names and persisted fields come from the actual business design; do not invent NEW/DONE fields in an existing table.

The UI may disable invalid buttons, but the business entry must re-read/revalidate relevant state, authority and locks before the change. Resolve selected rows to stable keys. Reject stale/ineligible rows with explicit outcomes. Define repeated-click/duplicate-request behavior; an unknown remote result requires reconciliation before a mutating resend.

Determine whether the action is all-or-nothing or per-item/per-package, who commits, and how failed paths release resources. Verify an applicable business API before considering low-level persistence. Do not directly update standard application tables as a shortcut; a proposed supported exception requires explicit design and authorization. Reusable helpers do not silently commit their caller's transaction. A failed remote response is not proof that no business change occurred.

## Existing behavior and complete delivery

Preserve public parameters, result meaning, selection variants, buttons, layouts and headless behavior unless changed intentionally within scope. Review affected callers and persisted data. Prefer focused changes over unrelated redesign.

List the actual changed dependencies: report/includes, global/local classes, DDIC, function group/FMs, PF-STATUS, texts, messages and applicable configuration/authorization. Inspect for missing activation/transport objects and import dependencies. Record active/inactive state, baseline/rollback and checks performed. Do not create every listed artifact automatically; list only what the implementation requires.

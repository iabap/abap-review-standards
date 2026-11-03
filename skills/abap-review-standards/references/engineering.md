# ABAP engineering guidance

Apply mandatory [Chinese development text](language-texts.md) to labels, messages, descriptions, explanatory comments and delivery output; preserve technical names and existing required translations.

Apply [rule levels](agent-contract.md), [results/action/compatibility contracts](business-operations.md), relevant [input/output conventions](input-output.md) and the [structural templates](implementation-templates.md). Record actual object/source and verification evidence at delivery.

For new fields and reusable business types, apply [DDIC modeling](ddic-modeling.md); object/field/parameter names follow [naming conventions](naming.md).

Select the [development profile](development-profiles.md) before design. For classic reports, follow [report/ALV conventions](report-alv.md); the synthetic calculation fixture is not a report architecture template.

For an implementation task, follow [requirement-to-delivery workflow](delivery-workflow.md), including the complete example and evidence-based correction loop.

Use this reference when implementing, debugging, or modernizing code. Preserve the existing public contract unless the task explicitly changes it. Adapt design advice to the architecture, release, and project conventions rather than imposing a new framework.

## Design and dependencies

- Read the full object, callers, direct dependencies, and relevant project conventions before changing an isolated method or include.
- Keep methods cohesive and state visible. Separate persistence, business rules, orchestration, and presentation where an incremental change permits it; do not add a wrapper that merely renames an API.
- Keep selection-screen, dynpro, list, HTTP, and OData presentation concerns out of reusable domain logic when possible.
- For classic reports in a source-first workflow, prefer assigning selection-screen labels in `INITIALIZATION`, for example `%_s_item_%_app_%-text = 'Item'.`, when project conventions and required languages permit it. The field must be declared on that selection screen. Verify the generated component name, syntax and visible result in the target system; update the assignment when the field is renamed. Source literals do not automatically provide text-pool translations, so handle every required logon language explicitly. Use maintained selection texts instead when the project needs text-pool translation or already manages them automatically. When the backend supports it, ADT's Text Element Editor or a capable connector can write selection texts without manual SAP GUI work; read and preserve the existing text-pool part before replacing it. Do not treat the source pattern as a universal syntax rule.
- Reuse existing project abstractions and released APIs after checking their target-system availability. Keep generated names and interfaces consistent with package conventions.

SAP documents the ADT Text Element Editor from AS ABAP 7.56 onward for programs and other ABAP objects ([ADT guide](https://help.sap.com/docs/ABAP_Cloud/bbcee501b99848bdadecd4e290db3ae4/4ec6cf916e391014adc9fffe4e204223.html?version=sap_btp)). The [ARC-1 tool reference](https://docs.arc-1-mcp.com/tools/) documents reading and writing a report's `selections` text-pool part on supported on-premise backends; check the installed connector and target ADT service before relying on it. Neither capability implies that every older target system supports it.

## Data access and state

- Select only needed fields, state the intended row cardinality, and verify join/filter semantics against actual DDIC definitions. Matching field names alone do not prove business identity.
- Guard `FOR ALL ENTRIES` drivers against emptiness and deduplicate when duplicates would amplify work. Avoid repeated SQL or remote calls inside loops when a set-based or cached approach fits.
- Choose standard, sorted, or hashed internal tables for the access pattern and required uniqueness. Do not claim a CDS view or join is faster without measuring SQL, row counts, selectivity, buffering, and transfer volume.
- Make LUW ownership explicit. Check lock lifecycle, update task, partial failure, retries, and idempotency for mutating jobs and interfaces. Do not hide asynchronous failure behind a successful enqueue or submission.

## Errors, security, and testability

- Catch the narrowest useful exception, retain the cause, and convert errors only at a meaningful boundary. Broad `CX_ROOT` catches and empty handlers can turn failures into misleading success.
- Validate authorization at the backend entry point. Escape or allowlist untrusted input in dynamic SQL, paths, URLs, commands, and HTML. Log bounded identifiers or correlation IDs rather than secrets or full payloads.
- Keep deterministic business rules testable without UI or database state. Introduce seams for time, number ranges, RFC/HTTP clients, and database gateways when those dependencies block a meaningful test.
- Test business boundaries, error paths, and regression cases. Avoid tests that merely reproduce implementation lines.

## Completion evidence

Use the narrowest meaningful check: target-system syntax check, ABAP Unit or CDS tests, project ATC variant, service metadata/request tests, runtime logs, or measured performance diagnostics. State the actual result, SID/client/release, activation and transport status, unrun checks, remaining dependencies, and rollback method. Do not describe an unexecuted test as passed.

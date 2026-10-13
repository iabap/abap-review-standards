# ABAP engineering guidance

Use this reference when implementing, debugging, or modernizing code. Preserve the existing public contract unless the task explicitly changes it. Adapt design advice to the architecture, release, and project conventions rather than imposing a new framework.

## Design and dependencies

- Read the full object, callers, direct dependencies, and relevant project conventions before changing an isolated method or include.
- Keep methods cohesive and state visible. Separate persistence, business rules, orchestration, and presentation where an incremental change permits it; do not add a wrapper that merely renames an API.
- Keep selection-screen, dynpro, list, HTTP, and OData presentation concerns out of reusable domain logic when possible.
- Reuse existing project abstractions and released APIs after checking their target-system availability. Keep generated names and interfaces consistent with package conventions.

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

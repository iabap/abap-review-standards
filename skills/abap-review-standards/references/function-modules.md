# Function modules and function groups

When using ARC-1 to create FUGR/FUNC or diagnose creation failure, read [the creation runbook](arc-1-function-groups.md) before writing/retrying. Preserve the intended RFC architecture unless the user changes it.

New function groups, FMs and parameters follow [naming conventions](naming.md); shared DDIC signature types follow [DDIC modeling](ddic-modeling.md).

These are adopted development defaults, configurable by project and target platform. They complement the [report profile](report-alv.md); a small FM does not require the same global service architecture as a report intended for cross-program reuse.

## Code organization

For a small ordinary FM, keep an understandable sequence: types/contract rules -> input validation -> business selection and assignment -> reusable technical operation -> explicit result/error. Types may need DDIC or group-level scope to satisfy the verified FM signature; do not declare a signature type only inside the implementation. Do not move every assignment into a new global class merely to make the code object-oriented.

Keep shared technical capabilities such as serialization, field-state validation and protocol handling reusable. The FM may still contain readable business assignments and decisions. Use a local class for complex generated rules, nested payloads or group-local reuse. Put definitions in the appropriate definition include and implementations in the implementation include; respect the target's TOP/main-program constraints. Check actual include linkage and activation dependencies instead of assuming an include is loaded.

Use a global class/interface when independently called from other programs or shared across groups. For RFC, additionally verify remote enablement, supported parameter types and external representation; an ordinary FM call is not proof of remote interoperability.

## Request state and outcomes

Use the [FM structural template](implementation-templates.md) and [result/action contract](business-operations.md); for partial success, retain the valid per-item results explicitly instead of treating it as total failure.

Prefer per-call local variables or a fresh request object. If group-global buffers or attributes are retained, define initialization, ownership and invalidation. Consecutive calls and error-then-success calls must not inherit an earlier payload, message or success flag.

Return actionable messages with the failed step and business key as appropriate. Clear outgoing payload/success on failure and prevent subsequent sending of invalid data. Preserve established exceptions/return contracts; do not add modal GUI behavior to a reusable/headless entry. Commit ownership remains explicit.

## Practical examples and acceptance

Deliver examples at the requested real entry points: report call, ordinary FM and RFC adapter where relevant. State where types, rules, assignments and implementation belong, required dependencies, how to run, expected output and error behavior. Verify the FM/group creation and activation route for the installed connector and target version.

Test a valid request, invalid input, technical failure, consecutive requests and recovery after failure. Test local-class state independently of its generated source layout. An internal RFC loopback only validates that route; external JCo/HTTP callers still need their own integration evidence. Read [interface/JSON guidance](interface-json.md) for payload contracts.

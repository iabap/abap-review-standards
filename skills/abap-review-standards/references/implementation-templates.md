# Object design and delivery templates

These are structural templates, not compilable ABAP or target-verified objects. Substitute the existing project names/types; verify APIs and public signatures before generating source. Templates do not require creating every artifact.

Pick the closest [development case](../examples/README.md). Use its object list, expected results and repair steps when adapting the code to the target.

## Classic report template

```text
Shared DDIC / global type contract
  request: typed selections, mode and context
  result: detail, summary, messages, defined counts
  optional named memory ID and payload contract
Global service (cross-program reuse)
  read -> validate/enrich/calculate -> construct result
  no ALV or selection-screen dependency
REPORT + chosen includes
  declarations: references to shared types, display-only state
  INITIALIZATION: required defaults/labels
  AT SELECTION-SCREEN: parameter and cross-field checks
  START-OF-SELECTION: build request -> call service -> retain result
  FORM display: mode-specific catalog/layout -> verified FUNCTION ALV
    summary present -> mandatory per-summary-row contributing-detail drilldown
  FORM status/callback: button routing and UI state
    synchronize edits -> resolve keys -> service action -> refresh
Optional interface/job adapter
  map request -> same service -> return/serialize same result
```

Before coding fill in: business grain/keys, summary dimensions, parameter meanings, objects reused/new, action scope, commit owner and checks. PF-STATUS, callbacks, labels and dependent DDIC belong in the object list when required. Memory handoff is optional; use direct typed calls when sufficient.

## Ordinary FM / function-group template

For a requested RFC report service with memory handoff, follow [the report service bridge](report-alv.md): named global service/types/memory IDs -> RFC calls GET_DATA -> controlled headless report execution -> same-call-chain EXPORT/IMPORT -> cleanup -> RFC parameter return. Document the direct-service versus bridge choice and prevent recursive service/report calls. This structural route needs target verification before use.

```text
FM signature: verified shared/DDIC request and return types
Group definitions/include if needed: reusable types/local class definition
Group implementation/include if needed: local class implementation
FM body
  reset per-call outputs/state
  validate inputs and configuration
  select and assign business data directly when small
  invoke shared technical capability / local rule object as useful
  return valid data plus explicit message/status
  on failure: retain cause, invalidate outgoing success/payload
  partial success: preserve item outcomes under the agreed contract
Optional caller demo: report / ordinary FM / RFC route actually requested
```

Do not put local type declarations in a place inaccessible to the public signature. A fresh request instance and repeated-call tests prevent hidden group-global contamination. Use global classes only when reuse/complexity warrants them; do not convert a simple FM into a mandatory multi-layer service stack.

## Action/result design sheet

| Item | Fill before implementation |
| --- | --- |
| Request | fields, types, optional/empty semantics, scope/mode |
| Output | detail grain/keys, summary groups/currency/unit |
| Outcome | empty success, per-item failure, partial success, unknown |
| Action | allowed state, permission, stable selected keys, duplicate policy |
| Transaction | commit owner, package boundary, uncertain outcome recovery |
| Dependencies | existing/new objects, target checks, package/transport |
| Verification | concrete inputs, expected values, permitted execution path |

## Delivery record

- Purpose and changed objects, including actual dependencies.
- Target and baseline/revision; package/transport and active/inactive state if relevant.
- Acceptance case -> expected -> actual -> evidence; distinguish unrun/blocked.
- Applicable rule ID -> source/object -> check -> satisfied/deviated/not applicable/unverified.
- Compatibility changes and agreed exceptions; deployment dependencies and rollback.
- Remaining blockers and exact next action; never call an incomplete runtime check passed.

For a small fix, compress these into a few lines with the relevant evidence. For reports, prioritize real detail/summary/abnormal-result checks over test counts.

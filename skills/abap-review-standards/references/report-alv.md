# Classic report and ALV development profile

Use for classic on-premise SAP GUI reports when the project supports this style. Default to procedural report events/FORMs for orchestration and display, with reusable processing and public types in global classes/interfaces. Mandatory ALV-01: use FUNCTION ALV first, such as REUSE_ALV_GRID_DISPLAY or its LVC variant after verifying the target signature. Use OO ALV only when the user explicitly specifies it or a concrete required capability cannot be implemented with FUNCTION ALV on the target system. Before choosing OO ALV, record the explicit instruction or the unmet capability and supporting evidence; model preference, convenience or an existing OO example is insufficient. Do not silently substitute SALV. This rule applies to classic SAP GUI reports; classic APIs are not assumed available or released in ABAP Cloud. If an existing framework conflicts, report the conflict before changing the UI architecture.

## Architecture that permits an independent interface

Maintain REPORT title/description as Chinese business description + actual program name per REPORT-TITLE-01 in [language texts](language-texts.md), including report-owned ALV titles; verify stored texts and visible output.

Use the [report structural template](implementation-templates.md) and [result/action contract](business-operations.md). Selection screens, variants and execution modes follow [input/output conventions](input-output.md).

| Layer | Responsibility |
| --- | --- |
| Shared interface or global class | Define typed selection/request, detail, summary, messages and result; stable business keys and named memory IDs. Use existing DDIC types when appropriate. |
| Reusable service | Read data, validate, calculate/enrich, produce detail/summary/errors. No ALV, selection-screen globals, modal messages or implicit caller transaction commit. |
| REPORT / includes | Selection screen and labels, request mapping, service invocation, display mode, field catalog/layout, PF-STATUS and callbacks. FORM routines may orchestrate these UI tasks; do not duplicate SQL/calculation here. |
| Optional RFC / HTTP / job adapter | Map input to the same typed request and return/serialize the same result. Apply protocol authorization and error mapping. Do not reimplement report calculations. |

Local classes/interfaces alone do not establish a separately callable contract. When another program must call the logic directly, provide appropriately scoped global objects and verified public types. Name and package new objects according to the project. Do not create an RFC or expose a service until requested.

Plan selection -> typed request -> shared service -> typed result -> detail/summary ALV. A separate adapter calls that same service. Headless calls must not open a screen. Normalize empty ranges, key dates, currencies and organizational scope in the request contract. Decide detail grain, summary keys, drilldown mapping and message severity before coding. Expose both detail and summary by default; if one is inapplicable, document that decision instead of inventing a meaningless total. Reconcile summary to detail per currency/unit; never sum incompatible currencies.

## Report service naming and RFC/memory invocation

For report-specific services, default to ZCL_<REPORT>_SERVICE (for example, fictitious ZCL_ZR_DEMO_LIST_SERVICE), shortened by an agreed unique abbreviation if the target length requires it. Keep public request/detail/summary/result types in this class or an existing global type interface; DDIC-backed elementary fields still follow ddic-modeling.md. Define shared memory names as public constants such as c_memory_result, with a per-call ID variable where correlation is needed. A separately reusable type interface may use ZIF_<REPORT>_TYPES; do not create it merely to move a few declarations.

When report service exposure is requested, provide a thin remotely enabled FM with an RFC name token per naming.md. It maps RFC-compatible parameters, checks authorization, calls the report service's public GET_DATA method (or established equivalent), then maps detail/summary/messages to its return parameters. GET_DATA identifies a data retrieval contract, not permission to execute business actions; use a project-consistent instance/static method and explicit transaction contract. Local class types alone are not a valid external RFC contract: verify actual DDIC signature types and remote compatibility.

Choose and document the implementation path:

- Shared processing: REPORT and RFC both call the service; data is returned through typed parameters. Use this for extracted processing that already meets the requirement.
- Legacy report bridge, when memory handoff is required: RFC -> service GET_DATA -> same-call-chain SUBMIT <report> AND RETURN in headless data mode -> report EXPORT typed result TO MEMORY ID <per-call ID> -> service IMPORT/check/copy result -> FREE owned memory ID -> return via RFC parameters. REPORT uses the same centrally defined payload names/types and suppresses ALV/dialogs in this mode. Pass the memory ID and selections explicitly; do not rely on an interactive screen or a prior execution. The service must not SUBMIT a report whose headless branch calls GET_DATA again; isolate the actual processing entry to prevent recursion.

Memory is consumed inside the RFC server's compatible ABAP call chain before the response. An external RFC caller cannot import that memory from its own session. Verify actual session behavior; do not assume separate RFC calls, even with the same user, share the payload. Clear stale owned state before execution, check correlation/IMPORT success, and clean up on success and error; preserve unrelated memory. Missing output is a reported failure. Bound output, validate headless behavior and test consecutive/error-then-success calls. This is a design template, not a claim that a target report or SUBMIT path has been verified.

## Memory ownership

Define stable names centrally, for example a public constant c_memory_result or a deliberately parameterized memory-ID variable in the shared class/interface. Callers pass the ID through a variable instead of repeating string literals. Prefer typed request/result parameters for normal service calls. If an existing program needs EXPORT/IMPORT TO MEMORY, define payload names/types, producer, consumer, request correlation, overwrite rules and cleanup ownership. Clear receiving state and check IMPORT success; missing/stale payload is an explicit error, not an empty success. Scope IDs for repeated/nested calls; avoid mutable global class attributes as a hidden multi-request context.

ABAP memory is only a compatible local call-chain handoff, not an RFC/HTTP/cross-user durable interface. Verify session behavior for the actual caller. Free only the owned memory ID at the agreed completion point, preserving unrelated data. Do not introduce a SUBMIT/memory bridge if direct typed service reuse already satisfies the requirement.

### Mandatory ALV-TEXT-01: complete field-catalog texts

For every field-catalog entry, explicitly populate the technical FIELDNAME, a meaningful column heading, and all long/medium/short labels. FIELDNAME remains the actual output-component identifier; human-facing texts follow LANG-01. A single populated label or reliance on implicit DDIC fallback is insufficient. Apply the rule to detail, summary and drilldown catalogs, including initially hidden columns.

| Catalog family | Heading | Long / medium / short labels |
| --- | --- | --- |
| SLIS (classic FUNCTION ALV) | REPTEXT_DDIC | SELTEXT_L / SELTEXT_M / SELTEXT_S |
| LVC (FUNCTION ALV LVC or OO grid) | COLTEXT and REPTEXT | SCRTEXT_L / SCRTEXT_M / SCRTEXT_S |

Verify the actual catalog type/components and lengths in the target before implementation; do not mix SLIS and LVC field names. A shared catalog builder may assign these texts centrally. If the same Chinese business label fits all lengths, reuse it; otherwise supply deliberate readable abbreviations for shorter labels instead of silent truncation. Preserve DDIC type/currency/unit references. After catalog generation/merge, apply and check the final text assignments so later processing cannot restore unwanted English or technical headings. For LVC fields without a DDIC reference, also populate SELTEXT and TOOLTIP for layout selection and hover text.

Acceptance: inspect every final catalog entry for complete texts and give the user a manual checklist for narrow/wide columns, layout field selection and detail/summary/drilldown views. Record actual screen results only after user confirmation. Do not claim UI verification from source inspection alone. [SAP field-catalog text behavior](https://help.sap.com/saphelp_em92/helpdata/en/4e/baa201251e56a4e10000000a421937/content.htm) documents LVC text handling; requiring all labels is this Skill's development convention.

### Mandatory ALV-FX-01 — Show the exchange rate used

Whenever the report converts an amount to another currency, show the converted amount, the exchange rate period and the actual rate used together in the default ALV layout. For example, place “人民币金额”, “汇率期间” and “汇率” next to one another. Show the source and target currencies or make them clear from the column context. The rate period comes from the applied conversion basis. If rates are determined by date, show the actual exchange rate date and label it accordingly. Do not substitute the report run date or a selection period for the period actually used.

Carry the applied period or date and rate from the conversion result into the output row. Bind the converted amount to its target currency, and display the rate with enough precision and a clear direction. Where rates or periods differ within an aggregate, mark it “多汇率” or “多期间” and expose each applied rate and period in contributing detail. Never sum or average rates to fill the summary rate column. If conversion fails or the rate is missing, show the failure explicitly. A stored amount displayed without a report-side conversion must not be assigned an inferred rate.

Verify that the displayed basis matches the calculation for different periods and rates, and include the default layout and mixed-rate drilldown in the user's manual screen checklist.

## FUNCTION ALV display and actions

Keep summary and detail field catalogs, layout variants and selection state distinct. Provide deliberate summary/detail switching and refresh. Mandatory ALV-DRILL-01: whenever ALV displays aggregated results, implement drilldown from each summary business row to its contributing detail, even if the requirements omit it. A view switch showing all details alone does not satisfy row-specific drilldown. Bind currency/unit references, labels, keys and totals correctly. Maintain PF-STATUS and callback routing with the report; callbacks dispatch to business services, not long business algorithms. Verify the target's function parameters, callback forms and GUI status exist before claiming a runnable ALV.

Use a labeled Chinese button, double-click or hotspot as appropriate. Resolve the chosen row by its complete grouping key (including currency/unit and other actual grouping dimensions), preserving original selection, authorization and relevant filters; never use a display row number as business identity after sorting/filtering. Prefer the same result snapshot; if details must be requeried, preserve the aggregation contract and reconcile, reporting data changes rather than silently showing unrelated/current data. Show only contributing rows, with a clear context and a return path preserving summary state. For subtotal/grand-total rows exposed as summaries, define the corresponding contributing set rather than treating them as ordinary indexed rows. Do not fabricate details when the data source only provides aggregates: report the blocker and obtain an explicit scope decision before claiming completion. A genuine new authorization or data-access need still requires approval.

For row-action reports, include these selection controls alongside the requested business actions:

| Control | Required behavior |
| --- | --- |
| Select all | Select all eligible loaded business rows in the explicitly stated scope; show the scope/count. |
| Deselect all | Clear selection within that same stated scope. |
| Select visible rows | Select eligible business rows remaining after the current ALV filter, across the filtered result, not merely the scrolled viewport. |
| Deselect visible rows | Clear selection of those filtered business rows without changing hidden rows. |

Agree different scope semantics if the project uses them and label buttons accordingly. Display-only reports do not need irrelevant selection actions. Before a business action, synchronize pending checkbox/cell edits using the verified grid facilities; derive selected business keys and validate eligibility/authorization again. Treat display row positions as UI state, not business identity. Map sorted/filtered rows back to stable keys; exclude subtotal/header rows. Define whether previously selected hidden rows participate, and make the action scope/count visible before a consequential operation.

Preserve selected keys after harmless display refresh when valid; clear or reconcile them when data is requeried or mode changes. Refresh result/status columns after actions. Handle no selection, all rows filtered out, invalid selection and partial failure explicitly. A callback does not own COMMIT merely because it received a button event.

## Acceptance for this development type

Mandatory GUI-TEST-01: do not use Computer Use or equivalent agent-driven GUI automation to operate SAP GUI for testing or screen acceptance. SAP GUI screens are confirmed by the user. Provide a concise Chinese manual checklist and record screen outcomes as pending user confirmation until feedback is received. Continue permitted source/metadata and non-GUI checks; neither those checks nor a request to test/finish implies permission to automate SAP GUI. This applies across SAP development types, not only ALV.


- Ask the user to manually exercise row-specific drilldown for every summary grouping/mode even when absent from the requirements: reconcile contributing detail to the selected summary, test sorting/filtering, equal labels with different keys, currency/unit separation, subtotal/total behavior, no-match/change handling and return-to-summary state. Source review alone does not prove interactive drilldown.

- The same request produces matching service and report detail/summary; an interface can reuse the service without a GUI.
- Sorting/filtering followed by visible selection acts on the expected business keys. Hidden, subtotal, ineligible and duplicate rows are covered.
- Pending checkbox edits are honored; select/deselect, detail/summary switching, drilldown and refresh behave as labeled.
- Business actions recheck authority/state and report individual outcomes, including partial failures and repeat clicks.
- Memory handoff, if used, covers absent/stale payload, consecutive calls, ID ownership and cleanup.
- The user validates actual ALV interaction; do not operate SAP GUI through Computer Use. Record unconfirmed toolbar/filter behavior as pending user confirmation; static source inspection is not UI evidence.

The [synthetic calculation example](delivery-example.md) only illustrates result checking; it is not the architecture template for this profile.

Technical references: [SAP ALV callback example](https://help.sap.com/docs/btp/ABAP/3353526340.html) and [ABAP memory clusters](https://help.sap.com/saphelp_autoid2007/helpdata/en/fc/eb3bc4358411d1829f0000e829fbfe/content.htm). These explain mechanisms, not target availability or a mandatory project design.

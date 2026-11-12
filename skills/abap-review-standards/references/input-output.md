# Selection, configuration and file conventions

Apply the relevant sections only when these features exist.

## Selection and execution modes

Define required/optional parameters, defaults, ranges, cross-field validation and empty-selection meaning. Never silently interpret an absent restriction as an unlimited business read. Specify volume bounds and no-data behavior. Preserve existing selection variants; document incompatible changes and a migration.

Normalize screen values into a typed request. A background/interface invocation must supply equivalent semantics without GUI globals or dialogs. Define detail/summary mode and refresh behavior for reports. Distinguish test/dry-run from execution where useful; only label a mode dry-run after proving it avoids business writes and unintended side effects. A mode parameter does not grant execution permission.

## GUI-MSG-01 Keep the current screen on validation failure

For interactive REPORT selection screens, report ALV callbacks and module-pool dynpros, show routine input or business validation errors in the SAP GUI status bar. Keep the current screen, entered values and relevant selection or ALV context. End the failed action before save, posting, commit or navigation. Keep the relevant inputs editable and use a concise Chinese message that names the problem and the next step. Reserve modal dialogs for an explicit user decision or a separate requirement.

Use the message behavior appropriate to the event. On REPORT selection screens, validate in an appropriate `AT SELECTION-SCREEN` event before execution. In module-pool PAI, associate correctable fields with the validation module using `FIELD` or `CHAIN` as appropriate. Use type E in those supported validation contexts. In an ALV callback or other event with different message handling, use the supported status-bar path and explicitly return from the failed action. Error styling alone does not stop processing. For the user's manual acceptance, list an invalid input, the expected message and retained fields, then a successful retry after correction. Follow GUI-TEST-01 for screen confirmation.

[SAP selection-screen messages](https://help.sap.com/docs/SAP_NETWEAVER_731_BW_ABAP/f68e489816e043f1add91d69a6842931/4a43bc0d5a503f04e10000000a421937.html) and [SAP dynpro messages](https://help.sap.com/SAPHELP_SCM700_EHP02/helpdata/EN/4a/43ba685a503f04e10000000a421937/content.htm).

## Constants and configurable rules

Centralize stable technical literals as appropriately scoped constants. For variable business mappings, thresholds and organizational rules, first inspect the existing approved configuration source. Do not scatter them in branches or create a new configuration table for every value.

Document key/client/organizational scope, defaults, missing/invalid configuration behavior, maintenance ownership and effective dates where relevant. Invalid critical configuration fails explicitly. Configuration does not override backend authorization. Never put credentials in source, shared examples or a Skill.

## Upload and download

Specify template version, column names/order, required fields, text versus numeric identifiers, leading zeros, date/decimal locale, currency/unit, encoding and row/size limits. Agree treatment of blank/unknown/duplicate columns and formula cells rather than silently guessing. Use a verified file parser/writer appropriate to the target; do not assume a frontend upload API works in background mode.

Separate parse -> structural/type checks -> business validation -> authorized execution. Offer row-level error messages and preview/validation without writes when requested and supported. Determine duplicate file/row handling and whether valid rows proceed when others fail. No update should happen before its required validation.

Exports have a stable schema and explicit formats; distinguish displayed/filtered/selected scope from the full result. Treat external text as data so it is not unintentionally interpreted as a spreadsheet formula. Use an explicit frontend versus server path and authorization strategy; allowlist intended locations and avoid overwriting files without a defined contract.

Acceptance includes altered column order, missing required columns, invalid dates/numbers, leading zeros, empty/large files, duplicates, failure after some rows, export scope and the actual foreground/background entry used.

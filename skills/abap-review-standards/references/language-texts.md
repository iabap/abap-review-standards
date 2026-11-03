# Chinese development text

LANG-01 is mandatory unless the user explicitly requests another language or a multilingual contract. Use Simplified Chinese for newly created or changed human-facing development text. Preserve existing required translations.

## Coverage

- Report/program titles, selection labels/block titles, ALV column headings, toolbar buttons/tooltips, dialog titles and confirmation prompts.
- Business messages, validation errors, application-log descriptions and human-readable interface response messages.
- DDIC object descriptions, data-element field labels/documentation, domain fixed-value descriptions, FM/parameter descriptions and custom transaction short texts when those artifacts are in scope.
- Explanatory source comments, business-rule documentation, examples intended for the user, test-case explanations, development/delivery documents and user-facing progress reports.

Technical identifiers remain consistent with naming.md: object/field/method/variable names, function codes, stable error codes, protocol keys and contracted external field names are not translated. Keep source API names, standard system diagnostics and quoted vendor text exact; add a Chinese explanation where helpful rather than altering the evidence. Retain conventional technical abbreviations such as RFC, ALV and SQL.

## Implementation

Mandatory REPORT-TITLE-01: the maintained REPORT title/description uses Chinese business description followed by the actual program name, preferably ChineseDescription (PROGRAM_NAME). Example: 采购明细查询（ZR_DEMO_PURCHASE）. Preserve the exact technical name in the suffix. Apply the same composition to report-owned visible ALV/window titles where maintained by the implementation; mode qualifiers may distinguish detail/summary. Check the actual metadata/text entry and visible title, not merely a source comment. Fit the target length by shortening the Chinese description first; report an unresolved limit rather than silently dropping the program identity. This does not change the ABAP REPORT statement's identifier or global SAP GUI titles outside the report's control.

Write Chinese labels/messages when creating the object; do not leave English placeholders for the user to replace. Use the project's text elements, message classes, DDIC labels or translation resources; the source-label approach in engineering.md remains conditional on target support and language requirements. Do not replace a whole text pool and lose unrelated entries/translations.

Check original/logon language and the relevant language-specific text entry on the target instead of assuming an English session will save a Chinese translation correctly. If tools cannot maintain the needed text part/language, report the exact missing entries and check instead of claiming Chinese support is complete. A real multilingual requirement should retain Chinese and explicitly maintain the requested additional languages.

## Acceptance

Review the changed human-facing texts for unexplained English placeholders, untranslated generic errors and raw technical field names used as labels. Verify required short/medium/long text lengths, truncation, encoding and visible labels/buttons/messages in the authorized target context. Do not invent one character-width limit for all SAP UI fields. Check Chinese no-data, success, failure and confirmation paths where applicable; source inspection alone does not establish displayed text.

This rule applies to development output; the Skill's English reference documents remain maintained alongside their Chinese counterparts.

# ABAP code formatting

Use these defaults when a project has no established style. A project or team formatter profile takes precedence. Formatting is a readability convention, not proof of correctness, and style differences alone are not audit defects.

## Baseline layout

- Use the same formatter settings across a project. Keep keyword case, indentation, and spacing consistent with nearby code; for new code without a project rule, prefer uppercase ABAP keywords and formatter-managed indentation.
- Put at most one ABAP statement on a line. Break long calls, expressions, and SQL clauses at semantic boundaries. Use a soft line-length target of about 120 characters; do not force awkward breaks in identifiers, literals, URLs, or generated code solely to meet a number.
- Indent nested `IF`, `CASE`, `LOOP`, `TRY`, method, and constructor blocks consistently. Let the chosen formatter determine the exact width and tab/space policy; do not mix manual alignment with formatter output.
- Align parameter lists and related assignments only when that improves scanning and the formatter preserves it. Avoid long columns of spaces or alignment across unrelated statements. Keep closing parentheses and periods with the expression according to the team profile.
- Separate logical steps with a single blank line where it helps reading. Avoid decorative separators, trailing whitespace, and multiple blank lines that add no structure. Preserve meaningful comments near the code they explain.
- Formatting must not silently rename identifiers, reorder logic, replace language constructs, change SQL, or alter comments. Treat those as separate refactoring changes requiring their own review.

## Tools and scope

- In ADT, use the ABAP Source Formatter / Pretty Printer with the project's settings. The formatter can operate on a selected block or a whole source object; prefer the selected changed block during a functional edit.
- ABAP cleaner can apply a team-approved profile for layout and other cleanup rules. Its `essential` or `default` profile is a starting point, not a mandatory universal profile. Keep the selected profile and tool version stable within a project; review newly enabled rules before applying an update.
- CDS DDL, DCL, behavior definitions, and other non-ABAP sources can have separate formatters and conventions. Do not assume the ABAP source formatter covers them.
- Avoid a whole-object formatting diff mixed with a behavior change unless the user explicitly requests it or the team has planned it. For a dedicated formatting change, check that the diff contains only intended layout changes.

## Verification

Review the before/after diff for changed tokens, literals, comments, and scope. Run the target-system syntax check when formatting saved ABAP or CDS artifacts if the task authorizes that check. A successful formatter run alone does not establish syntax, activation, runtime equivalence, or clean ATC results. Report the formatter/profile used and the checks actually run.

Sources: [SAP Clean ABAP formatting guidance](https://github.com/SAP/styleguides/blob/main/clean-abap/CleanABAP.md#formatting), [SAP ABAP code review guidance](https://github.com/SAP/styleguides/blob/main/abap-code-review/ABAPCodeReview.md#35-code-formatting), [SAP ADT formatting documentation](https://help.sap.com/docs/abap-cloud/abap-development-tools-user-guide/formatting-abap-source-code), and [SAP abap-cleaner profiles](https://github.com/SAP/abap-cleaner#what-the-abap-cleaner-tool-offers).

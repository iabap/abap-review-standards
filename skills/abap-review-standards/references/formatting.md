# ABAP code formatting

Use these defaults when a project has no established style. A project or team formatter profile takes precedence. Formatting is a readability convention, not proof of correctness, and style differences alone are not audit defects.

## Baseline layout

- Use the same formatter settings across a project. Keep keyword case, indentation, and spacing consistent with nearby code; for new code without a project rule, prefer uppercase ABAP keywords and formatter-managed indentation.
- Put at most one ABAP statement on a line. Break long calls, expressions, and SQL clauses at semantic boundaries. Use a soft line-length target of about 120 characters; do not force awkward breaks in identifiers, literals, URLs, or generated code solely to meet a number.
- Indent nested `IF`, `CASE`, `LOOP`, `TRY`, method, and constructor blocks consistently. Let the chosen formatter determine the exact width and tab/space policy; do not mix manual alignment with formatter output.
- Align parameter lists and related assignments only when that improves scanning and the formatter preserves it. Avoid long columns of spaces or alignment across unrelated statements. Keep closing parentheses and periods with the expression according to the team profile.
- Separate logical steps with a single blank line where it helps reading. Avoid decorative separators, trailing whitespace, and multiple blank lines that add no structure. Preserve meaningful comments near the code they explain.
- Formatting must not silently rename identifiers, reorder logic, replace language constructs, change SQL, or alter comments. Treat those as separate refactoring changes requiring their own review.

## FORMAT-DECL-01 Put explicit declarations first in their scope

- Group explicit global declarations in the owning declaration area. In a REPORT, use the declaration area before event blocks or its TOP Include. In a function group or module pool, use its global declaration area or TOP Include. In a class, keep attributes and types in the appropriate visibility section.
- Group explicit local declarations at the start of their METHOD, FORM, FUNCTION, MODULE or event block. Leave a blank line before executable logic. Retain inline declarations at their use sites, including `LOOP ... INTO DATA(...)` and `SELECT ... INTO @DATA(...)`.
- Keep assignments, reads and calls in their original execution order. If relocating a declaration would affect name resolution, initial values or behavior, handle the change as a refactor. Preserve the existing scope.

```abap
FORM collect_rows.
  DATA lt_result TYPE ty_result_tab.
  DATA ls_result TYPE ty_result.

  LOOP AT gt_source INTO DATA(ls_source).
    ls_result = CORRESPONDING #( ls_source ).
    APPEND ls_result TO lt_result.
  ENDLOOP.
ENDFORM.
```

## SQL and internal-table blocks

- Separate independent SQL statements with one blank line, including queries within the same TRY/IF. Put SELECT, FROM, FOR ALL ENTRIES, WHERE and INTO clauses on separate lines when present; indent continued predicates consistently rather than crowding multiple clauses onto one line.
- Keep a query and its immediate preparation of the same result table (for example SORT or necessary deduplication) together without a required blank line. Before the next independent query or processing a different-content table, insert one blank line. Separate groups for different internal tables even when their statements are short; keep adjacent assignments to the same row together when they form one step.
- Do not regroup by moving SQL/SORT/DELETE across checks, exceptions or other statements. Preserve order, predicates, sort keys, duplicate behavior and sy-subrc timing. This is layout guidance, not permission to change data handling.

Schematic layout only; source/field names below are fictitious and not runnable target code:

```abap
SELECT field_a
  FROM source_a
  INTO TABLE @lt_a.
SORT lt_a BY field_a.

SELECT field_b
  FROM source_b
  INTO TABLE @lt_b.
SORT lt_b BY field_b.

LOOP AT lt_input INTO ls_input.
  " One business-processing step
ENDLOOP.
```

After a formatter run, inspect whether these logical blank lines remain. If the formatter cannot preserve them, adjust the approved layout settings or restore the boundaries in the changed block. Do not claim token-only formatting proves runtime equivalence.

## Formatter tools and scope

- In ADT, use the ABAP Source Formatter / Pretty Printer with the project's settings. The formatter can operate on a selected block or a whole source object; prefer the selected changed block during a functional edit.
- ABAP cleaner can apply a team-approved profile for layout and other cleanup rules. Its `essential` or `default` profile is a starting point, not a mandatory universal profile. Keep the selected profile and tool version stable within a project; review newly enabled rules before applying an update.
- CDS DDL, DCL, behavior definitions, and other non-ABAP sources can have separate formatters and conventions. Do not assume the ABAP source formatter covers them.
- Avoid a whole-object formatting diff mixed with a behavior change unless the user explicitly requests it or the team has planned it. For a dedicated formatting change, check that the diff contains only intended layout changes.

## Verification

Review the before/after diff for changed tokens, literals, comments, and scope. Run the target-system syntax check when formatting saved ABAP or CDS artifacts if the task authorizes that check. A successful formatter run alone does not establish syntax, activation, runtime equivalence, or clean ATC results. Report the formatter/profile used and the checks actually run.

Sources: [SAP Clean ABAP formatting guidance](https://github.com/SAP/styleguides/blob/main/clean-abap/CleanABAP.md#formatting), [SAP ABAP code review guidance](https://github.com/SAP/styleguides/blob/main/abap-code-review/ABAPCodeReview.md#35-code-formatting), [SAP ADT formatting documentation](https://help.sap.com/docs/abap-cloud/abap-development-tools-user-guide/formatting-abap-source-code), and [SAP abap-cleaner profiles](https://github.com/SAP/abap-cleaner#what-the-abap-cleaner-tool-offers).

# Syntax and semantics review

The ABAP Keyword Documentation for the **target release and language version** is authoritative for language syntax. A newer syntax example is not proof that an older on-premise system accepts it. Use ADT or the target-system syntax check to establish compile validity; record object, system, client, and result.

## Language and type checks

- Check declarations, operand positions, inline declarations, constructor expressions (`VALUE`, `NEW`, `CORRESPONDING`, `COND`, `SWITCH`, `REDUCE`), table expressions, string templates, and `FILTER` against the target release and ABAP language version. Do not modernize solely for novelty.
- Confirm inferred `#` types from the actual operand position. Where type inference is ambiguous, use an explicit type and inspect conversions.
- Verify DDIC types, length, decimals, domain fixed values, and conversion exits when values cross a database, RFC, OData, UI, or file boundary. Check truncation, rounding, sign, initial values, date/time zone, currency, and unit semantics.
- Check `IS INITIAL`, `IS NOT INITIAL`, `IS BOUND`, `IS ASSIGNED`, and optional parameter handling against the declared type and actual business meaning. Initial value is not automatically the same as missing input.
- For table expressions `itab[ ... ]`, determine whether a missing row is possible and whether an exception, `line_exists`, `OPTIONAL`, or `DEFAULT` is appropriate. Check duplicate-key and ordering assumptions.
- For `IN`, distinguish selection/range tables from ordinary value collections. Verify the actual type and empty-table semantics; do not assume a literal list is accepted in every operand position.
- Check `ASSIGN`, `CAST`, `REF TO`, `GET REFERENCE`, and field-symbol use for assigned/bound state and safe casts before dereferencing. A generic data reference can compile while failing for a runtime type.
- For substring offsets and lengths, verify character versus byte semantics and boundary handling. For numeric text, packed numbers, decfloat, and floating point, verify conversion and comparison rules rather than assuming ordinary integer behavior.

## SQL and internal tables

- Verify Open SQL syntax against target release, including host variable escapes (`@`), comma-separated select lists, expressions, joins, subqueries, grouping, and client handling where relevant. Check that selected fields and associations exist in the target system.
- For `SELECT SINGLE`, verify that the WHERE condition identifies the intended row. A syntactically valid query can still return an arbitrary business row.
- For `FOR ALL ENTRIES`, inspect the empty driver case, driver duplicates, matching field types, and whether the resulting semantics match the requirement.
- Check `READ TABLE`, `LOOP`, `SORT`, `DELETE ADJACENT DUPLICATES`, `BINARY SEARCH`, `COLLECT`, and table key declarations against the table category, sort order, uniqueness, and access path.
- Check `sy-subrc` or explicit result handling immediately after statements whose result matters; ensure an intervening statement does not overwrite it.
- Check `MODIFY`, `UPDATE`, `DELETE`, and `INSERT` for the intended database or internal-table target, key, affected-row result, and error path. Similar statement names have different semantics in the two contexts.
- Treat `SELECT *`, `SELECT` in a loop, dynamic SQL, and unbounded reads as investigation triggers. Report a defect only with a concrete failure or material cost.

## Classic ABAP and migration

- Review `FORM`/`PERFORM`, function modules, includes, selection screens, dynpros, BDC, and update tasks in their actual execution context. Preserve calling conventions and screen/transaction state when modernizing.
- For source-assigned selection-screen labels such as `%_s_matnr_%_app_%-text = 'Material'.` in `INITIALIZATION`, verify the generated component name, target-release syntax, first display and repeat display, and required languages on the actual report. Do not mistake such a label assignment for a selection text stored in the program text pool.
- For obsolete or discouraged statements, distinguish a valid legacy construct from a compile error. Suggest migration only when it improves the requested code path and the target release supports the replacement.
- Check implicit work areas, header lines, `OCCURS`, `TABLES`, and untyped parameters for hidden state or conversion problems; never label them invalid merely because newer style exists.

## Object and framework syntax

- Verify class/interface visibility, method signatures, parameter directions, exceptions, `RAISING`, and redefinitions from the target system. Ensure calls handle mandatory parameters and relevant exception behavior.
- For CDS, check entity kind, keys, associations/cardinality, path expressions, annotations, DCL, and release-specific syntax in their actual source context.
- For RAP, check behavior definition/implementation contracts, action parameters, determinations, validations, reported/failed structures, locks, authorization, and save phase restrictions.
- For AMDP, check database procedure signature, SQLScript type mapping, dependencies, client handling, and platform/version constraints.

## Review outcome

Classify each observation as: syntax error proven by target-system check; semantic defect supported by code and system evidence; release-dependent risk requiring a specific check; or style suggestion. Do not call a style preference a syntax error.

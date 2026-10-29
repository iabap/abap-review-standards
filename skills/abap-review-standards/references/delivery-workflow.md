# From requirement to deliverable

Use this workflow for implementation and substantive refactoring. Scale the artifacts to the change: a small fix may need only a few sentences and a focused diff. Read engineering.md, syntax-review.md, and the relevant framework reference before implementing. The user's authorized scope determines which operations may run.

## 1. Define observable acceptance

Restate the business event, inputs, outputs, selection conditions, expected volume, and failure behavior. Specify detail keys and grain; summary grouping and reconciliation rules; abnormal combinations; rounding, currency/unit, language and date semantics. For jobs and interfaces, define duplicate delivery, partial success and restart behavior. Identify the caller that owns the LUW. Ask only for missing decisions that change correctness; proceed with independent discovery while waiting. Do not turn an unresolved business assumption into code.

Write a short acceptance table: case, input/state, expected detail/summary/error, and how to check it. Include empty input, missing reference, duplicate key, boundary values, and a representative success case where relevant.

## 2. Establish the target and baseline

Confirm the selected environment/client and permitted operations. Read the actual release/language version, full changed objects, callers and required signatures/DDIC. Record evidence as system-verified, code-inferred or not verified. Preserve a comparable baseline and identify existing local/inactive changes. For each new object, establish its package and transport/local-object choice before a SAP write. Do not infer execution capability from a source-read tool; a class-run adapter is not an arbitrary method executor.

## 3. Design the smallest complete change

Select the [object-specific profile](development-profiles.md) and apply its architectural and interaction defaults before coding. In particular, report/interface reuse and ALV selection behavior require explicit design beyond syntax review.

Describe data flow from input through authorization, selection, business rules and output. State join cardinality, table keys, row bounds, error propagation, lock/LUW ownership and cleanup where they matter. Reuse verified project APIs. Keep calculation reusable and presentation separate when practical; avoid frameworks introduced only for a small change. Specify a meaningful verification path before coding.

## 4. Implement and inspect

Work in coherent, reviewable increments. Read the relevant reference rather than relying on its filename. Use only verified APIs and syntax appropriate to the target. Compare the diff with the acceptance cases and preserved public contract. Check error paths, authorization, SQL volume, lock lifetime and transaction boundaries. Keep one writer per repository object; another Agent must not edit the same object concurrently.

## 5. Verify behavior, then regressions

Use authorized target syntax/ATC checks and fix actual diagnostics. Compilation alone does not establish business correctness. For reports, execute the real typed implementation through an available, authorized entry point; do not substitute dynamic parsing of the report source or automatically generated unit tests for result inspection. Do not run mutating code or access business data merely because a syntax/review task was authorized.

For an authorized result test: compare detail rows at their business grain, independently recompute summaries by currency/unit and grouping key, reconcile totals and rejected rows, and inspect abnormal fields/combinations. Include no-data and failure cases. Use fixtures when live data access is unavailable; label the remaining gap. Add ABAP Unit/CDS regression coverage for meaningful deterministic rules or discovered defects where useful. A controlled adapter must call the same implementation, with bounded output and known side effects.

## 6. Correct failures using evidence

1. Capture the smallest reproducing input/state, exact sanitized diagnostic, affected object and expected/actual result.
2. Locate the failing layer: connection/identity, capability/version, syntax/type, dependency/authorization, business calculation, transaction/lock, or performance.
3. Verify the suspect dependency or assumption. Form a specific explanation and make the smallest correction it supports.
4. Repeat the failing case, then the affected success/boundary cases and necessary regression checks. Update the acceptance table with actual results.
5. If the same failure recurs without new evidence, stop blind retries and gather the missing diagnostic. For uncertain SAP writes, read back state before retrying; for object locks, coordinate with the owner rather than forcing release.
6. If verification remains blocked, deliver the diff, evidence, exact remaining check and blocker. Mark the result incomplete; do not report an activation, test or runtime success that did not occur.

## 7. Deliver with a completion record

Use the [delivery template](implementation-templates.md) and map the applicable [rule IDs](agent-contract.md) to source/objects and actual checks. Identify deviations, non-applicability and unverified items explicitly. Reading the rules or producing an object list is not runtime evidence.

Report changed objects and purpose; target and evidence status; acceptance results; syntax/ATC/test results actually obtained; unresolved issues; package/transport and inactive/active state where relevant; deployment dependencies and rollback method. Release/transport/deployment actions require their own authorization. Completion means the agreed acceptance is supported by evidence, or the user receives an explicit incomplete status and precise next action.

## Complete example and exercise

Read [the paired example](delivery-example.md) and [the full ABAP report](../examples/z_demo_delivery.abap). It demonstrates detail, summary, rejection and correction checks using synthetic in-memory input. It does not certify any target SAP system.

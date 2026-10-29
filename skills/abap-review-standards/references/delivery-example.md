# Complete example: inspect details, totals and rejected rows

The local built-in types in this isolated teaching fixture are an explicit demonstration exception. Production business fields follow the [DDIC element/domain rule](ddic-modeling.md) and [naming profile](naming.md); do not copy these fixture types as production modeling defaults.

Source: [z_demo_delivery.abap](../examples/z_demo_delivery.abap). This is a complete classic executable report with a local typed service and synthetic input; it has no database, external API, commit or transport calls. It is a portable teaching fixture, not a production financial algorithm. The source was not compiled or executed in a target SAP system during publication. Verify the target's classic-report support and syntax before an authorized install/run; it is not an ABAP Cloud class-run example.

## Requirement and decisions

Return accepted details, totals per currency and rejected rows. IDs are unique across all accepted rows, including across currencies. The first valid row wins; a rejected row does not reserve its ID. Allow negative amounts as corrections. Only USD/EUR with fixed two-decimal values are supported in this fixture. An empty ID, unsupported/empty currency or duplicate accepted ID rejects that row, with validation precedence in that order. Missing ID takes precedence over currency validation. There is no cross-currency grand total. Input is bounded to this fixture; a production amount range, volume limit, currency decimals and overflow policy require explicit design.

## Acceptance oracle (expected, not executed)

| Case | Expected result |
| --- | --- |
| Built-in five rows | Accepted IDs 0001, 0002, 0003; USD 80.00; EUR 50.00 |
| Duplicate fourth row | Position 4, ID 0001, DUPLICATE_ID; 999.00 excluded |
| Empty currency fifth row | Position 5, ID 0004, UNSUPPORTED_CURRENCY; 5.00 excluded |
| Empty input | All three output tables empty |
| Empty ID | MISSING_ID and no contribution to details/totals |
| Same ID in USD and EUR | Second valid occurrence rejected |
| Invalid first row followed by valid same ID | Valid occurrence accepted |
| Two calls to evaluate | Outputs reset; no accumulation from previous call |

The fixture checks 5 input rows = 3 accepted + 2 rejected. Independently compute USD as 100.00 - 20.00 = 80.00 and EUR as 50.00. Compare the actual returned tables, including rejection positions, before checking presentation. WRITE formatting depends on user locale; compare numeric values, not decimal separators or spaces.

## Run and repair

In an approved development environment, have the operator choose a non-conflicting report name, package and transport/local-object option. Create only when authorized, run the target syntax check, then activate/execute only within the granted scope. For an offline review, inspect the source and expected results and report the missing target verification.

Exercise: if a changed implementation drops the currency grouping, use a controlled fixture with the same ID pattern and two currencies. Record that the actual output merged currencies, inspect the summary key and update point, restore the currency key and rerun the built-in fixture. Then rerun duplicate-ID, negative-amount, empty-input and repeated-call cases. Do not present this exercise as an observed defect in the published source. A syntax failure should be repaired using the target diagnostic, without silently changing the business oracle.

Delivery record: actual SID/client/release; report name and source revision; expected versus observed details/totals/issues; syntax result; authorized activation/execution state; remaining gaps; transport and baseline rollback. No successful target results are supplied by this example.

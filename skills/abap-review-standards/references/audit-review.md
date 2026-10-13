# Code audit and quality review

Review the changed behavior and its call path. A finding needs a triggering input or state, a reachable path, and a concrete impact. Use a tight source location and distinguish `system-verified`, `code-inferred`, and `not verified` evidence.

## Audit checklist

- **Authorization and data exposure:** check backend authorization at the actual entry point and organization scope; trace untrusted input into dynamic SQL, paths, URLs, commands, HTML, RFC destinations, and logs. Do not infer authorization from a UI restriction.
- **Data correctness:** verify keys, joins, cardinality, client, language, validity dates, amount/currency and quantity/unit pairs, conversion, rounding, and empty versus missing semantics.
- **Transactions:** identify LUW owner, `COMMIT WORK`/`ROLLBACK WORK`, update task, enqueue/dequeue, partial success, retries, and idempotency. Reusable code should not commit a caller's transaction without an explicit contract.
- **Error paths:** check exceptions, `sy-subrc`, BAPI return tables, RAP failed/reported responses, RFC/HTTP status, locks, and cleanup. Empty catches and success messages after partial failure need scrutiny.
- **Performance:** inspect query selectivity and row bounds, database work inside loops, `FOR ALL ENTRIES`, internal table keys, buffering, and remote-call fan-out. Measure material claims with SQL Monitor, ST05, SAT, or request statistics when permitted.
- **Interfaces:** verify parameter directions, optionality, encoding, serialization, length and precision limits, pagination, timeout, duplicate delivery, and backward compatibility.
- **CDS/RAP/OData:** inspect DCL and privileged access, association cardinality, behavior implementation, lock and authorization declarations, service exposure, metadata, action side effects, and actual UI or API behavior.

## Evidence and severity

Use P0 for immediate widespread loss or compromise; P1 for likely incorrect postings, corruption, authorization bypass, or critical runtime failure; P2 for bounded functional defects, material performance or concurrency risk; P3 for low-impact robustness with a concrete payoff. If the impact cannot be established, describe a question or test gap instead of assigning a defect severity.

Validate with the narrowest checks that can falsify the finding: target-system syntax check, ATC with the project's variant, ABAP Unit/CDS tests, service request tests, or runtime diagnostics as appropriate. Do not claim a successful activation or execution from static inspection.

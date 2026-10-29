# Choose a development profile before coding

Select the object type and read its profile before designing the implementation. Record the chosen defaults in the short design. These are configurable engineering defaults, not ABAP syntax requirements or proof of target API availability. The task, established project conventions and target platform take precedence; explain material departures.

| Development type | Default design questions and reference |
| --- | --- |
| Classic report / operational ALV | Apply [report and ALV profile](report-alv.md): procedural presentation shell, reusable typed processing, detail/summary contract and explicit selection buttons. |
| RFC / HTTP / other interface | Use a typed reusable service, thin protocol adapter, explicit validation/authorization, structured errors, duplicate/retry and LUW contract. Read engineering.md and audit-review.md. Do not require a GUI or parse report output. |
| Background job / batch | Headless entry, bounded packages, progress and diagnostic logs, restart/checkpoint and idempotency where writes require them. Read engineering.md and delivery-workflow.md. |
| Enhancement / BAdI / exit | Preserve framework signature and caller-owned LUW; verify invocation context, filters and side effects. Read system-grounding.md and audit-review.md. |
| CDS / RAP / OData | Follow framework lifecycle, authorization, transaction and service contracts in cds-rap.md. Do not apply classic ALV defaults to these objects. |
| DDIC / shared type | Verify keys, domain/length/decimals, consumer compatibility and activation dependencies using system-grounding.md. |

Only the classic-report habits have been explicitly selected here. The other rows route to existing engineering guidance; they do not assert that the user previously adopted a detailed template for each type. Extend profiles from confirmed project experience, keeping customer objects and system facts outside the portable Skill.

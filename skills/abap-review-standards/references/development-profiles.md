# Choose a development profile before coding

Select the object type and read its profile before designing the implementation. Record the chosen defaults in the short design. These are configurable engineering defaults, not ABAP syntax requirements or proof of target API availability. The task, established project conventions and target platform take precedence; explain material departures.

Apply [rule levels and conflict handling](agent-contract.md); established project style does not silently override mandatory requirements. Use [structural templates](implementation-templates.md), [results/actions/compatibility](business-operations.md) and relevant [selection/configuration/file conventions](input-output.md) across the profiles below.

| Development type | Default design questions and reference |
| --- | --- |
| Classic report / operational ALV | Apply [report and ALV profile](report-alv.md): procedural presentation shell, reusable typed processing, detail/summary contract and explicit selection buttons. |
| Ordinary FM / function group | Apply [FM conventions](function-modules.md): direct procedural assignments for small tasks, group-local classes for complex rules, global objects when cross-program reuse requires them. |
| RFC / HTTP / JSON interface | Read [interface/JSON conventions](interface-json.md) and the FM profile where applicable; define field states, naming, errors and real caller examples. |
| Background job / batch / shared state | Apply the recommended [batch/retry/state checks](batch-state.md), scaled to side effects and volume. |
| File import / export | Follow [input/output conventions](input-output.md): schema, formats, limits, validation/execution separation, duplicate handling and export scope. |
| Enhancement / BAdI / exit | Preserve framework signature and caller-owned LUW; verify invocation context, filters and side effects. Read system-grounding.md and audit-review.md. |
| CDS / RAP / OData | Follow framework lifecycle, authorization, transaction and service contracts in cds-rap.md. Do not apply classic ALV defaults to these objects. |
| DDIC / shared type | Follow [DDIC modeling](ddic-modeling.md) and [naming](naming.md): element/domain references for elementary business fields, keys, semantic references, technical settings and safe activation/migration. |

Report, FM organization, interface contracts and practical result-validation habits are adopted defaults. DDIC elementary field element/domain references are an explicit modeling requirement; naming patterns are fallbacks to established project conventions. Batch/retry/cache rules are engineering recommendations. Enhancement and framework rows route existing guidance without claiming a detailed historical project template. Target verification, package/transport choice, baseline readback and truthful completion evidence apply across types through engineering.md, system-grounding.md and delivery-workflow.md. Extend from confirmed experience and keep customer objects/system facts outside the portable Skill.

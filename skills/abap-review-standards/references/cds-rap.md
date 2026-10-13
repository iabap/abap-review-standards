# CDS, RAP, OData, and Fiori Elements engineering

Use this reference for CDS data models, DCL, RAP behavior, service exposure, and generated UIs. Confirm supported syntax, annotations, and provider contracts in the target release.

## Model and access control

- Choose keys from stable business identity; a technical key does not establish business meaning. Verify association cardinality against actual data rules and consumers.
- Keep reusable semantics in interface layers and consumer-specific exposure in projections. Preserve currency/unit references, language, client, time zone, validity, and conversion semantics.
- Check calculated elements, paths, filters, and authorization joins for material performance effects. Avoid exposing technical or sensitive fields merely because they exist.
- State whether DCL is intended, inherited, bypassed, or absent. Verify roles and authorization objects before claiming protection. Review any privileged access boundary explicitly.

## Behavior and service

- Keep root/child identity, composition, locking, authorization, ETag, and draft strategy consistent between interface and projection behavior.
- Place determinations and validations where required data exists and ordering cannot create unintended effects. Check numbering, local mode, save sequence, additional save, and external calls.
- For actions, verify input, result cardinality, feature control, authorization, side effects, failed/reported messages, and refresh behavior. Design compensation or idempotency for irreversible external effects.
- Activation establishes syntax and dependency consistency, not service usability. When runtime testing is authorized and in scope, exercise list/filter/sort/page, object and nested navigation, create/update/delete, custom actions, messages, draft, authorization, concurrency, and refresh; then inspect fresh Gateway/application logs and dumps.

Record exactly which paths ran and which remain unverified.

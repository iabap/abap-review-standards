# Target-system grounding

Use this reference whenever a conclusion depends on a specific SAP system. The configured read-only discovery tool is the source of truth for that system; its name and availability vary by environment.

## Evidence labels

- `system-verified`: exact object read, metadata, test, or diagnostic from the identified target system and client. Name the system/client and evidence.
- `code-inferred`: supported by source or a supplied artifact, without target-system confirmation of activation, release, configuration, or runtime state.
- `not verified`: a required system fact or check could not be established. State why and the narrow manual check needed.

Documentation, memory, comments, and naming conventions are not `system-verified` evidence.

## Verify when correctness depends on it

- DDIC existence, keys, includes/appends, field types, lengths, decimals, conversion exits, domains, and check tables.
- Class/interface visibility, static or instance methods, parameter directions and optionality, return types, exceptions, and release status.
- Function module signature, exceptions, update-task behavior, remote enablement, and availability.
- CDS entities, elements, associations, cardinalities, parameters, annotations, access control, provider contracts, and dependencies.
- RAP root/child composition, behavior operations, draft state, locking, authorization, actions, service definitions/bindings, and protocol version.
- BAdI definitions, filters, methods, implementations, and active state when an enhancement is relevant.

For ARC-1, resolve the route from the request and the current Agent's effective configuration as described in [arc-1.md](arc-1.md); ask only when ambiguous or conflicting, not whenever backend SID/client is absent. Do not require a second ADT connection solely to confirm SID/client. Verify release and language version when conclusions depend on them; keep configured routing distinct from system-verified backend facts. Search exact names, read definitions, and expand dependencies only as needed. If access fails, give the exact ADT, SE11, SE24, SE37, or service-binding check needed; do not fill gaps by guessing. Read-only discovery does not authorize data preview, free SQL, execution, activation, or transport changes.

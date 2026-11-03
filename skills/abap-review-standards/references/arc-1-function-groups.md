# ARC-1 function-group creation runbook

FUGR is a function group's container; FUNC is a contained module. Use only for authorized creation/diagnosis, with the currently exposed tool schema. This guide grants no write, activation or transport permission. Official tools documentation reviewed 2026-11-03; target compatibility is not certified.

## 0. Establish prerequisites

Confirm environment/client, write scope, package for each new object and the chosen modifiable transport; never silently default to $TMP. Record the actual Agent-launched ARC-1 command/version and target SAP components. Check FUGR/FUNC create, group and required processingType capability in the live schema.

Search exact group/FM names and read existing objects before creation. Empty search is not conclusive absence when permissions, errors or caps interfere. Verify an existing group's package/content/ownership before reuse. Do not overwrite an existing FM or recreate an uncertain/inactive object. Never abandon the RFC contract, switch architecture or choose random new names merely because creation failed.

## 1. Create the group separately

## Recorded successful path: adapting to discovery-declared v2

Historical execution records show a SAP_BASIS 755 backend rejected default FUGR creation with the same 400. Its /sap/bc/adt/functions/groups discovery collection explicitly advertised app:accept application/vnd.sap.adt.functions.groups.v2+xml. With the full XML shape below, v3 still failed; keeping that XML and using discovery-declared v2 succeeded, followed by recorded group readback and activation. This used ARC-1's lower-level createObject client, not automatic adaptation by default SAPWrite.

This is evidence for that backend, not all 755 releases. It does not establish that every extra XML attribute is required, or that a newly requested object has now been created.

1. Obtain the actual collection app:accept through an allowed read-only discovery facility and preserve sanitized evidence; inspect an existing group's metadata as shape reference. If the tool does not expose discovery, request an authorized diagnostic channel, not invented tool parameters.
2. If discovery declares v2 and the running connector hardcodes v3, classify the problem as connector contract adaptation. Do not keep changing description language or repeat identical minimal requests.
3. Compare the recorded XML shape below. Replace group, Chinese description, package name/URI and language with confirmed values. Do not copy server-owned author/system/timestamp/version attributes. This is a fictitious template, not executable as supplied.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<group:abapFunctionGroup
  xmlns:group="http://www.sap.com/adt/functions/groups"
  xmlns:adtcore="http://www.sap.com/adt/core"
  xmlns:abapsource="http://www.sap.com/adt/abapsource"
  adtcore:name="ZFG_DEMO"
  adtcore:type="FUGR/F"
  adtcore:description="接口服务示例"
  adtcore:language="ZH"
  adtcore:masterLanguage="ZH"
  abapsource:fixPointArithmetic="true"
  abapsource:activeUnicodeCheck="true">
  <adtcore:packageRef
    adtcore:name="ZDEMO"
    adtcore:type="DEVC/K"
    adtcore:uri="/sap/bc/adt/packages/zdemo"/>
</group:abapFunctionGroup>
```

4. Address /sap/bc/adt/functions/groups using the client's confirmed transport handling and the target's verified media contract. A v2 Content-Type is not a SAPWrite parameter unless the actual schema exposes it; do not hide headers in source/description or invent JSON arguments.
5. Prepare a reversible connector compatibility fix, or an explicitly authorized lower-level adapter retaining existing authentication and safety checks. createObject is an internal, version-dependent signature: inspect the installed implementation. Do not publish an arbitrary-POST bypass script or bypass target/package/transport/lock/write controls. Without authorization for this operation, deliver the proposed fix and needed action before any lower-level write.
6. After reviewing the compatibility correction, make one evidence-supported validation only if creation remains authorized and object absence is established. Read back FUGR before continuing to FUNC. On failure retain sanitized body/media type/response and stop.

This gives concrete diagnosis/adaptation work after identical retries stop. Stopping blind retries does not mean abandoning delivery; applying an evidence-supported contract correction is distinct from repeating the failed request.

Documentation template only; replace every placeholder with verified values:

```json
{
  "action": "create",
  "type": "FUGR",
  "name": "<CONFIRMED_UPPERCASE_GROUP>",
  "description": "<Chinese purpose>",
  "package": "<CONFIRMED_PACKAGE>",
  "transport": "<CONFIRMED_REQUEST>"
}
```

For an explicitly chosen local object, omit transport as the current tool requires; no empty/null/placeholder request. Omit group, processingType, parameters, source and include at this step. Do not construct XML or substitute FUGR/F in this template; that is the connector's backend type.

Immediately search/read back SAPRead(type="FUGR", name=actualName); inspect identity, package, structure and available state. Success followed by failed readback means persistence may have succeeded but verification is incomplete: do not recreate. Errors/timeouts also require readback before another write.

## 2. Create the FM only after verifying its group

Verify signature types/service method first. The following is a field map, not executable source:

```text
SAPWrite(
  action="create", type="FUNC",
  name=<confirmed uppercase FM>, group=<verified group>,
  description=<Chinese purpose>, transport=<confirmed request>,
  processingType="rfc",       remote interfaces only
  parameters=<verified signature>,
  source=<complete source required by the actual tool>
)
```

Ordinary modules use normal/default as appropriate. Remote interfaces need the RFC naming token AND verified remote enablement. The FM inherits the group package; normally omit package, or pass the exact inherited value. Processing attributes are metadata; source updates do not set remote/update semantics. Current documentation applies processingType on create; verify a supported route before changing an existing module's attributes.

Read back SAPRead(type="FUNC", name=actualName, group=actualGroup, includeSignature=true). Check source, signature, directions/types and processing properties. If a property cannot be read, supply the precise ADT/SE37 check rather than claiming verification. Syntax/activation and state readback require applicable authorization. Do not invoke a side-effecting FM just to test creation.

## 3. Add structural includes/local classes only if needed

Use the actual INCL + group tool and L<GROUP>/namespace naming rules. Do not manually create the function-pool main program to fake a repaired group. Definitions and CLASS DEFINITION belong in a definition include; CLASS IMPLEMENTATION belongs in an implementation include, respecting TOP constraints.

Read the real main program after include creation and check linkage/order before activation. Some backends do not link automatically; avoid duplicate insertion. A created include is not evidence it is compiled. Link changes require authorization and a baseline.

## 4. Diagnose failures by state and evidence

| Outcome | Next step |
| --- | --- |
| 400: Data is invalid and could not be converted | Retain complete sanitized ADT message, minimal arguments and versions. Read back persistence; verify name/description/package/request constraints and connector/backend protocol. The sentence alone does not identify a cause or prove unsupported FUGR. |
| 403 / explicit denial | Distinguish authorization from connector policy. Report the denied operation; no alternate connection, free SQL or temporary program bypass. |
| 404 / 405 / 415 | Check endpoint, discovery, supported method/media type and release; status alone does not prove absent object. |
| 409 / 423 / exists / lock conflict | Read existing object/holder state; coordinate, preserve drafts, no deletion/forced unlock. |
| 500 / timeout / reset | Outcome unknown: read back group/FM before considering a retry. |
| Saved, but signature/property/activation failed | Record phase results, read saved state and correct the failed phase; do not recreate the group. |

If an approved diagnostic channel provides logs, capture URL, Content-Type and sanitized error body, never authentication headers/tokens. The documented group create uses POST /sap/bc/adt/functions/groups with FUGR/F and application/vnd.sap.adt.functions.groups.v3+xml. This is diagnostic context, not permission for raw HTTP or speculative v1/v2/v3 substitutions.

Discovery absence may reflect permissions or failed probing, not universal backend incapability. Separate those cases. If a correct minimal request still fails, compare actual release notes/implementation and obtain administrator/ADT/SE80 verification. Upgrade only under an authorized update workflow preserving connections.

## 5. Retry and completion limits

After the first failure, read back. Retry once only after a specific evidence-supported correction, if original creation authorization still applies and object state permits it. Repeated identical errors, unknown state or missing diagnostics stop further writes and require diagnosis/manual verification. No delete/recreate, direct system-table/TADIR edits or temporary repair programs as bypasses.

Deliver: target and actual versions/package/request; original or explicitly changed architecture; separate FUGR and FUNC persistence states with evidence; signature and remote-property verification; include linkage/syntax/activation results; sanitized error, correction, retry count and exact next action. Group existence alone does not deliver an RFC; source save alone does not prove activation or processing attributes.

Source: [ARC-1 tools reference](https://docs.arc-1-mcp.com/tools/).

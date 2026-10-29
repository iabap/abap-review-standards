# ARC-1 development capability map

This is a human-readable comparison snapshot, not an Agent tool-selection rule. Agents should use the running ARC-1 schema and target-system response. The current tool description and installed version determine the connector contract; target release, ADT discovery, authorization, and safety gates determine whether a call works. If they disagree with this map, report the difference and do not assume the mapped action succeeds. Do not bypass a denied or unavailable operation through SQL, RFC, SAP GUI automation, or another connector. A SAP GUI capability is a human Workbench route, not permission for the Agent to use it.

Legend: **Yes** = documented ARC-1 operation; **Conditional** = release/service, backend, or gate dependent; **No documented route** = do not promise ARC-1 can create/edit it. SAP GUI column refers to classic on-prem ABAP Workbench with suitable authorization; it does not describe ABAP Cloud.

| Development task | SAP GUI Workbench | ARC-1 route | Agent decision |
| --- | --- | --- | --- |
| Find objects and read source, signatures, DDIC/CDS metadata | Yes (SE80/SE38/SE24/SE37/SE11) | **Yes:** `SAPSearch`, `SAPRead`, `SAPContext`, `SAPNavigate` | Read exact object and dependencies; distinguish source evidence from backend facts. |
| Create/edit reports, includes, classes, interfaces and methods | Yes | **Conditional:** `SAPWrite(create/update/edit_method/add_method/...)` | Check object type, package, transport, lock, write gate and readback. |
| Create/edit function groups and function modules | Yes (SE80/SE37) | **Conditional:** `SAPWrite` with `FUGR` then `FUNC`; `SAPRead`/`SAPActivate` | Connector and target ADT versions matter; read group structure after create. |
| Create/edit DDIC tables, structures, data elements, domains, table types, lock objects | Yes (SE11) | **Conditional:** `SAPRead`, `SAPWrite` by advertised type, `SAPManage` for packages | Check exact subtype and target service; a generic `TABL` label does not prove table creation. |
| Create/edit CDS, DCL, RAP behavior, service definitions/bindings and metadata extensions | Where supported, often via ADT rather than classic SAP GUI | **Conditional:** `SAPRead`, `SAPWrite`, `SAPActivate`, `SAPManage(features)` | Apply target release and language-version gates; service publication is a separate action. |
| Selection-screen source and labels assigned in `INITIALIZATION` | Yes (SE38/SE80) | **Conditional:** `SAPWrite(PROG)` source, `SAPRead(SYNTAX)` | Source-first classic-report option; verify generated label name and visible result. |
| Program text symbols, selection texts, list headings | Yes (text elements) | **Conditional:** `SAPRead(TEXT_ELEMENTS)`; `SAPWrite(edit_text_symbols, textPart=...)` | Needs ADT text-element service. Read and preserve the entire selected part before replacement. |
| Selection variants | Yes (SE38/SA38) | **Read only where available:** `SAPRead(VARIANTS)` | Do not infer variant creation/editing support from a read tool. |
| Dynpro layout/attributes and GUI status/title/menu design | Yes (SE51/SE41) | **No documented create/edit route** | Agent may edit related ABAP flow logic where supported, but not claim to build the screen or GUI status. |
| Transactions and message classes | Yes (SE93/SE91) | **Conditional:** `SAPRead`/`SAPWrite` for supported `TRAN`/`MSAG` actions | Inspect the running schema and target service before creation or update. |
| Syntax, ATC, ABAP Unit, dumps, traces | Yes (Workbench/ATC/ST22/ST05/SAT) | **Conditional:** `SAPRead(SYNTAX)`, `SAPDiagnose(syntax/atc/unittest/dumps/traces/...)` | Tests and traces can execute workloads; use only when permitted and report exact results. |
| Pretty Printer and local lint | Yes | **Conditional:** `SAPLint(format/lint/get_formatter_settings)` | A local lint result is not target-system compilation. |
| Transports, versions, Git-based repository workflows | Yes (SE09/SE10/version management; Git depends on installed tooling) | **Conditional:** `SAPTransport`, `SAPRead(VERSIONS/diff)`, `SAPGit` | gCTS mutations are not generally available through ARC-1; check backend and gates. |
| SAP GUI interactive debugging, screen painting, BDC recording | Yes (debugger/SE51/SHDB) | **No documented equivalent** | Do not claim an ARC-1 tool can replace the interactive GUI workflow. |
| Business-data preview or free SQL | Yes where authorized | **Conditional and separately gated:** `SAPRead(TABLE_CONTENTS/TABLE_QUERY)` or supported query tool | Not a development prerequisite; never enable or run merely to validate code. |

## Tool and action index

| ARC-1 tool | Typical actions or object types | Use |
| --- | --- | --- |
| `SAPSearch` | object, exact TADIR lookup, source search | Find the real object name/type; capped results are not a full inventory. |
| `SAPRead` | `PROG`, `CLAS`, `FUNC`, `FUGR`, `TABL`, `DDLS`, `TEXT_ELEMENTS`, `SYNTAX`, `VERSIONS`, `COMPONENTS` | Exact read, metadata, draft/source comparison and supported read-only checks. |
| `SAPContext` | `deps`, `impact`, `usages`, `structure` | Intent/dependency context, CDS impact and DDIC include tree; verify exact source afterward. |
| `SAPNavigate` | `definition`, `references`, `completion`, `hierarchy`, `relations` | Native navigation and where-used, subject to coverage limits. |
| `SAPWrite` | `create`, `update`, `edit_method`, `add_method`, `edit_unit`, `edit_text_symbols` and version-specific actions | Authorized repository edits; inspect current schema and read back. |
| `SAPActivate` | `activate`, service `publish_srvb`/`unpublish_srvb` | Activate or publish only after explicit authorization and preflight checks. |
| `SAPDiagnose` | `syntax`, `atc`, `unittest`, `object_state`, `dumps`, `traces`, `odata_perf` and others | Check or diagnose; some actions execute workloads or alter trace state. |
| `SAPLint` | `lint`, `format`, `get_formatter_settings` | Local lint and supported formatter operations. |
| `SAPManage` | `features`, `probe`, package and FLP actions | Inspect optional features; mutations remain separately gated. |
| `SAPTransport` | list/get/check/history and permitted transport mutations | CTS evidence and controlled transport changes. |
| `SAPGit` | `list_repos`, `history`, `objects`, `check`; backend-dependent writes | abapGit/gCTS workflows, with backend-specific limits. |
| `SAPQuery` | documented specialized reads such as saved long text/application log | Specialized content reads; do not assume unrestricted SQL. |

This index names **public tools/actions**, not stable internal TypeScript classes. Inspect the connector's current tool schema for exact parameters. Sources: [ARC-1 tools](https://docs.arc-1-mcp.com/tools/), [ARC-1 release notes](https://docs.arc-1-mcp.com/release-notes/), [SAP Screen Painter](https://help.sap.com/docs/ABAP_PLATFORM_NEW/bd833c8355f34e96a6e83096b38bf192/d1801b50454211d189710000e8322d00.html), [SAP Menu Painter](https://help.sap.com/docs/ABAP_PLATFORM_NEW/bd833c8355f34e96a6e83096b38bf192/d1801ce8454211d189710000e8322d00.html). Reviewed 2026-10-29; version-specific operations must be rechecked when ARC-1 changes.

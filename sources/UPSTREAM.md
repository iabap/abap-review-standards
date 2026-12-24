# Reviewed upstream sources

ARC-1 1.13.2 checked 2026-12-24 against the [release notes](https://docs.arc-1-mcp.com/release-notes/), tool reference and updating guide. Recorded the 1.13.2 read-call denial-of-service fix and safer method edits, plus 1.13.0 function-module/message editing and SAP_BASIS 756+ transport attributes. Reviewed 1.12.0 proxy, CDS blocklist and write-preview behavior. Target SAP behavior was not tested.

ARC-1 1.11.0 checked 2026-11-24 against the [release notes](https://docs.arc-1-mcp.com/release-notes/), tool reference and updating guide. The bilingual connector guide covers the diagnostics security fix, XSUAA migration, service-binding metadata and DDIC edit preconditions. Target SAP behavior was not tested.

ARC-1 1.10.x reviewed 2026-11-10 against the [release notes](https://docs.arc-1-mcp.com/release-notes/), [tool reference](https://docs.arc-1-mcp.com/tools/), [updating guide](https://docs.arc-1-mcp.com/updating/), and [local setup](https://docs.arc-1-mcp.com/local-development/). The connector guide records versioned HTTP, signature, include search, and text-pool checks. SAP target behavior was not tested.

Function-group runbook checked 2026-11-03 against [ARC-1 tools](https://docs.arc-1-mcp.com/tools/): FUGR container creation before FUNC, package inheritance and create-time processingType. Minimal-request/readback/retry gates are local execution guidance; no target SAP create was performed for this review.

DDIC modeling sources reviewed 2026-10-29: [domains](https://help.sap.com/saphelp_snc70/helpdata/en/cf/21ede5446011d189700000e8322d00/content.htm), [currency/quantity references](https://help.sap.com/saphelp_snc70/helpdata/en/cf/21ea5d446011d189700000e8322d00/content.htm), and [existing-field changes](https://help.sap.com/docs/PRODUCT_ID/6f3c662f6c4b1014b3c1f279a90f707f/cf21ec0a446011d189700000e8322d00.html). The mandatory elementary-field element/domain chain and naming fallbacks are adopted project conventions; these sources describe mechanisms, not universal syntax requirements. Check target release and actual definitions.

Core sources checked 2026-10-13; formatting sources reviewed 2026-10-26. Recheck weekly and record substantive changes in commits.

| Source | Purpose |
| --- | --- |
| [SAP ABAP Keyword Documentation](https://help.sap.com/docs/abap-cloud/abap-keyword/abap-programming-language) | Syntax and semantics; select the target release/language version. |
| [SAP ABAP Syntax Overview](https://help.sap.com/docs/abap-cloud/abap-concepts/abap-syntax-overview) | Syntax-check concepts and ADT context. |
| [SAP Clean ABAP](https://github.com/SAP/styleguides/blob/main/clean-abap/CleanABAP.md) | Optional maintainability guidance. |
| [SAP ABAP Code Review Guide](https://github.com/SAP/styleguides/blob/main/abap-code-review/ABAPCodeReview.md) | Review workflow and static-check context. |
| [SAP abap-cleaner](https://github.com/SAP/abap-cleaner) | Optional cleanup profiles and rules; not a syntax authority. |
| [SAP ADT Formatting ABAP Source Code](https://help.sap.com/docs/abap-cloud/abap-development-tools-user-guide/formatting-abap-source-code) | Project-specific Source Formatter / Pretty Printer behavior. |

Other Agent repositories can be added when their owner and URL are known. Do not treat a local Agent output as authoritative ABAP syntax without verification.

ARC-1 optional adapter reviewed 2026-10-26 against [release notes](https://docs.arc-1-mcp.com/release-notes/), [local setup](https://docs.arc-1-mcp.com/local-development/), [updating](https://docs.arc-1-mcp.com/updating/), and [tool reference](https://docs.arc-1-mcp.com/tools/) for the documented 1.9.0 tool surface. Recheck after every ARC-1 release; a documented capability still requires target-system verification.

Human-facing ARC-1/SAP GUI capability comparison reviewed 2026-10-29 against the live [ARC-1 tool reference](https://docs.arc-1-mcp.com/tools/), [SAP Screen Painter](https://help.sap.com/docs/ABAP_PLATFORM_NEW/bd833c8355f34e96a6e83096b38bf192/d1801b50454211d189710000e8322d00.html), and [SAP Menu Painter](https://help.sap.com/docs/ABAP_PLATFORM_NEW/bd833c8355f34e96a6e83096b38bf192/d1801ce8454211d189710000e8322d00.html). It is not a substitute for the running connector schema or target-system checks.

Identity clarification rechecked 2026-10-29: the [ARC-1 tool reference](https://docs.arc-1-mcp.com/mcp-usage/) documents `SAPRead(type="SYSTEM")` as system info, but that response may lack SID/client. A configured `SAP_CLIENT` and an unambiguous MCP entry can route work without per-session user repetition; they are configuration evidence, not independent backend identity. Use a read-only live identity capability if a future ARC-1 release exposes one, and keep the labels distinct.

Installation fast path reviewed 2026-11-03 against [ARC-1 local setup](https://docs.arc-1-mcp.com/local-development/) and [updating](https://docs.arc-1-mcp.com/updating/): reuse a working runtime, select one supported install method, verify executable checksums, and keep update downloads outside startup. Full inventory and development-reference review are deferred.

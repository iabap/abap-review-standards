# Reviewed upstream sources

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

Identity clarification checked 2026-10-26: the ARC-1 tool reference states that `SAPRead(type="SYSTEM")` does not return SID or client. Connection configuration and actual SAP identity require separate checks.

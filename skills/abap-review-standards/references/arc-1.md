# ARC-1 connector guide (optional)

For installation or adding a connection, start with [quick setup](arc-1-setup.md). The sections below are for on-demand management and troubleshooting.
Use this guide only when an agent connects to SAP through ARC-1. The [capability comparison](arc-1-capabilities.md) ([Chinese](zh-CN/arc-1-capabilities.md)) is a human-readable snapshot, not an Agent tool-selection rule. The core ABAP rules work with ADT, SAP GUI, other approved MCP servers, or manual evidence. ARC-1 commands and tool names can change: when upgrading or troubleshooting, check the [release notes](https://docs.arc-1-mcp.com/release-notes/), [local setup](https://docs.arc-1-mcp.com/local-development/), [updating](https://docs.arc-1-mcp.com/updating/), and [tool reference](https://docs.arc-1-mcp.com/tools/) for the installed version. This guide was reviewed against ARC-1 1.13.2 documentation on 2026-12-24; it does not certify a particular SAP release.

## Install and identify the running version

For a local stdio client, install Node.js compatible with the current ARC-1 release and run `npm install -g arc-1@<reviewed-version>`. Check `arc1 --version`. Alternatively configure `npx -y arc-1@<reviewed-version>` without a global install. Use an exact version in repeatable setups; `@latest` can change without a config edit. Docker and release executables are also supported; executables start at ARC-1 1.7.0 and require download/checksum verification. Follow the official setup page for the chosen platform.

Record **both** the installed package version and the executable/command actually launched by each MCP entry. A global npm upgrade does not upgrade a client pinned to `npx arc-1@<old-version>`, a Docker image, or a downloaded executable. Restart the MCP client after a configuration or binary change, then check a safe repository read through that named connection.

## Separate SAP connections and name them unambiguously

Create a separate named MCP entry per target system and client. Use `ARC-<NAME>-<ENV>-<CLIENT>` where `NAME` is a user-chosen stable label such as a company abbreviation (not automatically the SID), `ENV` is `DEV`, `QAS`, or `PRD`, and `CLIENT` is the three-digit SAP client. Prefer uppercase letters, digits, and underscores in `NAME` so the segments remain readable and connections group by name. Fictitious examples: `ARC-ACME-DEV-100` and `ARC-ACME-QAS-200`. If the environment or client is unavailable, use an explicit `UNKNOWN` segment and block writes until resolved; ask the user to choose `NAME` rather than inventing it. If a reliable source supplies the actual SID, record it separately in the local inventory with its evidence; routine routing does not require it. Names are routing hints, never proof of the live destination. Avoid vague names such as `SAP`, `default`, or `ARC1`; do not reuse one label for different targets. If two distinct targets would receive the same alias, report the collision and obtain a distinguishing name before creating another entry. Keep real hosts, usernames, clients, and secrets outside this repository.

## Agent-owned connections, shared local inventory

Each Agent owns its own MCP entries and security settings. Share a naming convention and local inventory, not one Agent's configuration file or credentials. When the user requests a connection inventory, discover only the current Agent's ARC-1 entries within its documented MCP configuration scope (user, workspace, or remote); do not scan another Agent's Skill or MCP directories. Read configs without changing them. For each entry, record the Agent, config scope and local path, current entry name/tool namespace, a suggested canonical alias using the naming pattern above, environment, SID, client, effective launch command and ARC-1 version, credential *source type*, safety gates, evidence for target identity, and last inspection time. Use `UNKNOWN` and `not verified` where evidence is absent; a name or URL does not independently verify SID/client. Flag duplicate destinations under different names, one name pointing to different destinations, and stale/inaccessible entries within the accessible scope. Never read out or copy credential values.

Keep the machine-local index at `~/.abap-review-standards/arc-1-connections.json` (home directory of the current machine, outside the Skill checkout and Git). It is a convenience index, not an authoritative connection config. Limit access to the user, omit passwords, tokens, cookies, full connection strings, and internal hostnames unless the user explicitly needs them locally, and never publish the index. Store a pointer to each live config rather than copying its secret-bearing contents. Update only the current Agent's records and preserve records registered by other Agents, including their last inspection times; write the index atomically to avoid losing concurrent updates. Preserve existing entry names and security switches; map them to canonical aliases in the index. Rename or consolidate an entry only after checking references in that Agent, backing up its config, and obtaining the user's choice for the proposed mapping. Never automatically rewrite another Agent's config.

When asked to **list/show ARC-1 connections**, read the local index and recheck only the current Agent's live configs before reporting. Show a concise table with Agent, current name, canonical alias, DEV/QAS/PRD or `UNKNOWN`, SID/client with evidence status, launched version if known, read/write gates, and inspection time. Mark other Agents' records as last reported by those Agents, not verified in this session; do not inspect their directories or call them stale solely because they were not rechecked. Identify the current Agent's exact config location locally without printing secrets or internal endpoints by default. If no index exists, perform the current Agent's read-only discovery and create one. A successful connection test does not prove target identity; apply the session and write gate below for any SAP work.

Each entry must launch its own ARC-1 process or use a separately configured endpoint. Set `SAP_URL`, `SAP_USER`, `SAP_PASSWORD` or an approved alternative authentication method, and `SAP_CLIENT` for that process using the client's documented config. For stdio, the MCP client's `env` block belongs to the child process; for remote HTTP, configure the already-running server instead. Do not rely on an unspecified working directory to pick a `.env` file. Keep secrets in the host's approved secret store or protected user config, never in a shared Skill or project repository. Give each target a separately controlled credential source and safety policy. Prefer read-only defaults; ARC-1 disables object writes, data preview, free SQL, and transport mutations by default. Do not turn them on just to perform discovery.

For example, a client supporting `mcpServers` may define two entries with the same pinned command but distinct process environments:

```json
{
  "mcpServers": {
    "ARC-ACME-DEV-100": {
      "command": "npx", "args": ["-y", "arc-1@<reviewed-version>"],
      "env": { "SAP_URL": "<DEV_ADT_URL>", "SAP_USER": "<DEV_USER>", "SAP_PASSWORD": "<SECRET_FROM_PROTECTED_CONFIG>", "SAP_CLIENT": "<DEV_CLIENT>" }
    },
    "ARC-ACME-QAS-200": {
      "command": "npx", "args": ["-y", "arc-1@<reviewed-version>"],
      "env": { "SAP_URL": "<QAS_ADT_URL>", "SAP_USER": "<QAS_USER>", "SAP_PASSWORD": "<SECRET_FROM_PROTECTED_CONFIG>", "SAP_CLIENT": "<QAS_CLIENT>" }
    }
  }
}
```

This illustrates routing, not a credential storage recommendation. Adapt the schema to Codex, Claude, Cursor, VS Code, or the relevant MCP client. Do not copy the same `env` block under both names. If a client exposes separate tool namespaces, choose the namespace matching the confirmed connection; a tool call's object name does not change its destination.

## Connection routing and write gate

At the start of a SAP task, resolve the intended route from the user's request, the current Agent's effective MCP entry, and its machine-local inventory. Read the effective `SAP_CLIENT` or equivalent destination setting without exposing credentials; a name or old index alone is insufficient. If the user names an entry (for example, `KD200`) that maps uniquely to one configured client, use it without asking the user to repeat the client. The same applies when the Agent has only one unambiguous entry and the task gives no conflicting target. State the chosen entry, environment, and **configured** client briefly; do not call them backend-verified. For another task or new session, resolve the route again from current context/configuration rather than silently inheriting a previous selection. Ask with a picker or in chat only if multiple entries remain possible, the effective client is absent, the mapping changed, or request and configuration conflict. Do not open a second ADT/SAP GUI connection merely to reconfirm SID/client. Use a live read-only system-identity tool if the installed connector exposes one; record its actual response. `SAPRead(type="SYSTEM")` may return only user/collections, so absence of SID/client there is not a mismatch. A successful object read verifies access to the configured endpoint, not its SID/client. If the backend does not expose identity, retain `configured` / `not backend-verified` labels and continue tasks whose correctness does not depend on those facts. Never invent SID or infer DEV/QAS/PRD from a host label.

Before creating or changing code, recheck the selected entry's effective local destination, configured client, environment mapping, and intended change. An explicit target in the user's request plus a consistent live configuration is enough for routing; missing backend SID/client alone does not trigger another question. Ask if the target is ambiguous, changed, or conflicting; do not write to an unverified or unexpected PRD target. Check the package for each new object, the transport request or local-object choice, request ownership and modifiability, authorization, object lock, and a readback of the active baseline. Keep one writer per SAP repository object; do not retry a lock conflict blindly. After an authorized change, read back the relevant inactive/active object and report what is confirmed. A review request alone grants no SAP write, activation, transport mutation, free SQL, or business-data preview.

## Scheduled updates without connection drift

Schedule a weekly check **outside MCP startup**, for example in Windows Task Scheduler, cron, or an agent automation. The task should: (1) record the version actually used by every named entry and compare it with the official release notes; (2) back up the MCP client config, launchers, and auth/safety settings without publishing their contents; (3) record SHA-256 hashes of connection configuration and launchers; (4) install or stage a **reviewed, exact** ARC-1 version for the relevant install method; (5) restart at a controlled time and verify every named connection with a read-only metadata/object call; (6) compare target identity, client, auth mode, and safety flags with the pre-update record; (7) roll back the binary/config if checks fail and notify the operator. Serialize updates if clients share one executable. Never copy credentials to a repository or print them in job logs.

For global npm, the update command after review is `npm install -g arc-1@<new-reviewed-version>`; verify with `arc1 --version`. For `npx`, change each pinned version in the MCP client config. For a release executable, download and verify `SHA256SUMS.txt`, stop users of the old executable, replace the stable path, and retain the old binary for rollback. Docker uses a pinned image tag. Do not let a background update silently change the SAP destination or enable write/SQL gates. A separate weekly standards-maintenance task may review this guide against ARC-1 releases; it does not replace the local ARC-1 software updater.

### ARC-1 1.13.2 checks

- Upgrade to 1.13.2 for the security fix: a single `SAPLint`, `SAPContext` or `grep` call with read access could previously block or crash the server for all users. No new configuration is required. Review the stricter per-call lint/grep limits; configure rules in `SAP_ABAPLINT_CONFIG` when needed. A source rejected by lint complexity checks may be saved with `lintBeforeWrite=false` only when the change is otherwise reviewed and authorized.
- `edit_method` now refuses edits when it cannot identify every method in local classes, AMDP, or unfinished source. Qualify the method name (for example `lcl_a~run`) or use a reviewed full-source update; inspect the exact diff and read back after any write.
- Principal-propagation calls are faster, but a deleted BTP user's token may continue working until expiry when automatic shadow users are disabled. Immediate revocation requires locking the SAP user and ending sessions.
- ARC-1 1.13.0 adds single-target on-premise function-module edits and message translations, plus transport-attribute tools requiring transport-write permission and SAP_BASIS 756+. Refresh tools after upgrade; check the running schema and target release before relying on any new operation.

### ARC-1 1.12.0 checks

- If the server uses `HTTP_PROXY`/`HTTPS_PROXY`, check that `SAP_URL` has an `http://` or `https://` scheme and that `NO_PROXY` includes SAP when direct access is intended. Test configured CDS reads before upgrading where `SAP_BLOCKED_DATA_SOURCES` is enabled.
- `SAPWrite` source and method edits can support a `dryRun` preview on eligible targets, but preview is not authorization to write and may bypass write/package gates. Do not invoke preview unless the user requested a preview and the tool's current policy allows it. A real write must still be explicitly authorized and follow the normal preconditions.
- New readable object types and operations remain conditional on ARC-1 tool version and backend support. Confirm them from the active tool schema and target system.

### ARC-1 1.11.0 checks

- Prioritize the upgrade for the diagnostics security fix. For XSUAA deployments, upgrade every instance before resuming OAuth traffic and plan one fresh MCP sign-in per user. Refresh the MCP tool list after upgrading.
- When the running schema exposes it, `SAPRead(type="SRVB", include="service_info")` reports publication state, OData versions, URL and entity sets. Verify availability on the selected SAP backend.
- For an authorized `TABL` edit, read with `format="editable"` and pass the returned hash as `expectedSourceHash` when the schema supports it. Review permissions for `edit_content` separately from `update`.

Source: [ARC-1 release notes](https://docs.arc-1-mcp.com/release-notes/).

### ARC-1 1.10.x checks

- When upgrading to 1.10.0 or later from an older version, refresh the MCP tool list. For HTTP deployments, check that the client or proxy sends uncompressed JSON for MCP POSTs. Compressed requests can return HTTP 415. See the [1.10.0 release notes](https://github.com/arc-mcp/arc-1/releases/tag/v1.10.0).
- Starting with 1.10.0, use `SAPRead(type="CLAS", name=..., method=..., methodView="signature")` when the running schema exposes it. This reads the class's own declaration. For inherited or interface methods, read the declaring superclass or interface. A bounded extension result cannot prove that no enhancements exist. For source alone, use `extensions="none"` when supported.
- Starting with 1.10.1, `INCL` and `FUGR/I` searches can find function group includes missed by SAP type filtering. Narrow the query if ARC-1 reports the candidate cap. If the backend lacks the text pool API, ARC-1 cannot check inactive text drafts before legacy program or function group deletion. Ask the user to verify them in SAP GUI before proceeding. See the [1.10.1 release notes](https://github.com/arc-mcp/arc-1/releases/tag/v1.10.1).

## Function groups: version and backend diagnostics

For creation or any failed attempt, first follow the [step-by-step function-group runbook](arc-1-function-groups.md) ([Chinese](zh-CN/arc-1-function-groups.md)). It defines minimal payloads, persistence readback, FM/RFC properties, error branches and a single evidence-supported retry limit. The summary below is not a substitute for that procedure.

An earlier failure to create a function group through ARC-1 is a diagnostic case, not proof that the feature is impossible. Current ARC-1 documentation describes `SAPWrite(action="create", type="FUGR", name=..., package=..., transport=...)`. The FUGR is created first; only then create `FUNC` with an explicit `group`. The function module inherits the FUGR package. For non-`$TMP` groups, provide a suitable transport. Do not enable writes or attempt a create merely to test this guide.

When an authorized creation fails, record the **actual launched ARC-1 version**, target SAP release/client, discovery result for `/sap/bc/adt/functions/groups`, the sanitized HTTP status/ADT message, package, transport state, user authorization, and whether a group shell or inactive draft already exists. Compare the failing version with the current tool reference and changelog; do not assume that a newer ARC-1 can compensate for an unavailable or incompatible SAP ADT service. The documented create route uses the FUGR/F ADT object and v3 group media type; a backend that rejects that contract needs release-specific investigation. A 400/403/404/405/415/500 or uncertain result is not proof that no object was created: search/read the exact group before retrying. Check with ADT/SE80 or a system administrator if ARC-1 cannot read the service. Mark this `not verified` until the target system confirms it.

For group includes, check the installed version and target SAP behavior separately. Structural include names must match the group's namespace and `L<GROUP>` naming rule; the main program may not insert an `INCLUDE` statement automatically on every SAP release. Read the group main program after creation and verify the include linkage before activation. Function-group source/activation and text-pool state may also differ by release. Do not generalize a result from one SAP_BASIS version or one client to another.

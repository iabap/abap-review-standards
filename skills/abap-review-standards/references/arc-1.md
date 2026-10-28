# ARC-1 connector guide (optional)

Use this guide only when an agent connects to SAP through ARC-1. The core ABAP rules work with ADT, SAP GUI, other approved MCP servers, or manual evidence. ARC-1 commands and tool names can change: check the [release notes](https://docs.arc-1-mcp.com/release-notes/), [local setup](https://docs.arc-1-mcp.com/local-development/), [updating](https://docs.arc-1-mcp.com/updating/), and [tool reference](https://docs.arc-1-mcp.com/tools/) for the installed version. This guide was reviewed against ARC-1 1.9.0 documentation on 2026-10-26; it does not certify a particular SAP release.

## Install and identify the running version

For a local stdio client, install Node.js compatible with the current ARC-1 release and run `npm install -g arc-1@<reviewed-version>`. Check `arc1 --version`. Alternatively configure `npx -y arc-1@<reviewed-version>` without a global install. Use an exact version in repeatable setups; `@latest` can change without a config edit. Docker and release executables are also supported; executables start at ARC-1 1.7.0 and require download/checksum verification. Follow the official setup page for the chosen platform.

Record **both** the installed package version and the executable/command actually launched by each MCP entry. A global npm upgrade does not upgrade a client pinned to `npx arc-1@<old-version>`, a Docker image, or a downloaded executable. Restart the MCP client after a configuration or binary change, then check a safe repository read through that named connection.

## Separate SAP connections and name them unambiguously

Create a separate named MCP entry per target system and client. Use `ARC-<LANDSCAPE>-<ENV>-<SID>-<CLIENT>` where `ENV` is `DEV`, `QAS`, or `PRD`, `SID` is the actual system identifier, and `CLIENT` is the three-digit SAP client. Fictitious examples: `ARC-FIN-DEV-XYZ-100` and `ARC-FIN-QAS-XYZ-200`. If an identifier is unavailable, use an explicit `UNKNOWN` segment and block writes until resolved. Names are routing hints, never proof of the live destination. Avoid vague names such as `SAP`, `default`, or `ARC1`; do not reuse one label for different targets. Keep real hosts, usernames, clients, and secrets outside this repository.

## Agent-owned connections, shared local inventory

Each Agent owns its own MCP entries and security settings. Share a naming convention and local inventory, not one Agent's configuration file or credentials. When installing this Skill, discover only the current Agent's ARC-1 entries within its documented MCP configuration scope (user, workspace, or remote); do not scan another Agent's Skill or MCP directories. Read configs without changing them. For each entry, record the Agent, config scope and local path, current entry name/tool namespace, a suggested canonical alias using the naming pattern above, environment, SID, client, effective launch command and ARC-1 version, credential *source type*, safety gates, evidence for target identity, and last inspection time. Use `UNKNOWN` and `not verified` where evidence is absent; a name or URL does not independently verify SID/client. Flag duplicate destinations under different names, one name pointing to different destinations, and stale/inaccessible entries within the accessible scope. Never read out or copy credential values.

Keep the machine-local index at `~/.abap-review-standards/arc-1-connections.json` (home directory of the current machine, outside the Skill checkout and Git). It is a convenience index, not an authoritative connection config. Limit access to the user, omit passwords, tokens, cookies, full connection strings, and internal hostnames unless the user explicitly needs them locally, and never publish the index. Store a pointer to each live config rather than copying its secret-bearing contents. Update only the current Agent's records and preserve records registered by other Agents, including their last inspection times; write the index atomically to avoid losing concurrent updates. Preserve existing entry names and security switches; map them to canonical aliases in the index. Rename or consolidate an entry only after checking references in that Agent, backing up its config, and obtaining the user's choice for the proposed mapping. Never automatically rewrite another Agent's config.

When asked to **list/show ARC-1 connections**, read the local index and recheck only the current Agent's live configs before reporting. Show a concise table with Agent, current name, canonical alias, DEV/QAS/PRD or `UNKNOWN`, SID/client with evidence status, launched version if known, read/write gates, and inspection time. Mark other Agents' records as last reported by those Agents, not verified in this session; do not inspect their directories or call them stale solely because they were not rechecked. Identify the current Agent's exact config location locally without printing secrets or internal endpoints by default. If no index exists, perform the current Agent's read-only discovery and create one. A successful connection test does not prove target identity; apply the session and write gate below for any SAP work.

Each entry must launch its own ARC-1 process or use a separately configured endpoint. Set `SAP_URL`, `SAP_USER`, `SAP_PASSWORD` or an approved alternative authentication method, and `SAP_CLIENT` for that process using the client's documented config. For stdio, the MCP client's `env` block belongs to the child process; for remote HTTP, configure the already-running server instead. Do not rely on an unspecified working directory to pick a `.env` file. Keep secrets in the host's approved secret store or protected user config, never in a shared Skill or project repository. Give each target a separately controlled credential source and safety policy. Prefer read-only defaults; ARC-1 disables object writes, data preview, free SQL, and transport mutations by default. Do not turn them on just to perform discovery.

For example, a client supporting `mcpServers` may define two entries with the same pinned command but distinct process environments:

```json
{
  "mcpServers": {
    "ARC-FIN-DEV-XYZ-100": {
      "command": "npx", "args": ["-y", "arc-1@<reviewed-version>"],
      "env": { "SAP_URL": "<DEV_ADT_URL>", "SAP_USER": "<DEV_USER>", "SAP_PASSWORD": "<SECRET_FROM_PROTECTED_CONFIG>", "SAP_CLIENT": "<DEV_CLIENT>" }
    },
    "ARC-FIN-QAS-XYZ-200": {
      "command": "npx", "args": ["-y", "arc-1@<reviewed-version>"],
      "env": { "SAP_URL": "<QAS_ADT_URL>", "SAP_USER": "<QAS_USER>", "SAP_PASSWORD": "<SECRET_FROM_PROTECTED_CONFIG>", "SAP_CLIENT": "<QAS_CLIENT>" }
    }
  }
}
```

This illustrates routing, not a credential storage recommendation. Adapt the schema to Codex, Claude, Cursor, VS Code, or the relevant MCP client. Do not copy the same `env` block under both names. If a client exposes separate tool namespaces, choose the namespace matching the confirmed connection; a tool call's object name does not change its destination.

## Session and write gate

At the start of **every SAP work session**, ask the user for or confirm the intended environment, SID (or ABAP environment), and client, even when one connection looks obvious. State the selected MCP connection. Inspect that entry's effective SAP URL/client and credential source locally without displaying secrets, then seek independent confirmation of the actual SAP SID/client from the target system through an approved read-only channel (for example, a verified SAP GUI/ADT connection or administrator-provided system information). `SAPRead(type="SYSTEM")` returns the configured/token-derived user and ADT discovery collections; it does **not** return SID or client. `SAPRead(type="COMPONENTS")` can establish installed component releases, not SID/client. Successful source or transport reads prove access, not the destination identity. If SID/client cannot be independently confirmed, mark them `not verified` and stop before any write. A hostname, MCP label, cached result, or prior session is insufficient proof. If the target differs from the active connection, switch to the correctly named connection and verify again.

Before creating or changing code, ask for explicit confirmation of the target system/client and intended change. Check the package for each new object, the transport request or local-object choice, request ownership and modifiability, authorization, object lock, and a readback of the active baseline. On PRD or any unexpected target, stop and ask the user to resolve the mismatch. Keep one writer per SAP repository object; do not retry a lock conflict blindly. After an authorized change, read back the relevant inactive/active object and report what is confirmed. A review request alone grants no SAP write, activation, transport mutation, free SQL, or business-data preview.

## Scheduled updates without connection drift

Schedule a weekly check **outside MCP startup**, for example in Windows Task Scheduler, cron, or an agent automation. The task should: (1) record the version actually used by every named entry and compare it with the official release notes; (2) back up the MCP client config, launchers, and auth/safety settings without publishing their contents; (3) record SHA-256 hashes of connection configuration and launchers; (4) install or stage a **reviewed, exact** ARC-1 version for the relevant install method; (5) restart at a controlled time and verify every named connection with a read-only metadata/object call; (6) compare target identity, client, auth mode, and safety flags with the pre-update record; (7) roll back the binary/config if checks fail and notify the operator. Serialize updates if clients share one executable. Never copy credentials to a repository or print them in job logs.

For global npm, the update command after review is `npm install -g arc-1@<new-reviewed-version>`; verify with `arc1 --version`. For `npx`, change each pinned version in the MCP client config. For a release executable, download and verify `SHA256SUMS.txt`, stop users of the old executable, replace the stable path, and retain the old binary for rollback. Docker uses a pinned image tag. Do not let a background update silently change the SAP destination or enable write/SQL gates. A separate weekly standards-maintenance task may review this guide against ARC-1 releases; it does not replace the local ARC-1 software updater.

## Function groups: version and backend diagnostics

An earlier failure to create a function group through ARC-1 is a diagnostic case, not proof that the feature is impossible. Current ARC-1 documentation describes `SAPWrite(action="create", type="FUGR", name=..., package=..., transport=...)`. The FUGR is created first; only then create `FUNC` with an explicit `group`. The function module inherits the FUGR package. For non-`$TMP` groups, provide a suitable transport. Do not enable writes or attempt a create merely to test this guide.

When an authorized creation fails, record the **actual launched ARC-1 version**, target SAP release/client, discovery result for `/sap/bc/adt/functions/groups`, the sanitized HTTP status/ADT message, package, transport state, user authorization, and whether a group shell or inactive draft already exists. Compare the failing version with the current tool reference and changelog; do not assume that a newer ARC-1 can compensate for an unavailable or incompatible SAP ADT service. The documented create route uses the FUGR/F ADT object and v3 group media type; a backend that rejects that contract needs release-specific investigation. A 400/403/404/405/415/500 or uncertain result is not proof that no object was created: search/read the exact group before retrying. Check with ADT/SE80 or a system administrator if ARC-1 cannot read the service. Mark this `not verified` until the target system confirms it.

For group includes, check the installed version and target SAP behavior separately. Structural include names must match the group's namespace and `L<GROUP>` naming rule; the main program may not insert an `INCLUDE` statement automatically on every SAP release. Read the group main program after creation and verify the include linkage before activation. Function-group source/activation and text-pool state may also differ by release. Do not generalize a result from one SAP_BASIS version or one client to another.

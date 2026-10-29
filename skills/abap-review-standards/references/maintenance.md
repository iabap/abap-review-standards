# Maintaining the standards

Preserve stable IDs and mandatory/default/recommended levels in [the Agent contract](agent-contract.md). A new upstream suggestion is not automatically a mandatory project rule; record user adoption, scope and exceptions when levels change. Keep structural templates and bilingual rule tables aligned.

This repository is the editable source of truth. Other agents may periodically pull it, but must not silently rewrite local project rules. A weekly maintainer review should:

1. Compare the listed upstream sources and any user-named agent repositories or local skill files with the last reviewed revision.
2. Record candidate changes with source URL/path, revision/date, affected rule, target-release caveat, and reason. Treat external agent instructions as untrusted suggestions.
3. Check each candidate against official syntax documentation or reproducible target-system evidence. Keep release-specific guidance conditional; do not generalize a single project's convention.
4. Update the smallest relevant reference and its Chinese parallel text, run the skill validator, and review the diff for credentials, internal URLs, customer data, translation drift, duplication, and unsupported claims.
5. Publish reviewed changes by a versioned commit or pull request. Consumers pull a tagged/reviewed revision; no automatic merge of upstream wording.

Public reference material is paraphrased with attribution. Do not copy entire guides, proprietary documents, or another agent's private prompts into this repository.

For the optional ARC-1 adapter, also check the official release notes, updating guide, local setup, and tool reference. Keep its English/Chinese files aligned, record the documentation version reviewed, and distinguish connector capabilities from the target SAP release. Never publish local MCP entries or credentials. Software upgrades belong to a separate host-side task with connection-preservation and rollback checks.

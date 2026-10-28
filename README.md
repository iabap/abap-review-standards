# ABAP Review Standards

Portable ABAP engineering and code review skill covering version-aware syntax, code formatting, implementation guidance, semantic correctness, security, transactions, performance, CDS, RAP, and integration code. It contains no customer-specific system facts.

[中文版说明](README.zh-CN.md) · [中文规则总览](skills/abap-review-standards/references/zh-CN/overview.md). The Chinese files mirror the main guidance; keep them aligned when rules change.

## Install

### Prompt for WorkBuddy

Copy the [Chinese installation prompt](README.zh-CN.md#复制给-workbuddy-的安装提示词) into WorkBuddy. It installs this Skill first and asks whether to configure ARC-1 afterward. WorkBuddy should verify its supported Skill and MCP settings, use the machine's existing GitHub authorization, preserve existing connections, and report the installed version and location. ARC-1 remains optional.

Clone this repository with your normal GitHub authentication. Copy `skills/abap-review-standards` into the user skill directory of the Agent you use. Each Agent should use its documented skill directory. Project rules remain in the project.

For periodic updates, schedule `git -C <checkout> pull --ff-only` in the cloned repository and then copy `skills/abap-review-standards` into that Agent's user skill directory. If the Agent supports reading a skill directly from the checkout, point it at that folder instead of copying. Review the Git diff before updating a production Agent. A private repository requires each Agent host to have read access; do not embed tokens in scheduled commands or files.

To request an update from another Agent, copy the prompt in [self-update.md](skills/abap-review-standards/references/self-update.md) ([Chinese](skills/abap-review-standards/references/zh-CN/self-update.md)).

Formatting defaults and formatter scope are documented in [formatting.md](skills/abap-review-standards/references/formatting.md). Project or team formatter settings take precedence.

The optional [ARC-1 connector guide](skills/abap-review-standards/references/arc-1.md) ([Chinese](skills/abap-review-standards/references/zh-CN/arc-1.md)) covers installation, connection naming, per-session target confirmation, scheduled updates, and version-aware function-group troubleshooting. Core review rules do not depend on ARC-1.

## Maintenance

The maintainer checks upstream sources weekly and publishes only reviewed changes. See [maintenance.md](skills/abap-review-standards/references/maintenance.md) and [UPSTREAM.md](sources/UPSTREAM.md). The skill guides development, formatting, and review; only a syntax check in the target ABAP system can confirm compilation for that release.

## Provenance

Initial content combines the previously drafted local `abap-engineering` guidance with a more specific syntax and audit checklist. The SAP documentation and style guides below are reference sources, not copied text. Repository content is independent of any specific SAP customer environment.

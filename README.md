# ABAP Review Standards

Portable ABAP engineering and code review skill covering version-aware syntax, code formatting, implementation guidance, semantic correctness, security, transactions, performance, CDS, RAP, and integration code. It contains no customer-specific system facts.

[中文版说明](README.zh-CN.md) · [中文规则总览](skills/abap-review-standards/references/zh-CN/overview.md). The Chinese files mirror the main guidance; keep them aligned when rules change.

## Install

Mandatory development language: [Simplified Chinese human-facing text](skills/abap-review-standards/references/language-texts.md) ([中文](skills/abap-review-standards/references/zh-CN/language-texts.md)); preserve technical identifiers, external contracts and required translations.

### Installation prompt for any Agent

Use the first prompt for the Skill; run the second only when ARC-1 setup is wanted. Inventory, troubleshooting, and scheduled updates are on demand.

```text
请为你当前这个 Agent 安装或更新通用 ABAP Skill：私有仓库 https://github.com/iabap/abap-review-standards 的 main 分支，目录 skills/abap-review-standards。使用已有 GitHub 授权，优先复用本机检出目录；只检查你自己的技能路径，安装到你支持的用户级目录，保留已有本地修改。只读 VERSION、SKILL.md 和安装必需文件，不逐篇审查 references，也不扫描其他 Agent。验证入口及引用文件已复制，报告版本、修订号、位置和发现/待重载状态。默认只安装 Skill；需要 ARC-1 时再执行下方可选提示词。
```

### Optional ARC-1 setup prompt

```text
请为你当前这个 Agent 配置可选 ARC-1，按 abap-review-standards 的 references/zh-CN/arc-1-setup.md 快速流程执行。只检查自己的 MCP 配置；已有可用连接直接复用，保留名称、凭据来源和安全开关。缺少连接时只配置我需要的目标，集中询问缺失信息，新名称用 ARC-<自定义名称>-<DEV/QAS/PRD>-<三位客户端>。优先复用兼容运行程序；确需安装时选择一个官方固定版本和一种适合本机的安装方式。凭据通过受保护的配置或认证界面录入。只做所选连接的一次安全只读检查，不查 SID、不逐个测试所有连接、不默认创建定时任务或开启写入/SQL/数据预览。客户端配置明确时不重复询问。报告版本、配置位置、连接名和可用/待重载/待认证状态。
```

[Quick setup (English)](skills/abap-review-standards/references/arc-1-setup.md) · [快速安装指南（中文）](skills/abap-review-standards/references/zh-CN/arc-1-setup.md).

Clone this repository with your normal GitHub authentication. Copy `skills/abap-review-standards` into the user skill directory of the Agent you use. Each Agent should use its documented skill directory. Project rules remain in the project.

For periodic updates, schedule `git -C <checkout> pull --ff-only` in the cloned repository and then copy `skills/abap-review-standards` into that Agent's user skill directory. If the Agent supports reading a skill directly from the checkout, point it at that folder instead of copying. Review the Git diff before updating a production Agent. A private repository requires each Agent host to have read access; do not embed tokens in scheduled commands or files.

To request an update from another Agent, copy the prompt in [self-update.md](skills/abap-review-standards/references/self-update.md) ([Chinese](skills/abap-review-standards/references/zh-CN/self-update.md)).

Formatting defaults and formatter scope are documented in [formatting.md](skills/abap-review-standards/references/formatting.md). Project or team formatter settings take precedence.

The optional [ARC-1 connector guide](skills/abap-review-standards/references/arc-1.md) ([Chinese](skills/abap-review-standards/references/zh-CN/arc-1.md)) covers Agent-owned connections with a shared local inventory, connection naming, automatic routing when the configured target is unambiguous, scheduled updates, and version-aware function-group troubleshooting. Core review rules do not depend on ARC-1.

For a human-facing overview of what classic SAP GUI Workbench and ARC-1 can do, see the [capability comparison](skills/abap-review-standards/references/arc-1-capabilities.md) ([Chinese](skills/abap-review-standards/references/zh-CN/arc-1-capabilities.md)). Agents use their running ARC-1 tool schema and target-system evidence instead of this snapshot.

## Maintenance

The maintainer checks upstream sources weekly and publishes only reviewed changes. See [maintenance.md](skills/abap-review-standards/references/maintenance.md) and [UPSTREAM.md](sources/UPSTREAM.md). The skill guides development, formatting, and review; only a syntax check in the target ABAP system can confirm compilation for that release.

## Provenance

Initial content combines the previously drafted local `abap-engineering` guidance with a more specific syntax and audit checklist. The SAP documentation and style guides below are reference sources, not copied text. Repository content is independent of any specific SAP customer environment.

## Development references

Start implementation with the [Agent execution contract](skills/abap-review-standards/references/agent-contract.md), [object/delivery templates](skills/abap-review-standards/references/implementation-templates.md), [results/actions/compatibility](skills/abap-review-standards/references/business-operations.md) and relevant [input/output conventions](skills/abap-review-standards/references/input-output.md). Chinese entries are in [README.zh-CN.md](README.zh-CN.md).

Data modeling: [DDIC tables/structures/elements/domains](skills/abap-review-standards/references/ddic-modeling.md) and [object/field/FM naming](skills/abap-review-standards/references/naming.md), with Chinese counterparts in the [Chinese index](README.zh-CN.md).

Additional profiles: [ordinary FMs/function groups](skills/abap-review-standards/references/function-modules.md), [interfaces/JSON](skills/abap-review-standards/references/interface-json.md), and recommended [batch/retry/shared-state checks](skills/abap-review-standards/references/batch-state.md). Chinese counterparts are available from the [profile index](skills/abap-review-standards/references/zh-CN/development-profiles.md).

Choose [development object defaults](skills/abap-review-standards/references/development-profiles.md) ([中文](skills/abap-review-standards/references/zh-CN/development-profiles.md)), including [classic report and FUNCTION ALV conventions](skills/abap-review-standards/references/report-alv.md) ([中文](skills/abap-review-standards/references/zh-CN/report-alv.md)).

Implementation guidance: [requirement-to-delivery workflow](skills/abap-review-standards/references/delivery-workflow.md) ([中文](skills/abap-review-standards/references/zh-CN/delivery-workflow.md)), [complete example](skills/abap-review-standards/references/delivery-example.md) ([中文](skills/abap-review-standards/references/zh-CN/delivery-example.md)), and [full ABAP source](skills/abap-review-standards/examples/z_demo_delivery.abap). The fixture's expected results require target-system verification.

# ABAP Review Standards

Portable ABAP engineering and code review skill covering version-aware syntax, code formatting, implementation guidance, semantic correctness, security, transactions, performance, CDS, RAP, and integration code. It contains no customer-specific system facts.

[中文版说明](README.zh-CN.md) · [中文规则总览](skills/abap-review-standards/references/zh-CN/overview.md). The Chinese files mirror the main guidance; keep them aligned when rules change.

## Install

Start implementation with the [Agent execution contract](skills/abap-review-standards/references/agent-contract.md), [object/delivery templates](skills/abap-review-standards/references/implementation-templates.md), [results/actions/compatibility](skills/abap-review-standards/references/business-operations.md) and relevant [input/output conventions](skills/abap-review-standards/references/input-output.md). Chinese entries are in [README.zh-CN.md](README.zh-CN.md).

Data modeling: [DDIC tables/structures/elements/domains](skills/abap-review-standards/references/ddic-modeling.md) and [object/field/FM naming](skills/abap-review-standards/references/naming.md), with Chinese counterparts in the [Chinese index](README.zh-CN.md).

Additional profiles: [ordinary FMs/function groups](skills/abap-review-standards/references/function-modules.md), [interfaces/JSON](skills/abap-review-standards/references/interface-json.md), and recommended [batch/retry/shared-state checks](skills/abap-review-standards/references/batch-state.md). Chinese counterparts are available from the [profile index](skills/abap-review-standards/references/zh-CN/development-profiles.md).

Choose [development object defaults](skills/abap-review-standards/references/development-profiles.md) ([中文](skills/abap-review-standards/references/zh-CN/development-profiles.md)), including [classic report and FUNCTION ALV conventions](skills/abap-review-standards/references/report-alv.md) ([中文](skills/abap-review-standards/references/zh-CN/report-alv.md)).

Implementation guidance: [requirement-to-delivery workflow](skills/abap-review-standards/references/delivery-workflow.md) ([中文](skills/abap-review-standards/references/zh-CN/delivery-workflow.md)), [complete example](skills/abap-review-standards/references/delivery-example.md) ([中文](skills/abap-review-standards/references/zh-CN/delivery-example.md)), and [full ABAP source](skills/abap-review-standards/examples/z_demo_delivery.abap). The fixture's expected results require target-system verification.

### Installation prompt for any Agent

Copy the following prompt into the Agent you use. It installs this Skill for that Agent, inventories only its own ARC-1 connections, and offers ARC-1 setup as an optional step. The Agent must check its own supported installation method.

```text
请帮我为**你当前这个 Agent**安装通用 ABAP Skill `abap-review-standards`，来源是私有仓库 https://github.com/iabap/abap-review-standards 的 main 分支。先按你自己的官方文档和实际版本确定支持的 Skill 安装方式、用户级目录及加载/重启要求。只在**当前 Agent 自己的 Skill 搜索路径**中检查同名 Skill、重复安装和本地修改；不要扫描、安装、更新或清理 Codex、WorkBuddy、Claude 等其他 Agent 的 Skill 目录，也不要因其他 Agent 已安装而认定你已安装。使用本机已有的 GitHub 授权读取仓库，不要让我在聊天中粘贴令牌。先核对仓库 VERSION 和 SKILL.md，只安装仓库内的 skills/abap-review-standards 到当前 Agent 实际支持的位置；已有本地修改须先备份，若无法无冲突合并就请我决定。安装后在当前 Agent 内验证 Skill 可被发现，检查中英文参考文件和链接，并报告版本、来源修订号及安装位置。如果当前 Agent 不支持直接安装此格式，请说明限制，并给出可用的导入步骤，不要声称安装成功。

安装后按 Skill 的 ARC-1 指南，只读盘点**当前 Agent 自己管理的** MCP 连接及其生效范围，不扫描其他 Agent 的配置目录。各 Agent 保留各自的 MCP 配置和安全开关；统一的是命名规则与本机连接清单，不是配置文件。统一别名使用 `ARC-<自定义名称>-<环境>-<客户端>`，自定义名称由我指定（例如公司英文简称），不要把 SID 自动当成名称；SID 只在具体任务需要时另行核实，不作为每次会话选择连接的额外闸门。把当前 Agent 的现有名称、统一别名、环境、SID/客户端的证据状态、启动版本和安全开关登记到本机索引 `~/.abap-review-standards/arc-1-connections.json`，保留其他 Agent 已登记的条目，但不要替它们修改或核实配置。缺失或无法核实的信息写 `UNKNOWN` / `not verified`。索引不进入仓库，不记录凭据或完整连接串；不要直接重命名、合并、覆盖已有连接或更改安全开关。以后我说“列出 ARC-1 连接”时，请重新读取**你自己的**实际配置，与索引比对后给我一张清单；其他 Agent 的条目仅显示其上次登记状态和时间，不能称为本次已核实。不要仅凭连接名称或 URL 声称已核实目标 SID/客户端。

ARC-1 是可选的，请在 Skill 安装成功后询问我是否也要在**当前 Agent**安装或新增连接。若我选择配置，先核对当前 Agent 及其版本支持的 MCP 设置方式与 ARC-1 官方安装文档，复用或扩充当前 Agent 的现有连接，避免重复。新连接按我指定的自定义名称、环境和客户端命名，并逐个核对配置目标；若要调整旧名称，先列出具体映射与受影响的引用，让我选择后再备份修改。不要从其他 Agent 复制 MCP 配置或凭据；凭据只通过本机受保护的配置或认证界面录入，不在聊天、仓库或日志中展示。默认保持只读，不为测试连接而开启 SAP 写入、激活、传输修改、自由 SQL 或业务数据预览。配置后仅做安全的只读连接检查。以后处理 SAP 任务时，从我的请求和当前 Agent 实际生效的配置确定连接及客户端；目标唯一时直接使用，不要每次弹框或重复询问客户端。只有多个候选、客户端配置缺失、目标变化或冲突时才询问。不要为此另连 ADT 查找 SID/客户端；标明配置值与后端核实事实的区别。如果当前 Agent 不支持 ARC-1 所需的 MCP 方式，请说明限制和可行替代方案，不要改动既有 SAP 连接。
```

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

# ABAP Review Standards

Portable ABAP engineering and code review skill covering version-aware syntax, code formatting, implementation guidance, semantic correctness, security, transactions, performance, CDS, RAP, and integration code. It contains no customer-specific system facts.

[中文版说明](README.zh-CN.md) · [中文规则总览](skills/abap-review-standards/references/zh-CN/overview.md). The Chinese files mirror the main guidance; keep them aligned when rules change.

## Install

### Installation prompt for any Agent

Copy the following prompt into the Agent you use. It installs this Skill, inventories any existing ARC-1 connections, and offers ARC-1 setup as an optional step. The Agent must check its own supported installation method.

```text
请帮我安装通用 ABAP Skill `abap-review-standards`，来源是私有仓库 https://github.com/iabap/abap-review-standards 的 main 分支。先查明你当前这个 Agent 及其版本支持哪种 Skill 安装方式、用户级安装位置和加载/重启要求，检查是否已有同名 Skill；不要猜测其他 Agent 的目录。使用本机已有的 GitHub 授权读取仓库，不要让我在聊天中粘贴令牌。先核对仓库 VERSION 和 SKILL.md，只安装仓库内的 skills/abap-review-standards 到你实际支持的位置；已有本地修改须先备份，若无法无冲突合并就请我决定。安装后验证 Skill 确实可被当前 Agent 发现，检查中英文参考文件和链接，并报告版本、来源修订号及安装位置。如果当前 Agent 不支持直接安装此格式，请说明限制，并给出可用的导入步骤，不要声称安装成功。

安装后按 Skill 的 ARC-1 指南，只读盘点当前 Agent 及本机可访问的其他常用 Agent 中已有的 ARC-1 连接，核对各自实际配置位置和生效范围。把现有名称、所属 Agent、统一别名 `ARC-<业务域>-<环境>-<SID>-<客户端>`、环境与客户端的证据状态、启动版本和安全开关建立为本机索引 `~/.abap-review-standards/arc-1-connections.json`；缺失或无法核实的信息写 `UNKNOWN` / `not verified`。索引不进入仓库，不记录凭据或完整连接串；不要直接重命名、合并、覆盖已有连接或更改安全开关。向我报告清单及名称冲突。以后我说“列出 ARC-1 连接”时，请重新读取实际配置，与索引比对后给我一张清单，指出过期条目；不要仅凭连接名称或 URL 声称已核实目标 SID/客户端。

ARC-1 是可选的，请在 Skill 安装成功后询问我是否也要安装或新增连接。若我选择配置，先核对当前 Agent 及其版本支持的 MCP 设置方式与 ARC-1 官方安装文档，复用或扩充现有清单，避免重复连接。新连接按实际环境、SID、客户端命名，并逐个核对配置目标；若要调整旧名称，先列出具体映射与受影响的引用，让我选择后再备份修改。凭据只通过本机受保护的配置或认证界面录入，不在聊天、仓库或日志中展示。默认保持只读，不为测试连接而开启 SAP 写入、激活、传输修改、自由 SQL 或业务数据预览。配置后仅做安全的只读连接检查；无法确认实际 SID/客户端时明确标记 not verified，并在写入前停止。如果当前 Agent 不支持 ARC-1 所需的 MCP 方式，请说明限制和可行替代方案，不要改动既有 SAP 连接。
```

Clone this repository with your normal GitHub authentication. Copy `skills/abap-review-standards` into the user skill directory of the Agent you use. Each Agent should use its documented skill directory. Project rules remain in the project.

For periodic updates, schedule `git -C <checkout> pull --ff-only` in the cloned repository and then copy `skills/abap-review-standards` into that Agent's user skill directory. If the Agent supports reading a skill directly from the checkout, point it at that folder instead of copying. Review the Git diff before updating a production Agent. A private repository requires each Agent host to have read access; do not embed tokens in scheduled commands or files.

To request an update from another Agent, copy the prompt in [self-update.md](skills/abap-review-standards/references/self-update.md) ([Chinese](skills/abap-review-standards/references/zh-CN/self-update.md)).

Formatting defaults and formatter scope are documented in [formatting.md](skills/abap-review-standards/references/formatting.md). Project or team formatter settings take precedence.

The optional [ARC-1 connector guide](skills/abap-review-standards/references/arc-1.md) ([Chinese](skills/abap-review-standards/references/zh-CN/arc-1.md)) covers installation, cross-Agent connection inventory and queries, connection naming, per-session target confirmation, scheduled updates, and version-aware function-group troubleshooting. Core review rules do not depend on ARC-1.

## Maintenance

The maintainer checks upstream sources weekly and publishes only reviewed changes. See [maintenance.md](skills/abap-review-standards/references/maintenance.md) and [UPSTREAM.md](sources/UPSTREAM.md). The skill guides development, formatting, and review; only a syntax check in the target ABAP system can confirm compilation for that release.

## Provenance

Initial content combines the previously drafted local `abap-engineering` guidance with a more specific syntax and audit checklist. The SAP documentation and style guides below are reference sources, not copied text. Repository content is independent of any specific SAP customer environment.

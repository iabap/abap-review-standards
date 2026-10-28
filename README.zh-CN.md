# ABAP Review Standards：中文版说明

本仓库提供通用 ABAP 工程与代码审查 Skill，覆盖随版本变化的语法、代码格式、实现指导、语义正确性、安全、事务、性能、CDS、RAP 及集成代码。仓库不包含客户专属系统事实。

## 中文对照入口

- [Skill 中文总览](skills/abap-review-standards/references/zh-CN/overview.md)
- [语法与语义审查](skills/abap-review-standards/references/zh-CN/syntax-review.md)
- [代码格式化](skills/abap-review-standards/references/zh-CN/formatting.md)
- [ABAP 工程实践](skills/abap-review-standards/references/zh-CN/engineering.md)
- [代码审计与质量审查](skills/abap-review-standards/references/zh-CN/audit-review.md)
- [目标系统事实核验](skills/abap-review-standards/references/zh-CN/system-grounding.md)
- [CDS、RAP、OData 与 Fiori Elements](skills/abap-review-standards/references/zh-CN/cds-rap.md)
- [规范维护](skills/abap-review-standards/references/zh-CN/maintenance.md)
- [复制给其他 Agent 的更新提示词](skills/abap-review-standards/references/zh-CN/self-update.md)
- [ARC-1 连接、更新与函数组排查](skills/abap-review-standards/references/zh-CN/arc-1.md)

英文 [SKILL.md](skills/abap-review-standards/SKILL.md) 和英文 references 是维护基准；中文文件逐项对照，规则变化时应同步修改。语言版本、项目约定及目标系统的实际定义仍决定某条规则是否适用。

## 安装与更新

### 复制给任意 Agent 的安装提示词

```text
请帮我安装通用 ABAP Skill `abap-review-standards`，来源是私有仓库 https://github.com/iabap/abap-review-standards 的 main 分支。先查明你当前这个 Agent 及其版本支持哪种 Skill 安装方式、用户级安装位置和加载/重启要求，检查是否已有同名 Skill；不要猜测其他 Agent 的目录。使用本机已有的 GitHub 授权读取仓库，不要让我在聊天中粘贴令牌。先核对仓库 VERSION 和 SKILL.md，只安装仓库内的 skills/abap-review-standards 到你实际支持的位置；已有本地修改须先备份，若无法无冲突合并就请我决定。安装后验证 Skill 确实可被当前 Agent 发现，检查中英文参考文件和链接，并报告版本、来源修订号及安装位置。如果当前 Agent 不支持直接安装此格式，请说明限制，并给出可用的导入步骤，不要声称安装成功。

ARC-1 是可选的，请在 Skill 安装成功后询问我是否也要配置。若我选择配置，先核对当前 Agent 及其版本支持的 MCP 设置方式与 ARC-1 官方安装文档，再检查是否已有 ARC-1 连接；保留现有连接与安全开关，不创建重复连接。按实际环境、SID、客户端命名各连接，并逐个核对配置目标；凭据只通过本机受保护的配置或认证界面录入，不在聊天、仓库或日志中展示。默认保持只读，不为测试连接而开启 SAP 写入、激活、传输修改、自由 SQL 或业务数据预览。配置后仅做安全的只读连接检查；无法确认实际 SID/客户端时明确标记 not verified，并在写入前停止。如果当前 Agent 不支持 ARC-1 所需的 MCP 方式，请说明限制和可行替代方案，不要改动既有 SAP 连接。
```

如需 ARC-1，详细边界见[中文连接指南](skills/abap-review-standards/references/zh-CN/arc-1.md)。

用常规 GitHub 身份验证克隆此私有仓库，将 `skills/abap-review-standards` 复制到所用 Agent 的用户级 Skill 目录。不同 Agent 应使用其自身文档规定的位置；项目规则仍保留在项目中。

定时更新时，在克隆目录执行 `git -C <checkout> pull --ff-only`，再将 Skill 目录同步到 Agent 的用户级目录。若 Agent 可直接从克隆目录读取 Skill，可指向该目录。更新生产环境的 Agent 前先检查差异。访问私有仓库需要各主机具备读取权限；不要在计划任务命令或文件中写入令牌。

让另一台电脑上的 Agent 自行更新时，直接复制[中文更新提示词](skills/abap-review-standards/references/zh-CN/self-update.md)。

格式化默认规则见[中文格式化规范](skills/abap-review-standards/references/zh-CN/formatting.md)，项目或团队的 Formatter 配置优先。

使用 ARC-1 时参照[可选连接指南](skills/abap-review-standards/references/zh-CN/arc-1.md)：包含 DEV/QAS/PRD 与客户端命名、每次会话确认目标、定时更新，以及随版本排查函数组创建失败。核心 ABAP 规范不依赖 ARC-1。

## 维护与验证

维护者每周核对[上游来源](sources/UPSTREAM.md)，只发布已审查的实质变化；流程见[中文维护规则](skills/abap-review-standards/references/zh-CN/maintenance.md)。本 Skill 指导开发、格式化和审查；只有目标 ABAP 系统的语法检查才能确认该系统和版本上的编译有效性。

初版结合了先前本地 `abap-engineering` 指导和更具体的语法、审计检查点。SAP 文档与风格指南是注明出处的参考来源，仓库内容为改写后的通用指导，不属于任何特定客户环境。

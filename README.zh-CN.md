# ABAP Review Standards：中文版说明

本仓库提供通用 ABAP 工程与代码审查 Skill，覆盖随版本变化的语法、代码格式、实现指导、语义正确性、安全、事务、性能、CDS、RAP 及集成代码。仓库不包含客户专属系统事实。

## 中文对照入口

- [ARC-1 函数组创建逐步操作与失败排查](skills/abap-review-standards/references/zh-CN/arc-1-function-groups.md)

- [中文开发文本规范（必须）](skills/abap-review-standards/references/zh-CN/language-texts.md)：界面、消息、描述、注释及交付文档默认使用简体中文。

- [Agent 执行协议与规则级别](skills/abap-review-standards/references/zh-CN/agent-contract.md)
- [对象结构与交付模板](skills/abap-review-standards/references/zh-CN/implementation-templates.md)
- [返回结果、业务操作与兼容交付](skills/abap-review-standards/references/zh-CN/business-operations.md)
- [选择参数、配置与文件处理](skills/abap-review-standards/references/zh-CN/input-output.md)

- [DDIC 表、结构、表类型、数据元素与域](skills/abap-review-standards/references/zh-CN/ddic-modeling.md)
- [对象、字段、FM 与参数命名规范](skills/abap-review-standards/references/zh-CN/naming.md)

- [普通 FM 与函数组](skills/abap-review-standards/references/zh-CN/function-modules.md)
- [接口与 JSON](skills/abap-review-standards/references/zh-CN/interface-json.md)
- [批处理、重试与共享状态建议](skills/abap-review-standards/references/zh-CN/batch-state.md)

- [按开发类型选择规范](skills/abap-review-standards/references/zh-CN/development-profiles.md)
- [经典报表、接口化与 FUNCTION ALV 习惯](skills/abap-review-standards/references/zh-CN/report-alv.md)

- [从需求到可交付程序](skills/abap-review-standards/references/zh-CN/delivery-workflow.md)
- [完整示例与失败修正练习](skills/abap-review-standards/references/zh-CN/delivery-example.md)，附[完整 ABAP 源码](skills/abap-review-standards/examples/z_demo_delivery.abap)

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
- [ARC-1 与 SAP GUI 开发能力对照（供人查看）](skills/abap-review-standards/references/zh-CN/arc-1-capabilities.md)

英文 [SKILL.md](skills/abap-review-standards/SKILL.md) 和英文 references 是维护基准；中文文件逐项对照，规则变化时应同步修改。语言版本、项目约定及目标系统的实际定义仍决定某条规则是否适用。

## 安装与更新

首页 [Install 章节](README.md#installation-prompt-for-any-agent) 提供两个精简提示词：先安装 Skill，需要时再配置 ARC-1。默认只检查当前 Agent 的目录，复用已有授权和检出目录，不逐篇审查规范或盘点全部连接。参见[ARC-1 快速安装](skills/abap-review-standards/references/zh-CN/arc-1-setup.md)。

各 Agent 保留自己的 MCP 配置，使用统一命名规则；本机清单在新增连接或要求“列出 ARC-1 连接”时按需维护。完整规则见[中文连接指南](skills/abap-review-standards/references/zh-CN/arc-1.md)。

用常规 GitHub 身份验证克隆此私有仓库，将 `skills/abap-review-standards` 复制到所用 Agent 的用户级 Skill 目录。不同 Agent 应使用其自身文档规定的位置；项目规则仍保留在项目中。

定时更新时，在克隆目录执行 `git -C <checkout> pull --ff-only`，再将 Skill 目录同步到 Agent 的用户级目录。若 Agent 可直接从克隆目录读取 Skill，可指向该目录。更新生产环境的 Agent 前先检查差异。访问私有仓库需要各主机具备读取权限；不要在计划任务命令或文件中写入令牌。

让另一台电脑上的 Agent 自行更新时，直接复制[中文更新提示词](skills/abap-review-standards/references/zh-CN/self-update.md)。

格式化默认规则见[中文格式化规范](skills/abap-review-standards/references/zh-CN/formatting.md)，项目或团队的 Formatter 配置优先。

使用 ARC-1 时参照[可选连接指南](skills/abap-review-standards/references/zh-CN/arc-1.md)：包含连接盘点与查询、命名、按当前配置自动确定明确目标（仅在歧义或冲突时询问）、定时更新，以及随版本排查函数组创建失败。无需另连 ADT 重复确认 SID/客户端；核心 ABAP 规范不依赖 ARC-1。

## 维护与验证

维护者每周核对[上游来源](sources/UPSTREAM.md)，只发布已审查的实质变化；流程见[中文维护规则](skills/abap-review-standards/references/zh-CN/maintenance.md)。本 Skill 指导开发、格式化和审查；只有目标 ABAP 系统的语法检查才能确认该系统和版本上的编译有效性。

初版结合了先前本地 `abap-engineering` 指导和更具体的语法、审计检查点。SAP 文档与风格指南是注明出处的参考来源，仓库内容为改写后的通用指导，不属于任何特定客户环境。

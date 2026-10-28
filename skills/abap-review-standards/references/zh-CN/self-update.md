# 更新已安装的 Skill

用户希望让另一台电脑上的 Agent 更新现有 Skill 时使用本页。仓库可能是私有的，每台电脑都需要自己的 GitHub 授权。原仓库为 `https://github.com/iabap/abap-review-standards`；使用分叉或组织副本时，应替换为相应的已审核仓库地址。更新本 Skill 与升级 ARC-1 软件是两件独立的事。

将以下提示词复制给另一台电脑的 Agent；若该电脑使用另一个已授权的仓库副本，再替换地址：

> 请从 `https://github.com/iabap/abap-review-standards` 的最新已审核 `main` 分支，更新我**现有的** `abap-review-standards` Skill。先在**当前 Agent 自己文档规定的 Skill 搜索路径**内查找已安装的 Skill、本地修改及同名重复安装；不要扫描或修改其他 Agent 的 Skill 目录。如有本地修改，先备份，可无冲突合并就合并，仍有冲突时停止并问我保留哪个版本。使用本机已有的 GitHub 授权读取仓库；不要让我在聊天里粘贴令牌，也不要输出或保存凭据。只将仓库中的 `skills/abap-review-standards` 同步到当前 Agent 原安装位置，不覆盖项目指令、SAP 连接配置或其他 Skill。检查远端 `VERSION` 和修订号，使用可用的 Skill 校验器验证 `SKILL.md`，检查中英文参考文件和相对链接；报告最终安装版本、来源修订号、安装路径及未解决的差异。如果无法访问仓库、本机文件或无法完成验证，在覆盖前停止，并给出适合这台电脑的精确手动步骤。

若本机已有手动维护的仓库副本，在该目录执行 `git pull --ff-only`，先检查差异，再将 `skills/abap-review-standards` 同步到 Agent 文档指定的用户级 Skill 位置。不要制造第二份同名、可被发现的 Skill。定时拉取也应执行相同的差异与校验步骤。仓库 `VERSION` 是 Skill 版本；ARC-1 软件版本需单独核对。

# ARC-1 开发能力对照

本表是供人快速查看的能力快照，不是 Agent 的工具选择规则。Agent 应直接依据当前 ARC-1 工具说明和目标系统返回。连接器的实际版本和工具参数决定 ARC-1 能调用什么；目标版本、ADT 服务、权限与安全开关决定调用是否成功。若本表与当前工具说明不一致，应报告差异，不假定本表中的操作可用。不能绕过拒绝或缺失的操作，改用 SQL、RFC、SAP GUI 自动化或其他连接器。SAP GUI 一栏表示人可使用的 Workbench 路径，不授权 Agent 自动使用。

**可**＝ARC-1 有文档化操作；**有条件**＝依赖版本、服务、后端或开关；**无文档化路径**＝不能承诺 ARC-1 可创建或修改。SAP GUI 一栏指有相应权限的经典本地部署 ABAP Workbench，不代表 ABAP Cloud。

| 开发任务 | SAP GUI Workbench | ARC-1 路径 | Agent 判断 |
| --- | --- | --- | --- |
| 搜索对象，读取源码、签名、DDIC/CDS 元数据 | 可（SE80/SE38/SE24/SE37/SE11） | **可：** `SAPSearch`、`SAPRead`、`SAPContext`、`SAPNavigate` | 精确读取对象与依赖；源码推断和系统事实分开。 |
| 新建/修改报表、Include、类、接口和方法 | 可 | **有条件：** `SAPWrite(create/update/edit_method/add_method/...)` | 核对类型、包、传输、锁、写入开关，修改后读回。 |
| 新建/修改函数组与函数模块 | 可（SE80/SE37） | **有条件：** `SAPWrite` 先 `FUGR` 后 `FUNC`，配合 `SAPRead`/`SAPActivate` | 区分连接器和目标 ADT 版本；创建后读取组结构。 |
| 新建/修改 DDIC 表、结构、数据元素、域、表类型、锁对象 | 可（SE11） | **有条件：** `SAPRead`、对应类型的 `SAPWrite`、包操作 `SAPManage` | 检查准确子类型和目标服务；`TABL` 名称本身不证明能创建数据库表。 |
| CDS、DCL、RAP 行为、服务定义/绑定、元数据扩展 | 视版本而定，常用 ADT | **有条件：** `SAPRead`、`SAPWrite`、`SAPActivate`、`SAPManage(features)` | 核对目标版本/语言版本；服务发布是独立操作。 |
| 选择屏幕源码及 `INITIALIZATION` 标签赋值 | 可（SE38/SE80） | **有条件：** `SAPWrite(PROG)`、`SAPRead(SYNTAX)` | 适用于经典报表源码工作流；检查生成标签名和实际显示。 |
| 程序文本符号、选择文本、列表标题 | 可（文本元素） | **有条件：** `SAPRead(TEXT_ELEMENTS)`、`SAPWrite(edit_text_symbols, textPart=...)` | 依赖 ADT 文本元素服务；替换前读取并保留该部分完整内容。 |
| 选择变式 | 可（SE38/SA38） | **有条件只读：** `SAPRead(VARIANTS)` | 不可由读取工具推断创建/修改变式能力。 |
| Dynpro 布局/属性、GUI 状态/标题/菜单 | 可（SE51/SE41） | **无文档化创建/修改路径** | 可修改相关 ABAP 流程逻辑时也不能声称已创建屏幕或 GUI 状态。 |
| 事务码和消息类 | 可（SE93/SE91） | **有条件：** 受支持的 `TRAN`/`MSAG` 的 `SAPRead`/`SAPWrite` | 新建或更新前查看当前工具参数和目标服务。 |
| 语法、ATC、ABAP Unit、转储、跟踪 | 可（Workbench/ATC/ST22/ST05/SAT） | **有条件：** `SAPRead(SYNTAX)`、`SAPDiagnose(syntax/atc/unittest/dumps/traces/...)` | 测试和跟踪可能执行负载；获准后调用并报告实际结果。 |
| Pretty Printer 与本地 lint | 可 | **有条件：** `SAPLint(format/lint/get_formatter_settings)` | 本地 lint 不等于目标系统编译通过。 |
| 传输、版本、Git 仓库工作流 | 可（SE09/SE10/版本管理；Git 取决于工具） | **有条件：** `SAPTransport`、`SAPRead(VERSIONS/diff)`、`SAPGit` | gCTS 修改通常不能通过 ARC-1 完成；核对后端和开关。 |
| SAP GUI 交互调试、屏幕绘制、BDC 录制 | 可（调试器/SE51/SHDB） | **无文档化等价能力** | 不把 ARC-1 宣称为交互式 SAP GUI 的替代品。 |
| 业务数据预览或自由 SQL | 授权范围内可 | **有条件且单独受控：** `SAPRead(TABLE_CONTENTS/TABLE_QUERY)` 等 | 不是开发的前提；不能为验证代码而临时开启或运行。 |

## 工具与操作索引

| ARC-1 工具 | 典型 action 或对象类型 | 用途 |
| --- | --- | --- |
| `SAPSearch` | 对象搜索、准确 TADIR 查找、源码搜索 | 查真实名称/类型；截断结果不是完整清单。 |
| `SAPRead` | `PROG`、`CLAS`、`FUNC`、`FUGR`、`TABL`、`DDLS`、`TEXT_ELEMENTS`、`SYNTAX`、`VERSIONS`、`COMPONENTS` | 精确读取、元数据、草稿比较和受支持的只读检查。 |
| `SAPContext` | `deps`、`impact`、`usages`、`structure` | 依赖、CDS 影响、DDIC Include 树；仍须核对准确源码。 |
| `SAPNavigate` | `definition`、`references`、`completion`、`hierarchy`、`relations` | 原生导航和使用位置，注意覆盖范围。 |
| `SAPWrite` | `create`、`update`、`edit_method`、`add_method`、`edit_unit`、`edit_text_symbols` 等 | 经授权的仓库修改；核对当前参数并读回。 |
| `SAPActivate` | `activate`、服务 `publish_srvb`/`unpublish_srvb` | 经明确授权与预检查后激活或发布。 |
| `SAPDiagnose` | `syntax`、`atc`、`unittest`、`object_state`、`dumps`、`traces`、`odata_perf` 等 | 检查与诊断；部分 action 会执行工作负载或改变跟踪状态。 |
| `SAPLint` | `lint`、`format`、`get_formatter_settings` | 本地 lint 和受支持的格式化。 |
| `SAPManage` | `features`、`probe`、包及 FLP 操作 | 检查可选功能；修改操作另受权限与开关限制。 |
| `SAPTransport` | 列表、详情、检查、历史及获准的传输修改 | CTS 证据与受控变更。 |
| `SAPGit` | `list_repos`、`history`、`objects`、`check` 等 | abapGit/gCTS 工作流，受后端限制。 |
| `SAPQuery` | 文档列出的长文本、应用日志等专项读取 | 专项内容读取；不等于无限制 SQL。 |

本索引列的是**公开工具和 action**，不是稳定的内部 TypeScript 类名；精确参数须查当前连接器的工具说明。来源：[ARC-1 工具参考](https://docs.arc-1-mcp.com/tools/)、[发行说明](https://docs.arc-1-mcp.com/release-notes/)、[SAP Screen Painter](https://help.sap.com/docs/ABAP_PLATFORM_NEW/bd833c8355f34e96a6e83096b38bf192/d1801b50454211d189710000e8322d00.html)、[SAP Menu Painter](https://help.sap.com/docs/ABAP_PLATFORM_NEW/bd833c8355f34e96a6e83096b38bf192/d1801ce8454211d189710000e8322d00.html)。2026-10-29 复核；ARC-1 更新后须重新检查随版本变化的操作。

# 命名规范

项目没有既定方案时采用以下默认约定；这些前缀不是 SAP 强制标准。保留现有公开名称/契约及项目已注册命名空间，不为统一外观批量改名。创建前核实目标的对象名/字段名长度、保留名称及冲突。以下均为虚构示例，不代表目标 SAP 已存在。

## 仓库对象

按需使用短且统一的功能域标识 AREA，再加稳定的英文业务名称。AREA 表示功能/模块，不是个人 SID/客户端，也不要求公司名称。

| 对象 | 默认模式 | 虚构示例 |
| --- | --- | --- |
| 数据库表 | ZT_<AREA>_<实体> | ZT_DEMO_REQUEST |
| 共享结构 | ZS_<AREA>_<用途> | ZS_DEMO_REQUEST |
| 明细／汇总结构 | ZS_<AREA>_<用途>_D／_S | ZS_DEMO_RESULT_D |
| DDIC 表类型 | ZTT_<AREA>_<用途> | ZTT_DEMO_RESULT_D |
| 数据元素 | ZDE_<业务含义> | ZDE_REQUEST_STATE |
| 域 | ZDM_<值域含义> | ZDM_REQUEST_STATE |
| 函数组 | ZFG_<AREA>_<用途> | ZFG_DEMO_REQUEST |
| 普通函数模块 | Z_<AREA>_<对象>_<动作> | Z_DEMO_REQUEST_VALIDATE |
| 远程接口 FM | 已有自定义对象名用 <自定义对象名>_RFC_<动作>。其余用 Z_RFC_<AREA>_<对象>_<动作>。 | ZR_DEMO_RFC_READ 或 Z_RFC_DEMO_REQUEST_SAVE |
| 全局类 | ZCL_<AREA>_<职责> | ZCL_DEMO_REQUEST_SERVICE |
| 报表专用服务类 | ZCL_<报表名>_SERVICE | ZCL_ZR_DEMO_LIST_SERVICE |
| 报表类型接口（按需） | ZIF_<报表名>_TYPES | ZIF_ZR_DEMO_LIST_TYPES |
| 全局接口 | ZIF_<AREA>_<契约> | ZIF_DEMO_REQUEST_TYPES |
| 新建报表 | ZR_<AREA>_<用途> | ZR_DEMO_REQUEST_LIST |

适配已有项目方案，包括 Y 前缀或注册命名空间，不另建冲突体系。明细/汇总后缀可在完整语义名称更清楚时调整。域/元素按可复用含义命名，不绑定第一个使用它的表；共享语义合适时，不为每个字段新建一个域。

FM 用稳定对象加明确动作命名，如 READ、VALIDATE、CREATE、CANCEL，区分读取与修改；避免笼统的 PROCESS、DATA、TEST。名字中有 RFC 不能替代远程启用和接口兼容检查。函数组 Include 按真实生成/命名空间规则命名，不自行发明另一套前缀。

新增、用于远程接口调用的 FM，名称应包含明确的 RFC 标识。从已有 Z/Y 自定义对象派生名称时，默认直接使用该对象名作为基础，例如 ZR_DEMO_RFC_READ，省去 Z_ZR_DEMO_RFC_READ 中重复的 Z_。项目已统一使用 ZRFC_ 前缀时，可以用 ZRFC_ZR_DEMO_READ，其中 ZRFC_ 标识远程接口，ZR_DEMO 保留原对象名。保留项目已有基础前缀：例如 ZFM_ 项目可用 ZFM_<AREA>_RFC_<对象>_<动作>，虚构示例为 ZFM_DEMO_RFC_REQUEST_SAVE；同一项目固定一种标识位置。仅被 HTTP 适配器调用的本地 FM 不因此成为 RFC 端点，应按真实暴露契约标识。命名与远程启用、权限、参数兼容的核实分别处理。已有外部调用方的 FM 不自动改名；获授权后才规划调用方迁移或兼容包装。创建前核对目标名称长度及冲突。

## 字段与局部类型

REPORT 技术名沿用上表及项目约定；维护的标题/描述必须为“中文业务描述＋实际程序名”，例如“采购明细查询（ZR_DEMO_PURCHASE）”。元数据、可见标题与长度检查按[中文文本](language-texts.md)的 REPORT-TITLE-01 执行。

DDIC 字段使用稳定的大写英文业务名称，缩写保持一致，例如 REQUEST_ID、ITEM_NO、STATUS、AMOUNT、CURRENCY、QUANTITY、UNIT、CREATED_AT。适用时复用项目已核实的标准语义字段名；不用 FIELD1、VALUE1 或笼统 TEXT 承载无关含义。不在 DDIC 字段名前加 LV_/LS_/LT_ 等变量前缀。

同一概念在表、结构、报表、接口中保持一致名称及兼容语义类型；外部 API 命名不同则明确映射。区分编号与文本、单据日期与时间戳、金额与数量。金额/币种、数量/单位配对明确；多组配对时采用有含义的不同名称。非持久化业务事实的勾选标记、显示状态留在展示结构中。

代码库允许时，局部变量默认可用 lv_/ls_/lt_ 表示值/结构/内表，lo_ 表示引用；必要的报表/函数组全局变量用 gv_/gs_/gt_，常量用 lc_/gc_，本地结构/表类型用 ty_s_/ty_t_。输入用 iv_/is_/it_，输出用 ev_/es_/et_，更改用 cv_/cs_/ct_，返回用 rv_/rs_/rt_，对象输入可用 io_，均须符合实际语言构造。FM 的 TABLES 参数遵循既有契约，不机械重命名或转换参数。类成员按其作用域采用项目约定，不一律套全局前缀。

## 发布前检查

检查名称与职责、唯一性、目标合法性、标签、类型引用链及调用方兼容。记录缩写和角色约定；可复用对象名避免 SID/客户端、人名、凭据和临时版本号。外部已使用的名称只有在明确迁移决策后才修改。

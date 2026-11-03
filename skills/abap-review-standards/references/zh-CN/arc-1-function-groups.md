# ARC-1 函数组创建操作手册

函数组（FUGR，亦称函数族）是函数模块（FUNC）的容器。本手册用于已授权的创建/排障；阅读它不授予 SAP 写入、激活或传输修改权限。按当前连接实际暴露的工具参数执行，不能机械复制示例。官方工具文档于 2026-11-03 复核；不是目标系统兼容性保证。

## 0. 必须先确定的条件

- 已确认目标环境/客户端、写入范围、每个新对象的包和使用的传输；不擅自改成 $TMP。
- 记录当前 Agent 实际启动的 ARC-1 版本/命令和目标 SAP 组件版本，不能用全局 npm 版本替代正在运行的进程版本。
- 检查当前工具是否支持 SAPWrite 的 FUGR/FUNC 创建、group 和所需 processingType。缺少能力时报告限制，不猜参数或绕过安全开关。
- 先按准确名称搜索函数组和 FM，再读取已有对象。搜索返回空列表不等于确定不存在，注意权限、返回上限和错误；读不到时标记未知。
- 已有函数组先核实包、内容、归属与可复用性；已有 FM 不覆盖，不重新 create。未知/非活动状态先查清。
- 不因创建失败就取消原定 RFC、改接口为直接类调用或换随机名称。架构变化需用户决定。

## 1. 先单独创建函数组

## 已有成功路径：discovery 声明 v2 时的协议适配

已回查历史操作记录：一个 SAP_BASIS 755 后端的默认 FUGR 创建返回同样的 400。读取 discovery 中 href="/sap/bc/adt/functions/groups" 的 collection 后，app:accept 明确为 application/vnd.sap.adt.functions.groups.v2+xml。历史调用使用下述完整 XML 形状，v3 请求仍失败；保持该 XML，按 discovery 改为 v2 后创建成功，后续 FUGR 读回及激活有记录。成功路径调用了 ARC-1 底层客户端的 createObject，并非默认 SAPWrite 已自动适配。

这是特定后端的已发生案例，不代表全部 755 都必须用 v2，也不证明 XML 中每个附加属性都是必要条件。不能将本次新对象已创建与历史成功混为一谈。

处理顺序：
1. 通过当前允许的只读发现能力取得 collection 的实际 app:accept，保留脱敏证据；读取现有组的元数据作为 XML 结构参照。工具不暴露原始 discovery 时，明确需要获准诊断渠道提供，不能假造工具参数。
2. 若实际声明 v2，而当前 ARC-1 默认固定 v3，将其归为“需连接器协议适配”，不要让模型继续改中文/英文描述或重复相同最小请求。
3. 核对以下历史成功 XML 形状，替换组名、中文描述、包名/URI、语言为已确认值。不要复制现有对象的责任人、系统、时间戳、版本等服务端属性。此处为虚构模板，不可原样运行。

```xml
<?xml version="1.0" encoding="UTF-8"?>
<group:abapFunctionGroup
  xmlns:group="http://www.sap.com/adt/functions/groups"
  xmlns:adtcore="http://www.sap.com/adt/core"
  xmlns:abapsource="http://www.sap.com/adt/abapsource"
  adtcore:name="ZFG_DEMO"
  adtcore:type="FUGR/F"
  adtcore:description="接口服务示例"
  adtcore:language="ZH"
  adtcore:masterLanguage="ZH"
  abapsource:fixPointArithmetic="true"
  abapsource:activeUnicodeCheck="true">
  <adtcore:packageRef
    adtcore:name="ZDEMO"
    adtcore:type="DEVC/K"
    adtcore:uri="/sap/bc/adt/packages/zdemo"/>
</group:abapFunctionGroup>
```

4. 请求目的地为 /sap/bc/adt/functions/groups，按实际客户端处理已确认传输参数；Content-Type 必须使用目标声明且已核实的契约。v2 不只是一个 SAPWrite 参数：当前工具没有对应参数时，不能把 Content-Type 塞入 source、description 或随意扩展 JSON 参数。
5. 准备可回退的连接器兼容修正，或经明确授权、复用既有认证和安全检查的底层客户端适配。历史 createObject 内部签名不是稳定公共 API，使用前检查当前实现；不发布可任意 POST 的通用绕过脚本，不绕过目标、包、传输、锁及写入策略。未获相应授权时先交付修正方案和所需操作，不能擅自执行底层写入。
6. 兼容修正审阅后，只有已授权创建仍有效、对象明确不存在时才进行一次有依据验证；随后读回 FUGR，再继续 FUNC。失败则保留完整请求体/媒体类型/响应（脱敏）并停止。

本节是在“重复同一请求应停止”之后继续推进的具体诊断和兼容修正路径；停止盲目重试不等于放弃任务。新证据支持的协议修正，与重复原请求不同。

仅发送相关最小参数，全部占位符先替换为真实已确认值；以下为文档模板，不可原样运行：

```json
{
  "action": "create",
  "type": "FUGR",
  "name": "<已确认的大写函数组名>",
  "description": "<中文用途>",
  "package": "<已确认包>",
  "transport": "<已确认可修改请求>"
}
```

确为已选定本地对象时按当前工具要求省略 transport；不要发送空串、null 或占位请求。此步不传 FUNC 参数、group、processingType、source 或 include，不自己构造 XML、不把类型改成 FUGR/F 来碰运气。FUGR/F 是连接器使用的后端对象类型，不是本示例的模型输入类型。

调用后立即只读检查：准确搜索并 SAPRead(type="FUGR", name=实际组名)，核对包、组身份和可见结构/状态。返回成功但读回失败应记为“写入可能成功、核实未完成”，不得再 create。报错/超时也先执行同样检查；先确定是否已持久化。

## 2. 组确认存在后，再创建 FM

先核实签名所需类型及服务类方法。按当前工具提供完整源码与结构化 parameters；以下只展示字段结构，不能把省略的实现当作可执行代码：

```text
SAPWrite(
  action="create", type="FUNC",
  name=<已确认的大写FM名>, group=<已核实的函数组>,
  description=<中文用途>, transport=<已确认请求>,
  processingType="rfc",       仅远程接口
  parameters=<已核实签名>,
  source=<完整的当前工具所需FM源码>
)
```

普通 FM 按需要用 normal 或工具默认；远程接口名称包含 RFC，且必须读回确认真正远程启用，不能只看名称。FM 继承函数组包，通常省略 package；传入时必须与实际包一致。执行属性与源码不同，不能以为更新源码就自动改变远程/更新处理属性；当前文档的 processingType 应用于创建，已有对象的属性变更须核对受支持方式。

创建后读取 SAPRead(type="FUNC", name=实际名, group=实际组, includeSignature=true)，核对源码、签名、参数方向/类型、处理属性。实际工具无法返回某项时，给出精确 ADT/SE37 人工检查，不声称已验证。按授权执行语法/激活并读回状态；不自动调用有业务副作用的 FM。

## 3. 只有确实需要才加组内 Include／本地类

组内结构 Include 使用当前工具的 INCL + group，名称遵守 L<GROUP> 及命名空间规则。不要手工新建函数池主程序来假装修复 FUGR。定义 Include 放类型/CLASS DEFINITION，实现 Include 放 CLASS IMPLEMENTATION；TOP 不混入不允许的实现。

创建后读取真实组主程序，检查 INCLUDE 是否已链接、顺序是否正确，避免重复插入。部分后端不自动链接；先核对实际主程序，不按另一个系统经验推断。新增 Include 不等于已经参与编译。链接修改仍须在授权范围并保留基线。

## 4. 失败处理分支：先看状态，再修原因

| 结果 | 下一步 |
| --- | --- |
| 400：Data is invalid and could not be converted | 保留完整脱敏 ADT 消息、实际最小参数和版本；读回是否已创建；核对中文描述/名称/包/请求是否符合目标约束，核对连接器生成的协议及后端支持。该短句不能定位根因，不能直接判定不支持 FUGR。 |
| 403／明确拒绝 | 区分权限与连接器安全策略，报告被拒操作；不换连接、自由 SQL 或临时执行程序绕过。 |
| 404／405／415 | 核对实际端点、服务发现、支持的方法/媒体类型和目标版本；不能只按 HTTP 状态判断对象不存在。 |
| 409／423／对象已存在／锁冲突 | 读现有对象和持有状态；协调持有人，保留草稿，不删除或强制解锁。 |
| 500／超时／连接重置 | 结果未知，先读回组/FM；确认存在就继续核实，不能重复创建。 |
| 保存成功、签名/属性/激活失败 | 记录每阶段状态，读取已保存内容，从准确失败阶段修正，不重建整组。 |

授权诊断渠道中若能取得请求日志，记录实际 URL、Content-Type 和脱敏错误体，不输出认证头/令牌。官方记录的组创建机制是 POST /sap/bc/adt/functions/groups，FUGR/F 对象和 application/vnd.sap.adt.functions.groups.v3+xml；这用于核对连接器与后端契约，不授权模型手写 HTTP 或盲目换 v1/v2/v3。

服务发现缺失不总能证明整个后端不支持；权限、版本及服务探测失败分别说明。正确的最小请求仍失败时，对照实际发行说明/实现，必要时由管理员/ADT/SE80 核验。升级也需沿用已授权更新流程并保留连接配置，不为重试擅自升级。

## 5. 重试与结束条件

初次失败后必须先读回；只有出现证据支持的具体修正、原创建仍在授权内且对象状态允许时，才重试一次。相同错误重复、状态不明或缺少诊断则停止重复写入，转为诊断/人工核验。不得通过删除重建、直接改 TADIR/系统表或运行临时修复程序绕过。

按下面格式交付：
- 目标及实际 ARC-1/SAP 版本；包/请求；原计划保持或获准变更。
- FUGR：未创建／已存在／已创建／未知，并附读回依据。
- FUNC：同上；签名和远程属性分别已核实／未核实。
- Include 链接、语法、激活：逐项成功／失败／未执行／未知。
- 原始脱敏错误、已做的具体修正、实际重试次数及精确下一步。

只有函数组存在不等于 RFC 已交付；只有源码保存不等于激活/远程属性正确。完整指南来源：[ARC-1 工具参考](https://docs.arc-1-mcp.com/tools/)。

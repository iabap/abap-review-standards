# ABAP 代码格式化

本页对应[英文格式化规则](../formatting.md)。项目没有既定风格时使用下列默认建议；项目或团队的 Formatter 配置优先。格式属于可读性约定，不能证明代码正确；单纯风格差异不应作为审计缺陷。

## 默认排版

- 同一项目统一 Formatter 设置。修改既有代码时保持周围代码的关键字大小写、缩进和空格风格；全新代码且没有项目规则时，优先大写 ABAP 关键字，并由 Formatter 管理缩进。
- 每行至多一条 ABAP 语句。过长的方法调用、表达式和 SQL 子句在语义边界换行。以约 120 字符作为可调整的软目标；不要仅为凑数字而割裂标识符、字面量、URL 或生成代码。
- `IF`、`CASE`、`LOOP`、`TRY`、方法和构造表达式的嵌套层级保持一致缩进。具体宽度及制表符/空格策略交给选定 Formatter；避免手工对齐与工具输出互相冲突。
- 参数列表或同一组赋值只有在便于阅读且 Formatter 能保持时才对齐。避免跨不相关语句堆砌空格。右括号和句号按团队配置放置。
- 逻辑步骤之间需要分隔时使用一个空行。避免无意义的装饰线、行尾空格和连续空行；保留紧邻相关代码、解释原因的注释。
- 不借“格式化”之名悄悄改名、调整执行顺序、替换语法结构、改 SQL 或修改注释。这类修改属于重构，须单独审查。

## FORMAT-DECL-01 显式声明在各自定义域前置

- 全局声明集中放在所属对象的声明区。REPORT 放在事件块之前或 TOP Include，函数组和模块池放在各自的全局声明区或 TOP Include，类属性和类型放在对应的可见性区段。
- METHOD、FORM、FUNCTION、MODULE 或事件块的显式局部声明集中放在各自开头，与执行逻辑之间空一行。内联声明留在使用处，例如 `LOOP ... INTO DATA(...)`、`SELECT ... INTO @DATA(...)`。
- 赋值、取数和调用保留原执行顺序。移动声明若会改变名称解析、初始值或程序行为，按重构处理。变量保持原有作用域。

```abap
FORM collect_rows.
  DATA lt_result TYPE ty_result_tab.
  DATA ls_result TYPE ty_result.

  LOOP AT gt_source INTO DATA(ls_source).
    ls_result = CORRESPONDING #( ls_source ).
    APPEND ls_result TO lt_result.
  ENDLOOP.
ENDFORM.
```

## SQL 与内表处理分块

- 独立 SQL 语句之间至少用一个空行分隔，即使它们在同一个 TRY/IF 中。存在 SELECT、FROM、FOR ALL ENTRIES、WHERE、INTO 等子句时分别换行，连续条件保持一致缩进，不把多个子句挤在一行。
- 查询及其结果内表的紧邻准备操作（例如 SORT 或必要去重）可放在一起，无须强行加空行；下一段独立查询或另一张不同内容内表的处理之前空一行。不同内表分别分块，即使语句很短；同一行结构的连续赋值若属于一个步骤，可以放在一起。
- 不能为了归组而把 SQL/SORT/DELETE 跨检查、异常或其他语句移动。保留执行顺序、筛选、排序键、去重行为及 sy-subrc 检查时机；排版规则不授予修改数据处理的权限。

以下仅演示排版，表名/字段名均为虚构，不是目标可运行代码：

```abap
SELECT field_a
  FROM source_a
  INTO TABLE @lt_a.
SORT lt_a BY field_a.

SELECT field_b
  FROM source_b
  INTO TABLE @lt_b.
SORT lt_b BY field_b.

LOOP AT lt_input INTO ls_input.
  " 单个业务处理步骤
ENDLOOP.
```

Formatter 运行后检查逻辑空行是否保留；无法保留时调整已认可的排版配置，或在改动块恢复分隔。仅有 token 层面的格式检查不能证明运行等价。

## 格式化工具与范围

- 在 ADT 中按项目设置使用 ABAP Source Formatter / Pretty Printer。它可格式化选中代码块或整个对象；功能修改时优先只处理改动的代码块。
- abap-cleaner 可使用团队批准的配置文件处理排版及其他清理规则。`essential`、`default` 只是起点，不是统一强制配置。项目内固定所选配置与工具版本；更新工具后先审查新增或启用的规则。
- CDS DDL、DCL、行为定义等非 ABAP 源文件可能使用不同 Formatter 与约定，不能假设 ABAP Source Formatter 覆盖它们。
- 除非用户明确要求或团队已安排，不在功能修改中混入整个对象的格式化差异。专门的格式化修改应核对 diff，确保只有预期的排版变化。

## 验证

对照修改前后差异，检查 token、字面量、注释和修改范围。若任务授权，保存 ABAP 或 CDS 对象后运行目标系统语法检查。Formatter 成功运行并不能证明语法检查、激活、运行等价或 ATC 通过。报告使用的 Formatter/配置及实际完成的检查。

依据：[SAP Clean ABAP 格式化建议](https://github.com/SAP/styleguides/blob/main/clean-abap/CleanABAP.md#formatting)、[SAP ABAP 代码审查指南](https://github.com/SAP/styleguides/blob/main/abap-code-review/ABAPCodeReview.md#35-code-formatting)、[SAP ADT 格式化文档](https://help.sap.com/docs/abap-cloud/abap-development-tools-user-guide/formatting-abap-source-code)和 [SAP abap-cleaner](https://github.com/SAP/abap-cleaner#what-the-abap-cleaner-tool-offers)。

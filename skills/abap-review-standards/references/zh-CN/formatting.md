# ABAP 代码格式化

本页对应[英文格式化规则](../formatting.md)。项目没有既定风格时使用下列默认建议；项目或团队的 Formatter 配置优先。格式属于可读性约定，不能证明代码正确；单纯风格差异不应作为审计缺陷。

## 默认排版

- 同一项目统一 Formatter 设置。修改既有代码时保持周围代码的关键字大小写、缩进和空格风格；全新代码且没有项目规则时，优先大写 ABAP 关键字，并由 Formatter 管理缩进。
- 每行至多一条 ABAP 语句。过长的方法调用、表达式和 SQL 子句在语义边界换行。以约 120 字符作为可调整的软目标；不要仅为凑数字而割裂标识符、字面量、URL 或生成代码。
- `IF`、`CASE`、`LOOP`、`TRY`、方法和构造表达式的嵌套层级保持一致缩进。具体宽度及制表符/空格策略交给选定 Formatter；避免手工对齐与工具输出互相冲突。
- 参数列表或同一组赋值只有在便于阅读且 Formatter 能保持时才对齐。避免跨不相关语句堆砌空格。右括号和句号按团队配置放置。
- 逻辑步骤之间需要分隔时使用一个空行。避免无意义的装饰线、行尾空格和连续空行；保留紧邻相关代码、解释原因的注释。
- 不借“格式化”之名悄悄改名、调整执行顺序、替换语法结构、改 SQL 或修改注释。这类修改属于重构，须单独审查。

## 工具与范围

- 在 ADT 中按项目设置使用 ABAP Source Formatter / Pretty Printer。它可格式化选中代码块或整个对象；功能修改时优先只处理改动的代码块。
- abap-cleaner 可使用团队批准的配置文件处理排版及其他清理规则。`essential`、`default` 只是起点，不是统一强制配置。项目内固定所选配置与工具版本；更新工具后先审查新增或启用的规则。
- CDS DDL、DCL、行为定义等非 ABAP 源文件可能使用不同 Formatter 与约定，不能假设 ABAP Source Formatter 覆盖它们。
- 除非用户明确要求或团队已安排，不在功能修改中混入整个对象的格式化差异。专门的格式化修改应核对 diff，确保只有预期的排版变化。

## 验证

对照修改前后差异，检查 token、字面量、注释和修改范围。若任务授权，保存 ABAP 或 CDS 对象后运行目标系统语法检查。Formatter 成功运行并不能证明语法检查、激活、运行等价或 ATC 通过。报告使用的 Formatter/配置及实际完成的检查。

依据：[SAP Clean ABAP 格式化建议](https://github.com/SAP/styleguides/blob/main/clean-abap/CleanABAP.md#formatting)、[SAP ABAP 代码审查指南](https://github.com/SAP/styleguides/blob/main/abap-code-review/ABAPCodeReview.md#35-code-formatting)、[SAP ADT 格式化文档](https://help.sap.com/docs/abap-cloud/abap-development-tools-user-guide/formatting-abap-source-code)和 [SAP abap-cleaner](https://github.com/SAP/abap-cleaner#what-the-abap-cleaner-tool-offers)。

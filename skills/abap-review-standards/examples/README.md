# ABAP 开发代码案例 / ABAP development examples

案例使用虚构数据和独立教学对象。先选与你的任务最接近的目录，阅读对象清单、入口、预期结果和失败修正，再按目标系统改写。不要把示例技术对象名直接作为项目交付对象。

These examples use synthetic fixtures. Pick the closest scenario, then adapt its object list, source, expected results and repair steps to the target. The sample baseline is classic SAP GUI ABAP with 7.50-era syntax. Verify the target ABAP release, language version, object signatures, DDIC metadata and authorization before use. The examples include SAP repository setup steps and require manual SAP GUI acceptance by the user under GUI-TEST-01.

| # | 案例 / Scenario | 主要入口 / Entry |
| --- | --- | --- |
| 01 | 财务报表、汇总到明细到凭证 / Finance report and two-level drilldown | [财务报表](01-finance-report/README.md) |
| 02 | 多币种、汇率期间、金额勾稽 / Currency and rate reconciliation | [金额与汇率](02-currency/README.md) |
| 03 | 直接 RFC 服务和报表内存桥接 / Direct RFC and report memory bridge | [RFC 服务化](03-report-rfc/README.md) |
| 04 | FUNCTION ALV 选行与刷新 / Selection and refresh | [ALV 操作](04-alv-actions/README.md) |
| 05 | 选择屏幕、模块池和 ALV 原地报错 / In-place errors | [屏幕消息](05-screen-messages/README.md) |
| 06 | 域、数据元素、表、结构和表类型 / DDIC dependencies | [DDIC 对象](06-ddic/objects.md) |
| 07 | 普通 FM、函数组本地类和 JSON / FM, local class and JSON | [JSON 适配](07-function-group-json/README.md) |
| 08 | 文件导入、逐行结果和事务 / Upload, row results and LUW | [批量导入](08-batch-upload/README.md) |
| 09 | ARC-1 创建函数组与 RFC 排障 / FUGR and RFC troubleshooting | [创建与排障](09-fugr-creation/README.md) |

模型使用顺序 / Agent sequence:

1. 先列出实际对象、业务键、依赖和预期输出。Identify objects, business keys, dependencies and expected output.
2. 先交付最小完整链路，再加目标必需的变体。Build one complete path before adapting variants.
3. 从样本输入预测明细、汇总和失败行为，再核对结果。Predict and check rows, totals and failure outcomes.
4. 失败后先检查可观测状态，只修改有证据的部分，再重跑失败场景。Inspect evidence, correct one established cause, then repeat the failing case.

独立的 [z_demo_delivery.abap](z_demo_delivery.abap) 继续用于最小计算和错误结果练习。它可以先于 DDIC 依赖较多的案例阅读。

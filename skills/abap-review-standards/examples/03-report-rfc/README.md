# 03 报表服务化与 RFC

部署 [共享 DDIC](../06-ddic/objects.md)、[共享服务和报表](../01-finance-report/README.md) 后，在新建示例组 ZFG_DEMO_EXPENSE 内创建 [RFC 函数模块](zr_demo_expense_rfc_read.abap)。注释中的参数需要通过函数模块元数据维护，设置远程启用并核对外部客户端可见的参数类别。IV_DOC 和 EV_ERROR 为 STRING，采用前先确认调用端支持。大批明细走 TABLES ET_DETAIL，状态及数量走 EXPORTING。正式接口按预估量设计限制或分页。

直接方案是 RFC 调用共享服务。外部入参 101 规范化为内部十位键，响应中的编号为 101。已补零的同一入参得到一致结果。输入超长或非数字时返回中文错误、0 条明细。没有业务含义的全零外部表示为 0。

旧报表桥接时，采用 [桥接类](zcl_demo_expense_bridge.abap)，在 RFC 中将直接取数的单行改为调用桥接类。桥接类分配本次调用 ID、无界面执行 REPORT、导入类型化结果并清理内存。REPORT 的无界面分支调用原始业务服务。保持数据消费在同一服务端调用链内，外部 RFC 只接收参数结果。

用 [无界面核对报告](z_demo_bridge_check.abap) 连续比较直接调用、桥接、失败后重试。缺失载荷时修正内存 ID 和头模式路由，检查报告仍不打开 GUI。本地 SAP 报告核对与外部客户端联调分别记录。

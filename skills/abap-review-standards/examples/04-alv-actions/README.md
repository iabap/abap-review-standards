# 04 FUNCTION ALV 批量操作

创建 [REPORT](zr_demo_alv_actions.abap) 并在其 GUI 状态维护 DEMO_ALV。保留返回、退出、取消及 ALV 所需标准功能，再增加 ZALL（全选）、ZNONE（全不选）、ZVIS（选择可见行）、ZUNVIS（取消可见行选择）、ZAPPLY（模拟处理可见选中行）。程序描述为「批量选择演示（ZR_DEMO_ALV_ACTIONS）」。

目标系统核实全屏 FUNCTION ALV 与 Grid 获取方式。检查 CHECK_CHANGED_DATA 和 GET_FILTERED_ENTRIES 的实际签名及索引映射。可见范围是筛选后的业务行集合。全选覆盖已加载且符合条件的行。执行仅处理筛选后可见且符合条件的已选行，并将其稳定业务键交给处理逻辑。

验收先选中 A01，再筛选只显示 A03，点击「选择可见行」，最后点击模拟处理。仅 A03 进入处理，隐藏的 A01 保持原选择，A02 即使被手动勾选也不能执行。再排序、取消可见行选择并刷新。若编辑刚勾选的值丢失，检查回调是否先调用 CHECK_CHANGED_DATA。若选错行，检查过滤索引对应的绑定内表，并检查后续处理只使用业务键。

[SAP Grid 过滤索引说明](https://help.sap.com/saphelp_SNC700_ehp01/helpdata/en/0a/b552fdd30911d2b467006094192fe3/content.htm)。

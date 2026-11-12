# 07 函数组与 JSON

建立示例组 ZFG_DEMO_PAYLOAD。组的 TOP Include 引用 [本地类定义](lzfg_demo_payload_d01.abap)，函数组主程序的实现区引用 [本地类实现](lzfg_demo_payload_p01.abap)。按目标生成和确认实际 Include 名称及位置。创建 [普通 FM](z_demo_payload_read.abap) 和 [远程 FM](z_rfc_demo_payload_build.abap)。函数签名按注释维护，RFC TABLES 结构见 [DDIC](../06-ddic/objects.md)。

普通 FM 直接校验并返回编号。JSON 入口使用本地类，先校验全部输入，再用 sXML JSON writer 输出数组。NOTE_STATE 取 V（含空字符串）、N（JSON null）、M（属性省略）。编号是外部字符串，样例中的 0007 等前导零有业务意义。RFC 固定字符字段只承载本示例；若空格也有业务意义，需要单独约定长度和表示。

传入 0007/V/空、0008/N/空、0009/M/空和 0010/V/带引号与反斜杠的文本，解析后比较 [预期 JSON](expected.json)。将第二行改为 N 且给非空文本，预期输出清空并返回可操作错误。再发有效请求，预期没有上次的错误状态。可运行[本地连续调用 REPORT](z_demo_payload_check.abap)检查失败后的输出清理，再用外部客户端比较完整样例。调用方只有在 EV_ERROR 为空且序列化成功时才发送。先核实目标 writer 的方法、异常及空字符串行为，再联调。

[SAP sXML 解析与生成 JSON](https://help.sap.com/doc/abapdocu_750_index_htm/7.50/en-US/abenabap_json_sxml.htm)。

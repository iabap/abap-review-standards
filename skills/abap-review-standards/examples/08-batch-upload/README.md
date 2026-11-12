# 08 批量文件校验与保存

部署 [DDIC 教学表](../06-ddic/objects.md)、[解析及写入服务](zcl_demo_batch_import.abap) 和 [上传报告](zr_demo_batch_import.abap)。程序描述「批量导入演示（ZR_DEMO_BATCH_IMPORT）」，选择文本维护「UTF-8 文件」及「正式保存」。输入为 UTF-8 TSV，无表头，金额单位为整数分，文件样本见 [example.tsv](example.tsv)。目标核实前台上传签名和 UTF-8 行为。路径、读取和行数校验在选择屏幕执行事件完成，失败时保留输入。

取消正式保存时只校验，预期第 1、2、6 行 READY，第 3、4、5 行 INVALID。正式保存只在授权的教学客户端执行，报告拥有 LUW，服务返回逐项结果且不提交。合法行写入，非法行保留原因。第二次提交将已有业务键标为 DUPLICATE，主键保证不覆盖旧值。数据库异常回滚本次尚未提交的行。生产导入按实际接口扩展授权、文件大小、后台入口和分包策略。

需要人工选择后保存时，复用 [04 的稳定键选择方式](../04-alv-actions/README.md)。ALV 输出映射 LINE_NO、EXT_ID、STATUS，将 READY 设为可选。点击保存前同步复选框并取得可见且可操作的键，用[选中行移植片段](selected_batch_action.abap)把未选的 READY 置为 SKIPPED，再调用同一个保存服务和提交分支。逐行状态刷新至 ALV。直接使用本例报告时，正式保存范围为文件中全部 READY 行。

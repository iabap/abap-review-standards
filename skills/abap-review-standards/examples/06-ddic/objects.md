# DDIC 对象定义

先按目标环境核实标准数据元素及域，再在同一教学包中依次激活域、数据元素、结构、表类型、透明表和代码对象。下表中自定义数据元素与域同名，短、中、长标签均维护中文。若实际项目已有语义相同的对象，沿用项目对象及命名。

| 数据元素和域 | 域类型 | 标签 / 特性 |
| --- | --- | --- |
| ZDEM_EXP_COMPANY | CHAR 4 | 示例公司代码 |
| ZDEM_EXP_DOC | CHAR 10 | 内部凭证号 / ALPHA |
| ZDEM_EXP_DOC_EXT | CHAR 10 | 外部凭证号 / 无转换例程 |
| ZDEM_EXP_YEAR | NUMC 4 | 会计年度 |
| ZDEM_EXP_ITEM | NUMC 3 | 凭证行项目 |
| ZDEM_EXP_PERIOD | CHAR 6 | 汇率期间 / YYYYMM |
| ZDEM_EXP_CUR | CUKY 5 | 币种 / 可用时复用已核实的标准货币键元素及域 |
| ZDEM_EXP_AMT | CURR 15,2 | 金额 / 支持负值 |
| ZDEM_EXP_RATE | DEC 12,6 | 汇率 / 目标币每单位原币 |
| ZDEM_EXP_FLAG | CHAR 1 | 标识 / 空或 X |
| ZDEM_EXP_NOTE | CHAR 30 | 汇率期间说明 |
| ZDEM_BATCH_ID | CHAR 20 | 外部记录编号 / 前导零有意义 |
| ZDEM_BATCH_CENT | INT4 | 金额分值 / 有符号整数 |
| ZDEM_PAYLOAD_ID | CHAR 40 | 外部报文编号 |
| ZDEM_PAYLOAD_STATE | CHAR 1 | 备注状态 / V、N、M |
| ZDEM_PAYLOAD_NOTE | CHAR 120 | 备注文本 |

## 费用明细 ZDEM_EXP_ROW

| 字段 | 数据元素 | 参考字段 |
| --- | --- | --- |
| COMPANY | ZDEM_EXP_COMPANY | |
| DOC_NO | ZDEM_EXP_DOC | |
| FISC_YEAR | ZDEM_EXP_YEAR | |
| ITEM_NO | ZDEM_EXP_ITEM | |
| DOC_CUR | ZDEM_EXP_CUR | |
| DOC_AMT | ZDEM_EXP_AMT | ZDEM_EXP_ROW-DOC_CUR |
| LOCAL_CUR | ZDEM_EXP_CUR | |
| LOCAL_AMT | ZDEM_EXP_AMT | ZDEM_EXP_ROW-LOCAL_CUR |
| GROUP_CUR | ZDEM_EXP_CUR | |
| GROUP_AMT | ZDEM_EXP_AMT | ZDEM_EXP_ROW-GROUP_CUR |
| FX_CUR | ZDEM_EXP_CUR | |
| FX_AMT | ZDEM_EXP_AMT | ZDEM_EXP_ROW-FX_CUR |
| RATE_PERIOD | ZDEM_EXP_PERIOD | |
| FX_RATE | ZDEM_EXP_RATE | |

## 汇总 ZDEM_EXP_SUM 与 RFC 明细 ZDEM_EXP_RFC

ZDEM_EXP_SUM 复制上表的 COMPANY 和 DOC_CUR 至 FX_RATE，省略 DOC_NO、FISC_YEAR、ITEM_NO。金额参考均改为本结构对应币种字段。追加 MIXED_PERIOD 和 MIXED_RATE（ZDEM_EXP_FLAG）、RATE_NOTE（ZDEM_EXP_NOTE）。业务汇总键为 COMPANY、DOC_CUR、LOCAL_CUR、GROUP_CUR、FX_CUR。

ZDEM_EXP_RFC 复制完整明细结构。DOC_NO 改用 ZDEM_EXP_DOC_EXT，金额参考改为本结构对应币种字段。示例 RFC 金额只支持样本里的两位小数币种，真实接口需明确内部与外部金额表示。可建立标准表类型 ZTT_DEMO_EXP_ROW，以 ZDEM_EXP_ROW 为行类型、显式指定 COMPANY、DOC_NO、FISC_YEAR、ITEM_NO 为非唯一键。案例服务类自身使用空键，按完整业务键显式筛选。

## JSON 和上传对象

- 结构 ZDEM_PAYLOAD_ITEM，字段 ID、NOTE_STATE、NOTE 分别使用 ZDEM_PAYLOAD_ID、ZDEM_PAYLOAD_STATE、ZDEM_PAYLOAD_NOTE。例中以字符字段兼容平面 RFC 行。
- 客户端相关透明表 ZDEM_BATCH_LOG，键为 MANDT（复用标准数据元素 MANDT）和 EXT_ID（ZDEM_BATCH_ID），非键字段 AMOUNT_CENT（ZDEM_BATCH_CENT）。设置应用表交付类 A、适合教学数据的小容量、禁用表缓冲。正式执行只在获准教学系统运行。
- 真实有数量的结构，将数量定义为适用的 QUAN 元素并引用对应 UNIT 元素字段。货币和单位参考都应指向本行的实际组件，生产口径和小数位在目标核实。

部署后运行 [DDIC 类型核对 REPORT](z_demo_ddic_check.abap)，检查字段映射和币种配对。

常见失败是金额字段引用了另一组币种，ALV 看起来能显示却使用了错误精度。修正 DDIC 和 ALV 字段目录两处绑定，用同一行的原币、账面金额与折算金额分别核对。

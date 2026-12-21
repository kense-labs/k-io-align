# 对齐布局接口草案

建议导入名为 `io_align`。以下为讨论用伪签名，未承诺 K ABI。

```text
pad_to(buf&, align, fill, added&) -> i64
place_field(lay&, field_size, field_align, offset&) -> i64
finish_layout(lay&, total_size&) -> i64
align_up(val, align, out&) -> i64
align_down(val, align, out&) -> i64
padding_for(val, align, out&) -> i64
is_aligned(val, align) -> bool
align_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 流分片，首个夹具使用「为对齐布局构造最小有效流分片，调用 pad_to。对照组覆盖空分片、逐字节分片与整段输入」 |
| 成功 | 返回已消费长度与剩余字节，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。容量不足时不覆盖未消费字节 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

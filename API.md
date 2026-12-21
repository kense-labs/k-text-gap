# 光标缓冲接口草案

建议导入名为 `text_gap`。以下为讨论用伪签名，未承诺 K ABI。

```text
move_gap(g: GapBuf&, pos: i64) -> i64
insert_bytes(g: GapBuf&, s: const u8[:]) -> i64
delete_before(g: GapBuf&, n: i64) -> i64
delete_after(g: GapBuf&, n: i64) -> i64
byte_at(g: GapBuf&, pos: i64) -> i64
text_len(g: GapBuf) -> i64
cursor_pos(g: GapBuf&) -> i64
free_space(g: GapBuf&) -> i64
clear_gap(g: GapBuf&)
to_bytes(g: GapBuf, out: u8[>..]&)
gap_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 文本与字符偏移，首个夹具使用「为光标缓冲构造最小有效文本与字符偏移，调用 move_gap。对照组覆盖ASCII、汉字、组合音标与空串」 |
| 成功 | 返回文本结果与位置映射，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。无效序列返回首个错误的字节位置 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

# 频数直方图接口草案

建议导入名为 `visual_histogram`。以下为讨论用伪签名，未承诺 K ABI。

```text
count_bins(input, options) -> Result
histogram_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 数据系列与视口参数，首个夹具使用「为频数直方图构造最小有效数据系列与视口参数，调用 count_bins。对照组覆盖常数列、负值和空系列」 |
| 成功 | 返回图元及交互映射，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺失值不得产生非法绘图坐标 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

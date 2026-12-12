# 即时绘图上下文接口草案

建议导入名为 `vector_canvas`。以下为讨论用伪签名，未承诺 K ABI。

```text
draw_path(input, options) -> Result
canvas_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 路径和绘制属性，首个夹具使用「为即时绘图上下文构造最小有效路径和绘制属性，调用 draw_path。对照组覆盖闭合曲线、自交图形和空路径」 |
| 成功 | 返回图元或像素覆盖，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。退化几何不产生无穷坐标 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

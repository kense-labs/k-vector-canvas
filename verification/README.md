# 有限域契约验证

- 实现提交 `5fa53f3e3b9bd3ce5d3fe6e9277b993d0fd205a7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 即时二维绘图上下文，维护缩放倍率、裁剪框与累计绘制次数，验证绘制包围盒缩放后与裁剪区相交状态。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 2 个，为假的有 10 个。
- 输入边界为画布尺寸、缩放倍率(0..4000)与路径包围盒共 24 组即时绘图验证。
- 契约文件 SHA-256 为 `42bf58047e343ef09f0155bc254dea7ea96cfe44e36a3982ed9f1fc697c3b553`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ctx.scale_milli <= 0 || ctx.scale_milli > 16000 {` 改为 `    if ctx.scale_milli < 0 || ctx.scale_milli > 16000 {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

# 有限域契约验证

- 实现提交 `cf39eddb33b2a4386cd315e084d945a3d6390610`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为2 的幂对齐布局与填充器，拒绝非 2 的幂对齐值，计算最小补齐字节并向缓冲追加指定填充字节使总长度整除对齐边界。
- [独立判据及枚举](model.k) 生成 72 个观察值，期望为真的有 36 个，为假的有 36 个。
- 输入边界为初始长度 0..9 与对齐值 0..16 的组合，核对 2 的幂判定、补齐长度范围 [0, align-1] 及最终对齐整除性。
- 契约文件 SHA-256 为 `d7299800ba10228272659f6f22a7bf403eb0f651cfa6003bcaf1aa5a652fd0e2`。

## 结果

```text
states: 143 generated, 72 distinct, 0 left on queue, depth 2
actions (times enabled): Done=71 Evaluate=71
VERDICT: PASS
states: 145 generated, 73 distinct, 0 left on queue, depth 2
actions (times enabled): Done=72 Evaluate=72
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if !io_align_core::is_pow2(align)` 改为 `if align <= 0` 后，第 27 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

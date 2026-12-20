# 有限域契约验证

- 实现提交 `03b8ff4737dcfb0f14e16b0ff1c4b814cf2df2fd`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为LSM 分层查找引擎，从 L0 到 L2 由新到旧检索，遇墓碑立即终止并返回不存在，绝不穿透泄露旧层已删除值。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 13 个，为假的有 14 个。
- 输入边界为L0/L1/L2 三层状态(空/值/墓碑)全部 27 种组合与非法键测试共 36 组查找。
- 契约文件 SHA-256 为 `1a9752a3ec1e253f8b69a222343b26da397c37e6bbb769353336e1a2ea404916`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if st == 2 { return LsmLookup { ok: false, rc: 2, level: lv, value: 0 }; }` 改为 `        if st == 2 { continue; }` 后，第 7 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

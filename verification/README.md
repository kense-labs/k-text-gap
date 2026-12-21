# 有限域契约验证

- 实现提交 `5ea69fe931b947163e06cc5550dcd19ce49f1e7a`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为定容光标间隙缓冲，支持向左/向右平移间隙并在光标处插入或退格删除，保持逻辑字符序列在任意光标移动下完全不变。
- [独立判据及枚举](model.k) 生成 63 个观察值，期望为真的有 49 个，为假的有 14 个。
- 输入边界为初始 6 字节文本与不同间隙起点下，目标光标位置 -1..7 的全组合，核对边界校验、间隙位置与逻辑文本不变式。
- 契约文件 SHA-256 为 `1c358bea56810118b07dfa333eaff15d346d932f21f34f43026261744e1206fd`。

## 结果

```text
states: 125 generated, 63 distinct, 0 left on queue, depth 2
actions (times enabled): Done=62 Evaluate=62
VERDICT: PASS
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if pos < 0 || pos > logical_len` 改为 `if pos < 0 || pos >= logical_len` 后，第 7 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

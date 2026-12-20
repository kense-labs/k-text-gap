# k-text-gap

K0035 · 光标缓冲 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

定容光标间隙缓冲，支持向左/向右平移间隙并在光标处插入或退格删除，保持逻辑字符序列在任意光标移动下完全不变。

## 架构与安装

根门面 [`text_gap.k`](text_gap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_gap;`：

```sh
k add kense-labs/k-text-gap --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_gap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：初始 6 字节文本与不同间隙起点下，目标光标位置 -1..7 的全组合，核对边界校验、间隙位置与逻辑文本不变式。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

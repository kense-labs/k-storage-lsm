# k-storage-lsm

K0666 · 分层合并引擎 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

LSM 分层查找引擎，从 L0 到 L2 由新到旧检索，遇墓碑立即终止并返回不存在，绝不穿透泄露旧层已删除值。

## 架构与安装

根门面 [`storage_lsm.k`](storage_lsm.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import storage_lsm;`：

```sh
k add kense-labs/k-storage-lsm --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](storage_lsm.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：L0/L1/L2 三层状态(空/值/墓碑)全部 27 种组合与非法键测试共 36 组查找。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

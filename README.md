# k-column-rolling

K0731 · 移动窗口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

移动窗口滑动聚合内核，按窗口大小 win 与最小观测数 min_periods 计算尾窗总和，不足 min_periods 标记为空输出。

## 架构与安装

根门面 [`column_rolling.k`](column_rolling.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_rolling;`：

```sh
k add kense-labs/k-column-rolling --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_rolling.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：窗口大小 0..4、min_periods 0..4 与 4 元素列共 32 组移动窗口计算。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

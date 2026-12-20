# k-ml-metrics

K1698 · 预测质量指标 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二分类混淆矩阵（TP/FP/TN/FN）与准确率、精确率、召回率、F1 指标计算器，校验二值标签并保持计数守恒。

## 架构与安装

根门面 [`ml_metrics.k`](ml_metrics.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ml_metrics;`：

```sh
k add kense-labs/k-ml-metrics --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ml_metrics.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：样本长度、非法标签与全正/全负/混合预测共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

# k-vector-sdf

K1459 · 有符号距离字体 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 有符号距离场(SDF)字形图元求值器，计算矩形字形外/内有符号距离并按扩散半径映射为 0..255 抗锯齿覆盖值。

## 架构与安装

根门面 [`vector_sdf.k`](vector_sdf.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vector_sdf;`：

```sh
k add kense-labs/k-vector-sdf --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vector_sdf.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：采样点位置(内/边/外)、半宽与扩散半径(0..16)共 24 组 SDF 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

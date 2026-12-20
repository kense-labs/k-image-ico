# k-image-ico

K1410 · 应用图标 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K ICO/CUR 图标目录解析器，解码 ICONDIR 与 ICONDIRENTRY(0 映射到 256px)，校验偏移不越界并选出最接近目标尺寸的条目。

## 架构与安装

根门面 [`image_ico.k`](image_ico.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import image_ico;`：

```sh
k add kense-labs/k-image-ico --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](image_ico.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：类型码(1/2/3)、条目数 0..3、越界偏移与目标尺寸共 32 组图标目录验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

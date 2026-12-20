# k-audio-channels

K1554 · 声道混合 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 声道混音矩阵(Stereo->Mono 下混与 Mono->Stereo 上混)，防削波饱和限幅至 [-32768,32767] 并校验声道配置。

## 架构与安装

根门面 [`audio_channels.k`](audio_channels.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_channels;`：

```sh
k add kense-labs/k-audio-channels --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_channels.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源/目标声道数(0..3)与左右声道样本值共 24 组声道混合验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

# k-realtime-rtmp

K0555 · 推流协议 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RTMP 推流消息分块封装：校验发布态、媒体类型（Audio=8/Video=9/Data=18）、单调时间戳与块大小 128..65536 切片计数。

## 架构与安装

根门面 [`realtime_rtmp.k`](realtime_rtmp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import realtime_rtmp;`：

```sh
k add kense-labs/k-realtime-rtmp --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](realtime_rtmp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：推流态、消息类型、时间戳单调/回退、块大小边界及载荷字节数组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

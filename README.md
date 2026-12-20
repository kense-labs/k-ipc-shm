# k-ipc-shm

K1104 · 共享环形队列 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

共享内存环形队列槽位分配器，维护头尾回绕与对端存活状态，满环或对端退出时拒绝写入。

## 架构与安装

根门面 [`ipc_shm.k`](ipc_shm.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ipc_shm;`：

```sh
k add kense-labs/k-ipc-shm --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ipc_shm.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：对端存活、当前占用 0..4 与消息长度共 36 组共享环槽位获取校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

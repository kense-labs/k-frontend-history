# k-frontend-history

K1348 · 页面历史路由 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

前端 SPA 历史路由栈引擎，支持 push/back/forward 跳转并在中间位置 push 时截断旧前进历史。

## 架构与安装

根门面 [`frontend_history.k`](frontend_history.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import frontend_history;`：

```sh
k add kense-labs/k-frontend-history --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](frontend_history.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：栈长、当前游标与导航动作（push/back/forward）共 48 组路由历史验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

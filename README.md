# k-etl-lineage

K0755 · 字段血缘追踪 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

字段血缘追踪器，沿上游依赖边回溯至根源字段，检测并拒绝环状血缘依赖，返回上游跳数与根源字段编号。

## 架构与安装

根门面 [`etl_lineage.k`](etl_lineage.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_lineage;`：

```sh
k add kense-labs/k-etl-lineage --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_lineage.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：节点数 4、目标字段 0..4 与有环/无环上游链组合共 30 组血缘追踪。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

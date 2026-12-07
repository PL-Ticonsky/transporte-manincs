# Transporte Manints · 货运管理

[Español](README.md) · [English](README.en.md) · **简体中文**

高级数据库课程项目，跟踪货运请求从首次报价到行程结算的全过程。Spring Boot 提供网页界面和 REST API。PostgreSQL 执行业务规则，处理事务、权限与审计；Neo4j 独立存储哥伦比亚公路网模型。

## 业务流程

- 商务环节将订单、报价和付款与仓库及供应商关联。确认付款和更新报价状态在同一事务内完成。
- 运营环节管理运单、驾驶员、设备和行程结算。数据库验证驾照、运力及可用性。
- 工作队列按角色展示可用操作与报表。网页 API 目前未使用 Neo4j 图自动计算路线。

## 本地运行

安装 JDK 17 或更高版本（开发使用 21）、Maven，以及包含 `unaccent`、`createdb` 和 `psql` 的 PostgreSQL。从仓库根目录执行以下命令，创建数据库并启动应用：

```sh
createdb -U postgres manints_pruebas
psql -X -U postgres -d manints_pruebas -v ON_ERROR_STOP=1 -f sql/00_instalar.sql
export TRANSPORTE_DB_URL='jdbc:postgresql://127.0.0.1:5432/manints_pruebas?currentSchema=public'
cd API
mvn spring-boot:run
```

打开 [localhost:8080](http://127.0.0.1:8080/)，使用安装脚本创建的测试账户登录。原版 README 说明角色分配、数据库配置和演示账户。

## 演示、测试与文档

从仓库根目录执行演示和集成测试。若已安装浏览器依赖，可在集成测试命令后添加 `--interfaz` 检查网页流程。

```sh
python3 API/tests/demostracion.py
python3 API/tests/integracion.py
```

- [本地演示指南](API/GUIA_DEMOSTRACION.md)与[集成测试指南](API/GUIA_PRUEBAS.md)
- [REST API](API/README.md)、[付款事务](docs/TRANSACCION.md)与[关系数据模型](docs/MODELO.md)
- [Neo4j 公路网](NOSQL/README.md)、[测试记录](docs/evidencias/README.md)与[扩展最终报告（PDF）](docs/entrega-final/EntregaFinal_Ampliada.pdf)

# 网上电商平台

这是一个用于课程答辩演示的网上电商平台。项目保留原有商城业务功能，并补充了基于 Spring Cloud 的技术栈演示模块，可现场展示商品浏览、用户中心、购物车、订单、商品服务、缓存、消息队列、服务注册发现和服务间调用。

## 技术栈

| 技术 | 项目中的用途 |
| --- | --- |
| Spring Boot / Spring | 原业务系统及微服务应用容器、配置和依赖注入 |
| Spring MVC | 商城接口与微服务 REST API |
| MyBatis Plus | 访问 MySQL 商品、用户、订单等业务数据 |
| Redis | 商品缓存和商品热度排行榜 |
| RabbitMQ | 商品访问事件的异步发布与消费 |
| Vue 3 | 微服务技术演示页面 |
| Node.js | Vue 3 页面构建和本地开发服务器 |
| Spring Cloud Nacos | Gateway、商品服务、推荐服务的注册与发现 |
| Spring Cloud Gateway | 统一 API 入口和路由 |
| OpenFeign | 推荐服务调用商品服务 |

## 目录结构

```text
.
├─ src/                         原网上电商平台业务系统
├─ database/                    建库脚本、正式数据更新脚本与图片来源
├─ cloud-platform/
│  ├─ common-api/               公共接口模型
│  ├─ gateway-service/          Spring Cloud Gateway
│  ├─ product-service/          商品服务、MyBatis Plus、Redis、RabbitMQ
│  ├─ recommendation-service/   推荐服务、OpenFeign、RabbitMQ、Redis
│  ├─ vue3-app/                 Vue 3 + Node.js 演示页面
│  ├─ infra/                    Nacos、Erlang、RabbitMQ 下载与安装脚本
│  └─ 答辩演示说明.md
├─ pom.xml                      原业务系统 Maven 配置
└─ cloud-platform/pom.xml       微服务聚合 Maven 配置
```

## 环境要求

- Windows 10/11 与 PowerShell
- JDK 17（原业务系统兼容 Java 8，整套演示建议统一使用 JDK 17）
- Maven 3.8+
- MySQL 8
- Node.js 18+
- 可访问互联网，用于首次下载 Maven 依赖和基础设施安装包

## 数据库准备

1. 在 MySQL Workbench 中执行 `database/00_schema.sql`，创建并初始化 `springboot707pd` 数据库。
2. 按编号依次执行：
   - `database/01_content_upgrade.sql`
   - `database/02_caoxinyao_demo_user_orders.sql`
   - `database/03_update_project_name_and_banners.sql`
3. 根据本机 MySQL 账号修改以下配置：
   - `src/main/resources/application.yml`
   - `cloud-platform/product-service/src/main/resources/application.yml`

仓库中的默认配置为本机课程演示环境：MySQL 用户 `root`、密码 `123456`。

## 构建与启动

在项目根目录执行：

```powershell
# 构建原业务系统
.\mvnw.cmd clean package -DskipTests

# 首次准备 Nacos、Erlang、RabbitMQ
powershell -ExecutionPolicy Bypass -File .\cloud-platform\infra\setup-infra.ps1

# 构建微服务和 Vue 3 页面
powershell -ExecutionPolicy Bypass -File .\cloud-platform\build-all.ps1

# 启动全部演示服务
powershell -ExecutionPolicy Bypass -File .\cloud-platform\start-all.ps1
```

基础设施安装包、运行目录、日志和编译产物不会提交到 Git，首次运行时由脚本生成。

## 演示地址

| 地址 | 用途 |
| --- | --- |
| http://127.0.0.1:8081/springboot707pd/front/index.html | 网上电商平台业务系统 |
| http://127.0.0.1:5173 | Vue 3 微服务技术演示 |
| http://127.0.0.1:8848/nacos | Nacos 控制台 |
| http://127.0.0.1:9000/api/products | Gateway 商品接口 |

答辩演示用户：`caoxinyao`，密码：`123456`。

更完整的现场演示顺序见 [cloud-platform/答辩演示说明.md](cloud-platform/答辩演示说明.md)。

## 停止服务

```powershell
powershell -ExecutionPolicy Bypass -File .\cloud-platform\stop-all.ps1
```

## 说明

本项目用于课程学习和答辩演示。提交仓库前已排除本机基础设施运行环境、安装包缓存、数据库备份、日志和构建产物，其他成员克隆后可按照上述步骤重新构建运行。

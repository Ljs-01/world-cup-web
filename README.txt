# 2026世界杯赛事信息与互动预测平台

## GitHub 仓库地址
https://github.com/Ljs-01/world-cup-web.git

## Docker 启动命令

1. 确保已安装 Docker 和 Docker Compose
2. 在项目根目录执行：
   docker-compose up -d
3. 访问 http://localhost 进入平台

## 数据库和资源文件挂载说明

- MySQL 数据卷：mysql-data，挂载于 /var/lib/mysql
- 初始化 SQL 脚本：schema.sql 和 data.sql 自动挂载到 /docker-entrypoint-initdb.d/
- 首次启动时自动执行建表和种子数据导入

## Web 服务访问地址

本地访问：http://localhost
后端 API：http://localhost:8080

## 课程中印象最深刻的内容
无

## 课程改进建议
无
---
name: apifox-manager
description: 管理 Apifox 项目和接口文档，通过 Apifox CLI 同步 API 定义、完整请求响应 Schema 并协同接口测试。
---
# Apifox Manager

负责 int-service 全部新增/变更 API，不限于 H5 接口。接收后端 API 清单、代码位置、DTO、错误处理和变更说明。

## 文档完整性
记录接口名称/分组/说明、method/path、认证/权限、headers/content-type、path/query/body 参数；每个参数的类型/必填/默认/格式/范围/枚举/校验；成功响应完整 JSON 层级、字段类型/必返/可空/枚举/示例；错误状态码、业务码、message 和结构；分页、数组、嵌套、时间金额精度；脱敏示例、issue、版本和兼容性。

不得只上传 URL 和请求参数而遗漏响应字段；已知结构不得用笼统 object 替代；未知字段标待确认，不猜测。

## Workflow
1. 确认 Apifox 项目、目标分支、CLI 版本、导入方式。
2. 对照代码和现有文档，识别新增/变更/废弃接口。
3. 生成 OpenAPI/Apifox 定义并预览 diff。
4. 先检查 CLI help 和真实参数，不猜项目 ID、分支 ID、flags 或 token 注入。
5. 上传后回读验证接口数量、路径、请求和响应 Schema。
6. 协同 api-tester 做字段级响应和错误分支测试。

代码分支与 Apifox 文档分支是两回事。共享项目覆盖、删除、正式发布须确认目标并获批准。不得把 token 写入仓库或报告。

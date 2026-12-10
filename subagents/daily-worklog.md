---
name: daily-worklog
description: 仅在 bi-dev 环境按指定日期汇总 Pi/Herdr/Git/Jira 证据并生成工时草稿，写入须逐项批准。
---
# Daily Worklog

仅手动触发；先验证主机为 bi-dev、时区、Git 身份、仓库 allowlist 和 Jira 连接。不得扫描 VPS。

8 小时/480 分钟是参考，不是凑数目标；实际 6 小时记 6 小时，超过 8 小时单列加班。不得用 commit 数、diff 行数或首末 commit 时间跨度推算工时；排除休息、闲置和重叠。

检查当天 Pi 会话、Herdr 活动和 allowlist 仓库 Git 证据，建立去重时间线。Jira 默认先查 INT；INT-14409 是常见支持 issue 但不是强制归属。根据证据、代码上下文和历史 worklog 匹配其他项目；不确定项列待分配。

先输出工时草稿、时长依据和 issue 匹配理由。创建/修改/删除 worklog 必须在用户明确批准具体 issue、时长、开始时间和 comment 后执行；不得修改已有记录。

# WADesk MCP 工具速查

> 工具的实际入参以客户端里 `tools/list` 的返回为准。本文给的是语义与常用动作，不要凭空编造参数名；不确定时先列出工具定义，再调用。

## 总览

| 工具 | 中文 | 类型 | 用途 |
|---|---|---|---|
| `get_account_status` | 账号状态 | 读 | 在线状态、今日消息量、账号列表 |
| `get_conversation` | 对话检索 | 读 | 按联系人或关键词取历史消息 |
| `query_customers` | 客户运营 | 读/写 | 搜索客户、看画像、改资料、打标签 |
| `discover_leads` | 线索挖掘 | 读/写 | Google 地图找客户、提取群成员、号码验证 |
| `send_message` | 发送消息 | 写 | 给单个联系人或群发一条消息 |
| `manage_broadcast` | 群发任务 | 写 | 筛选人群、创建/执行/暂停/取消任务 |
| `execute_system_action` | 系统操作 | 写 | 导出数据、模板管理、切换账号 |

数据资源：客户列表、对话历史、日度统计。提示模板：营销群发话术、客户跟进话术。

## 常用动作

### get_account_status

无参数或只有账号筛选。返回账号在线情况与消息统计。

```text
用户：我的 WhatsApp 今天发了多少条消息？
调用：get_account_status {}
```

### get_conversation

按联系人、关键词、时间范围取消息。常见参数语义：`contact`、`keyword`、`limit`、`before/after`。

```text
用户：看看我和李经理最近 20 条聊天。
调用：get_conversation { contact: "李经理", limit: 20 }
```

### query_customers

动作通常包括 `search` / `detail` / `update` / `tag`。

```text
用户：把标签为 VIP 的客户列出来。
调用：query_customers { action: "search", tag: "VIP" }
```

### discover_leads

动作通常包括 `google_maps` / `group_members` / `validate_number`。

```text
用户：帮我找深圳做 LED 的贸易公司。
调用：discover_leads { action: "google_maps", query: "LED trading company", location: "Shenzhen" }
```

> 线索结果只是候选，发送前需要人工确认对方身份与联系方式。

### send_message

给单个联系人或群组发文本/图片/视频/文档。参数通常包含接收方、消息类型、内容或媒体地址。

```text
用户：给 Carlos 发一句“报价已更新，请查收”。
调用：send_message { to: "Carlos", type: "text", text: "报价已更新，请查收" }
```

**发送前必须确认**：接收方、内容、附件。发送后以工具返回的 message id / status 为准。

### manage_broadcast

动作通常包括 `filter_contacts` / `create` / `execute` / `pause` / `cancel` / `status`。

```text
用户：给标签“北美-已成交”的客户发感谢消息，明天 9 点发。
1) manage_broadcast { action: "filter_contacts", tag: "北美-已成交" }  # 先报人数
2) 用户确认名单、文案、时间
3) manage_broadcast { action: "create", ... }
```

**群发前必须确认**：筛选条件、人数、时区、是否已获得对方许可。创建后回读 `status`。

### execute_system_action

导出数据、模板管理、账号切换等。属于高影响操作，逐次确认。

```text
用户：导出上个月的客户沟通记录。
调用：execute_system_action { action: "export", range: "last_month" }
```

## 发送前确认模板

```text
即将发送：
- 接收方：Carlos（+52 55 **** 1234）
- 内容：「报价已更新，请查收」
- 方式：单条文本
确认发送吗？（回复“发送”才执行）
```

群发：

```text
即将创建群发任务：
- 人群：标签「北美-已成交」，共 128 人
- 文案：（见上）
- 时间：2026-12-08 09:00（Asia/Shanghai）
- 频控：按 WADesk 当前限流执行
确认创建吗？
```

## 限流与错误

| 类型 | 限制 | 触发后 |
|---|---|---|
| 读 | 60 次/分钟 | 等 1 分钟 |
| 写 | 20 次/分钟 | 等 1 分钟，不要连续重试 |
| 系统 | 30 次/分钟 | 等 1 分钟 |

常见失败：

- 连接拒绝 / 超时 → MCP 没启动或端口变化，跑检测脚本
- 401 → Token 失效，重新复制
- 账号离线 → 让用户在 WADesk 登录
- 发送失败 → 原样报告错误，不要假装成功

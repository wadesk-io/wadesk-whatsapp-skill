# 安装与连接配置

WADesk 的 MCP Server 跑在本机，任何支持 **Streamable HTTP** 自定义 MCP 的客户端都能连。下面按客户端给出配置方式。

## 架构

```text
AI 客户端（WorkBuddy / 千问办公 / Claude Code / Codex / Cursor / OpenClaw / …）
        │  Streamable HTTP + Bearer Token
        ▼
WADesk 本地 MCP Server（127.0.0.1:8080，端口以客户端显示为准）
        │
        ▼
WADesk 客户端（已登录的 WhatsApp 账号）
        │
        ▼
WhatsApp
```

MCP 通信只走本机回环，不经过公网；但 AI 客户端本身的模型推理通常在云端，发给模型的对话内容仍会离开本机，敏感信息请先脱敏。

## 前置条件

- WADesk 桌面客户端（macOS / Windows），已登录至少一个 WhatsApp 账号
- 一个支持自定义 MCP、且支持 Streamable HTTP 的 AI 客户端
- 两者装在同一台电脑

## 第 1 步：安装并登录 WADesk

- 下载：<https://wadesk.io/cn/download>
- 安装后打开，扫码登录 WhatsApp
- 免费版支持 2 个 WhatsApp 端口，MCP 功能全版本可用

## 第 2 步：启动 MCP 服务

1. 打开 WADesk → **设置**
2. 找到 **MCP 服务** → 点击 **启动**
3. 记下界面显示的**端口**（默认 8080，可能变化）
4. 点击 **复制**，拿到连接配置

配置形如：

```json
{
  "mcpServers": {
    "wadesk": {
      "type": "streamable-http",
      "url": "http://127.0.0.1:8080/mcp",
      "headers": {
        "Authorization": "Bearer wad-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
      }
    }
  }
}
```

- `url` 的端口必须与 WADesk 当前显示一致
- `Authorization` 是 `wad-` + 32 位十六进制
- Token 等同于操作权限，不要发到群里或写进代码仓库

## 第 3 步：在客户端添加连接器

### WorkBuddy

1. 左侧边栏 → **连接器** → **更多连接器** → **自定义连接器** → **配置 MCP**
2. 粘贴上面的 JSON → 保存
3. 回到连接器列表，打开 **WADesk** 的开关
4. 新建任务，问“我的 WhatsApp 账号在线吗”

### 千问办公（QwenWork）

1. 打开桌面端 → 左侧 **扩展** → **连接器**
2. 右上角 **+ 添加** → **粘贴 JSON 配置** → 导入
3. 到「已安装」→「自定义」打开开关
4. **新建一个对话任务**（开关变更后旧对话不会加载新工具）
5. 问“我的 WhatsApp 账号在线吗”

JSON 导入失败时，可手动填写：服务器类型 **Streamable HTTP**、名称 `wadesk`、地址与 Headers 同上。

### Claude Code

```bash
claude mcp add --transport http wadesk http://127.0.0.1:8080/mcp \
  --header "Authorization: Bearer wad-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
```

### Codex

在 Codex 的 MCP 配置里添加一个 Streamable HTTP 服务器（`url` + `Authorization` 头），或把 `mcpServers` 配置粘贴到客户端支持的 MCP 设置中。

### Cursor

`~/.cursor/mcp.json`（或项目 `.cursor/mcp.json`）的 `mcpServers` 中加入上面的配置。

### OpenClaw

在 OpenClaw 的 MCP 配置中加入同一个 `mcpServers` 项；或把本仓库作为 Skill 安装到 `~/.openclaw/skills/wadesk-whatsapp/`。

### 其他客户端

支持 Streamable HTTP 自定义 MCP 的客户端，把 `mcpServers` 配置粘贴到对应位置即可；只支持 SSE 的客户端请使用服务端提供的 SSE 端点。

## 第 4 步：验证

在**新对话**里依次试：

1. “我的 WhatsApp 账号在线吗？” → 应调用 `get_account_status`
2. “看一下我和 XX 最近 10 条聊天” → 应调用 `get_conversation`

能看到工具调用和返回结果，说明链路通了。

## 故障排查

| 现象 | 可能原因 | 处理 |
|---|---|---|
| 客户端看不到 WADesk 工具 | 连接器未添加/未启用 | 重新添加并**新建对话** |
| 工具可见，但调用超时/拒绝连接 | WADesk 没开 / MCP 没启动 | 打开 WADesk → 设置 → MCP 服务 → 启动 |
| 地址正确但仍连不上 | 端口变了 | 每次启动都可能换端口，重新复制当前地址 |
| 401 / 鉴权失败 | Token 错误或已重置 | 重新生成/复制 Token，替换 Header |
| 连上但账号全离线 | WhatsApp 未登录/掉线 | 在 WADesk 中重新登录账号 |
| 调用偶发超时 | 触发限流或网络波动 | 等待 1 分钟；读 60/分、写 20/分、系统 30/分 |
| 关闭 WADesk 后失效 | MCP 随客户端启动/关闭 | 重新打开 WADesk 并启用连接器 |

### Windows 上检测脚本跑不通

按顺序试，一条被拒就换下一条，不要重复执行被拦的命令：

1. 用 PowerShell 工具运行：`powershell -NoProfile -ExecutionPolicy Bypass -File scripts/check_wadesk_mcp.ps1`
2. 从 Bash 调 PowerShell 被安全策略拒绝时，改用 Git Bash 运行：`bash scripts/check_wadesk_mcp.sh`（脚本内置 Windows 分支）
3. 两者都不可用时手工检查，并保留原始输出：
   - `tasklist | findstr WADesk`
   - `netstat -ano | findstr LISTENING`
   - `where WADesk.exe`

脚本输出统一为英文 ASCII，避免中文编码被 Windows 控制台按 ANSI 解码导致语法错误。

**命令被安全策略拒绝不等于未安装**：这种情况只能写“无法确认”，不能推断安装状态，也不能写“已复测”。

## 本地自测（curl）

```bash
curl -s -X POST http://127.0.0.1:8080/mcp \
  -H "Authorization: Bearer wad-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"curl","version":"0.0.0"}}}'
```

返回 `result.serverInfo` 说明服务端正常。

## 安全边界

- Token 单独生成、单独保管；离职或换人立即重置
- 发送、群发类操作必须由人确认目标与内容（用户已明确授权时除外）
- 不在共享电脑上长期开启 MCP 服务
- 客户手机号、报价等敏感信息进入云端模型前先脱敏

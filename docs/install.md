---
title: 各平台接入
---

# 各平台接入

## 前置条件（所有平台通用）

1. 安装并登录 [WADesk 桌面客户端](https://wadesk.io/cn/download)（macOS / Windows），登录至少一个 WhatsApp 账号
2. 打开 WADesk → **设置 → MCP 服务 → 启动**，记下端口（默认 8080，以界面显示为准），点击**复制**拿到 Token（`wad-` 开头）
3. 让 AI 客户端与 WADesk 运行在**同一台电脑**上

配置的通用形态：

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

> 端口必须与 WADesk 当前显示一致；每次启动可能变化。

## WorkBuddy

1. 左侧边栏 → **连接器** → **更多连接器** → **自定义连接器** → **配置 MCP**
2. 粘贴上面的 JSON → 保存
3. 回到连接器列表，打开 **WADesk** 的开关
4. 新建任务，问“我的 WhatsApp 账号在线吗”

安装 Skill：把 `SKILL.md`、`release.json`、`references/`、`scripts/` 放到 `~/.workbuddy/skills/wadesk-whatsapp/`，或在 WorkBuddy 技能页上传技能包。

## 千问办公（QwenWork）

1. 打开桌面端 → 左侧 **扩展** → **连接器**
2. 右上角 **+ 添加** → **粘贴 JSON 配置** → 导入
3. 到「已安装」→「自定义」打开开关
4. **新建一个对话任务**（开关变更后旧对话不会加载新工具）
5. 问“我的 WhatsApp 账号在线吗”

安装 Skill：把 `wadesk-whatsapp/` 放到 `~/.qwenworkcn/skills/`，或在「扩展 → 技能 → 安装技能」上传。

## Claude Code

```bash
claude mcp add --transport http wadesk http://127.0.0.1:8080/mcp \
  --header "Authorization: Bearer wad-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
```

Skill 安装到 `~/.claude/skills/wadesk-whatsapp/`。

## Codex

在 Codex 的 MCP 配置里添加一个 Streamable HTTP 服务器（`url` + `Authorization` 头）；Skill 放到 `~/.codex/skills/wadesk-whatsapp/`。

## Cursor

`~/.cursor/mcp.json`（或项目 `.cursor/mcp.json`）的 `mcpServers` 中加入配置；Skill 放到 Cursor 的 skills 目录。

## OpenClaw

把同一个 `mcpServers` 项加入 OpenClaw 的 MCP 配置；Skill 放到 `~/.openclaw/skills/wadesk-whatsapp/`。

## 其他客户端

任何支持 **Streamable HTTP** 自定义 MCP 的客户端，把 `mcpServers` 配置粘贴到对应位置即可。只支持 SSE 的客户端请使用服务端提供的 SSE 端点。

## Windows 提示

检测脚本优先用 PowerShell 工具运行 `scripts/check_wadesk_mcp.ps1`；如果从 Bash 调 PowerShell 被安全策略拒绝，改用 Git Bash 运行 `scripts/check_wadesk_mcp.sh`（内置 Windows 分支）；都不行时手工检查 `tasklist | findstr WADesk`、`netstat -ano | findstr LISTENING`、`where WADesk.exe`。

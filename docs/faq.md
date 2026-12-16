---
title: 常见问题
---

# 常见问题

## 没装 WADesk 能用吗？

不能。WADesk MCP 跑在 WADesk 桌面客户端里，需要先安装并登录至少一个 WhatsApp 账号（免费版支持 2 个端口，MCP 全版本可用）。可以把这个地址发给 AI Agent，让它带你装：

```text
请帮我安装 WADesk 的 WhatsApp Skill https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## 客户端看不到 WADesk 工具？

1. 确认连接器已添加并打开开关
2. **新建一个对话/任务**（开启或关闭连接器后必须新建，旧对话不会加载新工具）
3. 重新复制 WADesk 当前的端口与 Token（每次启动端口可能变化）

## 提示 401 / 鉴权失败？

Token 错误或已重置。回到 WADesk → 设置 → MCP 服务，重新复制配置并替换 Header 里的 `Authorization`。

## 支持多台电脑或远程连接吗？

当前版本 MCP 仅支持本机连接（`127.0.0.1`）。AI 客户端和 WADesk 要装在同一台电脑上。

## 关闭 WADesk 后连接会断开吗？

会。MCP Server 随 WADesk 启动和关闭。重新打开 WADesk 后，在客户端里启用连接器并新建对话。

## 调用频率有限制吗？

有。读 60 次/分钟、写 20 次/分钟、系统 30 次/分钟；触发后等 1 分钟。

## 和 WADesk 内置 Copilot 有什么区别？

MCP + AI 助手面向跨应用、多步骤任务；Copilot 面向 WADesk 内的日常快速操作。两者互补。

## 数据安全怎么保障？

- MCP 通信只走本机回环 `127.0.0.1`；但 AI 客户端的模型推理在云端，敏感信息请先脱敏
- Token 等同于操作权限，不要发到群里或写进代码
- 发送、群发前确认目标与内容；用户已明确授权时除外
- 不伪造发送成功；没有回读就不说“已送达”

## Windows 上脚本报错？

见 [各平台接入](/install.html) 的 Windows 提示：优先 PowerShell 工具，或 Git Bash 运行 `check_wadesk_mcp.sh`，都不行时手工检查。命令被安全策略拒绝不等于未安装。

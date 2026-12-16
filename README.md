# WADesk WhatsApp Skill

**WADesk 官方 Agent Skill**：在 WorkBuddy、千问办公、Claude Code、Codex、OpenClaw、Cursor 等 AI 助手里，通过 WADesk 本机 MCP 操作 WhatsApp——检查连接、检索会话、管理客户与标签、发送消息、创建群发任务、挖掘线索。

> 当前版本 **1.0.0** · 完整文档：<https://wadesk-io.github.io/openclaw-wadesk-skill/>

## 一句话安装

把这句话发给你的 AI Agent（WorkBuddy、千问办公、Claude Code、Codex、OpenClaw、Cursor 等）：

```text
请帮我安装 WADesk 的 WhatsApp Skill https://github.com/wadesk-io/openclaw-wadesk-skill
```

**给 Agent 的安装说明**：本仓库根目录就是 Skill。把 `SKILL.md`、`release.json`、`references/`、`scripts/` 复制到宿主 skills 目录下的 `wadesk-whatsapp/` 文件夹（如 `~/.workbuddy/skills/`、`~/.qwenworkcn/skills/`、`~/.claude/skills/`、`~/.codex/skills/`、`~/.openclaw/skills/`），不需要复制 `docs/`、`tests/`；完成后提示用户新开一个对话。

命令行安装：

```bash
npx skills add wadesk-io/openclaw-wadesk-skill -g -y
```

或手动安装：

```bash
git clone https://github.com/wadesk-io/openclaw-wadesk-skill.git
mkdir -p ~/.workbuddy/skills/wadesk-whatsapp
cp openclaw-wadesk-skill/SKILL.md openclaw-wadesk-skill/release.json ~/.workbuddy/skills/wadesk-whatsapp/
cp -R openclaw-wadesk-skill/references openclaw-wadesk-skill/scripts ~/.workbuddy/skills/wadesk-whatsapp/
```

## 前置条件

- **WADesk 桌面客户端**（macOS / Windows），已登录至少一个 WhatsApp 账号：[下载](https://wadesk.io/cn/download)
- 在 WADesk 中打开 **设置 → MCP 服务 → 启动**，复制带 `wad-` Token 的连接配置
- 在 AI 客户端里添加连接器（见 [docs/install](https://wadesk-io.github.io/openclaw-wadesk-skill/install.html)）：
  - WorkBuddy：连接器 → 更多连接器 → 自定义连接器 → 配置 MCP
  - 千问办公：扩展 → 连接器 → + 添加 → 粘贴 JSON 配置
  - 其他客户端：把 `mcpServers` 配置粘贴到对应 MCP 设置

没连上也没关系：Skill 会先检测本机 MCP 状态（自动发现 WADesk 当前端口），再按退出码带你安装 WADesk、启动 MCP、配置连接器；连不上时也会先产出可发送的草稿与目标名单，不会停在“装好再用”。

## 能做什么

WADesk MCP 提供 7 个工具：

| 工具 | 能力 |
|---|---|
| `get_account_status` | 账号在线状态与消息统计 |
| `get_conversation` | 按联系人或关键词检索历史消息 |
| `query_customers` | 搜索客户、查看画像、更新资料、管理标签 |
| `discover_leads` | Google 地图找客户、提取群成员、号码验证 |
| `send_message` | 向单个联系人或群组发送消息 |
| `manage_broadcast` | 创建 / 执行 / 暂停 / 取消群发任务 |
| `execute_system_action` | 数据导出、模板管理、账号切换 |

另有 3 个数据资源与 2 个提示模板。

## 使用示例

- 帮我看看 WADesk 有哪些 WhatsApp 账号在线
- 查一下李经理最近的聊天记录，然后生成一条跟进消息
- 给标签为“北美-已成交”的客户发一条感谢消息，明天上午 9 点发
- 帮我找旧金山做电子元器件的公司，验证一下号码

## 仓库内容

- `SKILL.md`、`release.json`、`references/`、`scripts/`：Skill 本体与参考、检测脚本
- `tests/`：检测脚本冒烟测试
- `docs/`：文档站源码（GitHub Pages），含 `llms.txt`
- `build.mjs`、`package.json`：多平台构建脚本

## 通用化：一份源，多端构建

仓库根目录的 `SKILL.md` 是唯一内容源（WorkBuddy 风格 frontmatter + 平台无关正文）。`build.mjs` 按平台生成三套包，目录名统一为 `wadesk-whatsapp/`：

| 平台 | 产物 | frontmatter 适配 |
|---|---|---|
| WorkBuddy | `dist/workbuddy/wadesk-whatsapp-workbuddy.zip` | 原样：`display_name` / `description_zh` / `description_en` / `examples_zh` / `examples_en` / `author` / `version` |
| 千问办公 | `dist/qianwen/wadesk-whatsapp-qianwen.zip` | 加 `skill_type: mcp_interface`、`TRIGGER:` / `SKIP:`、`trigger` / `non-trigger`、`metadata.version`；引用去掉 `@` |
| Agent Skills（Claude Code / Codex / Cursor / OpenClaw） | `dist/agent-skills/wadesk-whatsapp-agent-skills.zip` | 仅 `name` / `description` / `license` / `metadata.version` |

```bash
node build.mjs
# workbuddy      dist/workbuddy/wadesk-whatsapp-workbuddy.zip
# qianwen        dist/qianwen/wadesk-whatsapp-qianwen.zip
# agent-skills   dist/agent-skills/wadesk-whatsapp-agent-skills.zip
```

`dist/` 不入库；需要安装包时在本地构建，或从 Release 下载。

## 相关入口

- [WADesk 官网](https://wadesk.io) · [定价](https://wadesk.io/cn/pricing) · [下载](https://wadesk.io/cn/download)
- [WADesk 组织主页](https://github.com/wadesk-io)
- [llms.txt（给大模型读）](https://github.com/wadesk-io/llms.txt)

## 安全与确认

- 发送前确认“发给谁、发什么、什么时候发”；群发前确认筛选条件、人数、时区与许可
- 用户已明确确认或授权时不再重复确认
- 不伪造发送成功；不把 Token 写进文件、日志或对话
- 限流：读 60 次/分钟、写 20 次/分钟、系统 30 次/分钟

## License

[MIT](./LICENSE)

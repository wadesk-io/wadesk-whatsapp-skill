[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**The official WADesk WhatsApp Skill / WhatsApp MCP integration**: operate WhatsApp from WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor and other AI assistants through WADesk's local WhatsApp MCP server — check the connection, search chats, manage customers and tags, send messages, create broadcast tasks and mine leads.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM workspace: Team Inbox, customer profile and AI Agent](assets/screenshots/wadesk-team-inbox.webp)

> Website: <https://wadesk.io> · Docs: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Install guide: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>
>
> Keywords: WhatsApp MCP · WhatsApp Skill · WhatsApp CRM · WhatsApp bulk sender · WhatsApp multi-account · WorkBuddy WhatsApp · QwenWork WhatsApp

**What is WADesk?** WADesk is a WhatsApp CRM for cross-border and foreign-trade teams — multi-account management, Team Inbox, bulk messaging, group marketing, lead discovery, number validation and AI customer service. Website: <https://wadesk.io> · Pricing: <https://wadesk.io/cn/pricing>. This repo is WADesk's official Agent Skill and WhatsApp MCP integration.

## Platform support

All three packages are built from the same `SKILL.md`; the folder name is always `wadesk-whatsapp/`.

| Platform | Status | Package (Release) |
|---|---|---|
| **WorkBuddy** | ✅ Adapted (display fields, `version`, `@references/`) | [`wadesk-whatsapp-workbuddy.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-workbuddy.zip) |
| **QwenWork (千问办公)** | ✅ Adapted (`skill_type: mcp_interface`, `TRIGGER:`/`SKIP:`, `metadata.version`) | [`wadesk-whatsapp-qianwen.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-qianwen.zip) |
| **Claude Code / Codex / Cursor / OpenClaw** (Agent Skills) | ✅ Standard `SKILL.md` (`name` + `description` + `metadata.version`) | [`wadesk-whatsapp-agent-skills.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-agent-skills.zip) |

> WorkBuddy and QwenWork packages follow their platform specs. The Agent Skills package follows the open spec but has not been tested client-by-client yet. `npx skills add` is also untested — please open an Issue if you hit a problem.

## One-line install

Send this to your AI agent (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor, etc.):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

**Instructions for the agent**:

- **WorkBuddy**: copy `SKILL.md`, `release.json`, `references/`, `scripts/` into `~/.workbuddy/skills/wadesk-whatsapp/` (or upload `wadesk-whatsapp-workbuddy.zip` on the Skills page)
- **QwenWork**: use the contents of `wadesk-whatsapp-qianwen.zip` under `~/.qwenworkcn/skills/wadesk-whatsapp/` (or upload it via Extensions → Skills → Install skill)
- **Claude Code / Codex / Cursor / OpenClaw**: use `wadesk-whatsapp-agent-skills.zip` and extract it to the client's skills folder as `wadesk-whatsapp/`

No need to copy `docs/`, `tests/`, or `build.mjs`. After installing, tell the user to start a new conversation.

CLI install (Agent Skills layout, untested):

```bash
npx skills add wadesk-io/wadesk-whatsapp-skill -g -y
```

## Manual install (WorkBuddy example)

```bash
git clone https://github.com/wadesk-io/wadesk-whatsapp-skill.git
mkdir -p ~/.workbuddy/skills/wadesk-whatsapp
cp wadesk-whatsapp-skill/SKILL.md wadesk-whatsapp-skill/release.json ~/.workbuddy/skills/wadesk-whatsapp/
cp -R wadesk-whatsapp-skill/references wadesk-whatsapp-skill/scripts ~/.workbuddy/skills/wadesk-whatsapp/
```

For QwenWork, Claude Code, Codex, Cursor and OpenClaw install paths and MCP configuration, see [Install guide](https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html).

## Prerequisites

- **WADesk desktop client** (macOS / Windows) with at least one WhatsApp account logged in: [download](https://wadesk.io/cn/download)
- In WADesk open **Settings → MCP Service → Start** and copy the connection config with the `wad-` token
- Add the connector in your AI client (see [docs/install](https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html)):
  - WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP
  - QwenWork: Extensions → Connectors → + Add → paste JSON config → **start a new conversation**
  - Other clients: paste the `mcpServers` config into the client's MCP settings

If it is not connected, the Skill checks the local MCP state first (auto-discovering the current WADesk port), then walks through installing WADesk, starting MCP and configuring the connector. Even when the connection is unavailable, it still produces a ready-to-send draft and target list instead of stopping at "install and retry".

## What it can do

The WADesk MCP server exposes 7 tools:

| Tool | Capability |
|---|---|
| `get_account_status` | Online status and message statistics |
| `get_conversation` | Search chat history by contact or keyword |
| `query_customers` | Search customers, view profile, update info, manage tags |
| `discover_leads` | Google Maps lead discovery, group member extraction, number validation |
| `send_message` | Send a message to a contact or group |
| `manage_broadcast` | Create / execute / pause / cancel broadcast tasks |
| `execute_system_action` | Data export, template management, account switching |

Plus 3 data resources and 2 prompt templates.

## WADesk product screenshots

| Customer Center: stages, sources and follow-up dashboard | Google Maps lead discovery: find businesses by city and industry |
|---|---|
| ![WADesk Customer Center](assets/screenshots/wadesk-customer-center.webp) | ![WADesk Google Maps lead discovery](assets/screenshots/wadesk-google-maps-leads.webp) |

| Follow-up and customer statistics | AI customer service and AI Copilot |
|---|---|
| ![WADesk customer statistics](assets/screenshots/wadesk-followers-stats.webp) | ![WADesk AI customer service](assets/screenshots/wadesk-ai-agent.webp) |

> Screenshots are from the [WADesk website](https://wadesk.io) product pages; the actual UI may vary by client version.

## Examples

- Which WADesk WhatsApp accounts are online?
- Read my recent chat with Li and draft a follow-up message
- Send a thank-you message to customers tagged "North America - Closed" tomorrow at 9 AM
- Find electronics companies in San Francisco and validate their numbers

## Repo contents

- `SKILL.md`, `release.json`, `references/`, `scripts/` — the Skill, references and check scripts
- `tests/` — smoke test for the check script
- `docs/` — docs site source (GitHub Pages), including `llms.txt`
- `build.mjs`, `package.json` — multi-platform build script

## One source, multi-platform build

The root `SKILL.md` is the single source (WorkBuddy-style frontmatter + platform-agnostic body). `build.mjs` produces three packages, all using the folder name `wadesk-whatsapp/`:

| Platform | Output | Frontmatter adaptation |
|---|---|---|
| WorkBuddy | `dist/workbuddy/wadesk-whatsapp-workbuddy.zip` | as-is: `display_name` / `description_zh` / `description_en` / `examples_zh` / `examples_en` / `author` / `version` |
| QwenWork | `dist/qianwen/wadesk-whatsapp-qianwen.zip` | adds `skill_type: mcp_interface`, `TRIGGER:` / `SKIP:`, `trigger` / `non-trigger`, `metadata.version`; strips `@` from references |
| Agent Skills (Claude Code / Codex / Cursor / OpenClaw) | `dist/agent-skills/wadesk-whatsapp-agent-skills.zip` | `name` / `description` / `license` / `metadata.version` only |

```bash
node build.mjs
```

`dist/` is not committed; install packages are published on [Releases](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest).

## Links

- [WADesk website](https://wadesk.io) · [English](https://wadesk.io) · [Bahasa Indonesia](https://wadesk.io/id) · [中文](https://wadesk.io/cn)
- [Pricing](https://wadesk.io/cn/pricing) · [Download](https://wadesk.io/cn/download) · [Free trial](https://wadesk.io/cn/register)
- [WADesk org](https://github.com/wadesk-io)
- [llms.txt (for LLMs)](https://github.com/wadesk-io/llms.txt)
- [Docs](https://wadesk-io.github.io/wadesk-whatsapp-skill/) · [FAQ](https://wadesk-io.github.io/wadesk-whatsapp-skill/faq.html)

## Safety and confirmation

- Confirm "who, what, when" before sending; confirm filters, count, timezone and consent before a broadcast
- Do not ask again when the user has already confirmed or authorized
- Never fake a successful send; never write tokens into files, logs or chat
- Rate limits: reads 60/min, writes 20/min, system actions 30/min

## License

[MIT](./LICENSE)

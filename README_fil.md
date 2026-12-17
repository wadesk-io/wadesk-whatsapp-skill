[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**Opisyal na WhatsApp Skill ng WADesk / WhatsApp MCP integration**: patakbuhin ang WhatsApp mula sa WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor at iba pang AI assistant gamit ang lokal na WhatsApp MCP server ng WADesk — tingnan ang koneksyon, maghanap ng chat, pamahalaan ang mga customer at tag, magpadala ng mensahe, gumawa ng broadcast task at maghanap ng lead.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> Website: <https://wadesk.io> · Docs: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Gabay sa pag-install: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**Ano ang WADesk?** Ang WADesk ay isang WhatsApp CRM para sa mga export at cross-border team: multi-account management, Team Inbox, bulk messaging, group marketing, lead discovery, number validation at AI customer service.

## Mga kakayahan

- `get_account_status` — online status at stats ng mga account
- `get_conversation` — maghanap ng chat history ayon sa contact o keyword
- `query_customers` — maghanap ng customer, tingnan ang profile, i-update ang data at pamahalaan ang tag
- `discover_leads` — maghanap ng lead gamit ang Google Maps, kunin ang miyembro ng group at i-validate ang numero
- `send_message` — magpadala ng mensahe sa isang contact o group
- `manage_broadcast` — gumawa, patakbuhin, i-pause o kanselahin ang broadcast task
- `execute_system_action` — mag-export ng data, pamahalaan ang template at lumipat ng account

## Isang linyang pag-install

Ipadala ang linyang ito sa iyong AI agent (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor, atbp.):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## Mga kinakailangan

- **WADesk desktop app** (macOS / Windows) na may kahit isang naka-log in na WhatsApp account: [i-download](https://wadesk.io/cn/download)
- Sa WADesk: **Settings → MCP Service → Start** at kopyahin ang connection config (token na `wad-...`)
- Magdagdag ng connector sa iyong AI client (WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP; QwenWork: Extensions → Connectors → + Add → i-paste ang JSON → bagong chat)

## Mga link

- [Website](https://wadesk.io) · [Presyo](https://wadesk.io/cn/pricing) · [I-download](https://wadesk.io/cn/download)
- [Docs](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [Repo](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## Lisensya

[MIT](./LICENSE)

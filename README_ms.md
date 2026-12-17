[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WhatsApp Skill rasmi WADesk / integrasi WhatsApp MCP**: kendalikan WhatsApp daripada WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor dan pembantu AI lain melalui pelayan WhatsApp MCP tempatan WADesk — semak sambungan, cari sembang, urus pelanggan dan tag, hantar mesej, buat tugas siaran dan cari prospek.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> Laman web: <https://wadesk.io> · Dokumentasi: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Panduan pemasangan: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**Apakah WADesk?** WADesk ialah WhatsApp CRM untuk pasukan eksport dan perdagangan rentas sempadan: pengurusan berbilang akaun, Team Inbox, pemesejan pukal, pemasaran kumpulan, penemuan prospek, pengesahan nombor dan perkhidmatan pelanggan AI.

## Keupayaan

- `get_account_status` — status dalam talian dan statistik mesej akaun
- `get_conversation` — cari sejarah sembang mengikut kenalan atau kata kunci
- `query_customers` — cari pelanggan, lihat profil, kemas kini data dan urus tag
- `discover_leads` — cari prospek dengan Google Maps, ekstrak ahli kumpulan dan sahkan nombor
- `send_message` — hantar mesej kepada kenalan atau kumpulan
- `manage_broadcast` — buat, jalankan, jeda atau batalkan tugas siaran
- `execute_system_action` — eksport data, urus templat dan tukar akaun

## Pemasangan satu baris

Hantar ayat ini kepada ejen AI anda (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor, dll.):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## Prasyarat

- **Aplikasi desktop WADesk** (macOS / Windows) dengan sekurang-kurangnya satu akaun WhatsApp log masuk: [muat turun](https://wadesk.io/cn/download)
- Dalam WADesk: **Tetapan → Perkhidmatan MCP → Mula** dan salin konfigurasi sambungan (token `wad-...`)
- Tambah penyambung dalam klien AI anda (WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP; QwenWork: Extensions → Connectors → + Add → tampal JSON → sembang baharu)

## Pautan

- [Laman web](https://wadesk.io) · [Harga](https://wadesk.io/cn/pricing) · [Muat turun](https://wadesk.io/cn/download)
- [Dokumentasi](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [Repositori](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## Lesen

[MIT](./LICENSE)

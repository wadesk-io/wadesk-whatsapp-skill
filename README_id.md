[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WhatsApp Skill resmi WADesk / integrasi WhatsApp MCP**: operasikan WhatsApp dari WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor, dan asisten AI lain melalui server WhatsApp MCP lokal WADesk — cek koneksi, cari chat, kelola pelanggan dan tag, kirim pesan, buat tugas broadcast, dan cari leads.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![Ruang kerja WADesk WhatsApp CRM: Team Inbox, profil pelanggan, dan AI Agent](assets/screenshots/wadesk-team-inbox.webp)

> Website: <https://wadesk.io> · Docs: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Panduan instalasi: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>
>
> Kata kunci: WhatsApp MCP · WhatsApp Skill · WhatsApp CRM · WhatsApp bulk sender · WhatsApp multi-account · WorkBuddy WhatsApp · QwenWork WhatsApp

**Apa itu WADesk?** WADesk adalah WhatsApp CRM untuk tim ekspor dan lintas negara — manajemen multi-akun, Team Inbox, broadcast massal, pemasaran grup, pencarian leads, validasi nomor, dan layanan pelanggan AI. Website: <https://wadesk.io> · Harga: <https://wadesk.io/cn/pricing>. Repo ini adalah Agent Skill resmi dan integrasi WhatsApp MCP dari WADesk.

## Dukungan platform

Ketiga paket dibangun dari satu `SKILL.md` yang sama; nama foldernya selalu `wadesk-whatsapp/`.

| Platform | Status | Paket (Release) |
|---|---|---|
| **WorkBuddy** | ✅ Disesuaikan (field tampilan, `version`, `@references/`) | [`wadesk-whatsapp-workbuddy.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-workbuddy.zip) |
| **QwenWork (千问办公)** | ✅ Disesuaikan (`skill_type: mcp_interface`, `TRIGGER:`/`SKIP:`, `metadata.version`) | [`wadesk-whatsapp-qianwen.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-qianwen.zip) |
| **Claude Code / Codex / Cursor / OpenClaw** (Agent Skills) | ✅ `SKILL.md` standar (`name` + `description` + `metadata.version`) | [`wadesk-whatsapp-agent-skills.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-agent-skills.zip) |

> Paket WorkBuddy dan QwenWork mengikuti spesifikasi platform masing-masing. Paket Agent Skills mengikuti spesifikasi terbuka tetapi belum diuji satu per satu di setiap klien.

## Instalasi satu baris

Kirim kalimat ini ke AI Agent Anda (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor, dll.):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

Atau lewat CLI (belum diuji):

```bash
npx skills add wadesk-io/wadesk-whatsapp-skill -g -y
```

## Prasyarat

- **Aplikasi desktop WADesk** (macOS / Windows) dengan minimal satu akun WhatsApp yang sudah login: [unduh](https://wadesk.io/cn/download)
- Di WADesk buka **Settings → MCP Service → Start** lalu salin konfigurasi koneksi (token `wad-...`)
- Tambahkan connector di klien AI Anda (lihat [panduan instalasi](https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html)):
  - WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP
  - QwenWork: Extensions → Connectors → + Add → tempel konfigurasi JSON → **mulai percakapan baru**
  - Klien lain: tempel konfigurasi `mcpServers` ke pengaturan MCP klien

Jika belum terhubung, Skill akan memeriksa status MCP lokal terlebih dahulu (otomatis menemukan port WADesk yang aktif), lalu memandu Anda menginstal WADesk, menyalakan MCP, dan menambahkan connector. Saat koneksi tidak tersedia, Skill tetap membuat draf siap kirim dan daftar target, tidak berhenti di "instal lalu coba lagi".

## Kemampuan

Server WADesk MCP menyediakan 7 tool:

| Tool | Kemampuan |
|---|---|
| `get_account_status` | Status online dan statistik pesan akun |
| `get_conversation` | Cari riwayat chat berdasarkan kontak atau kata kunci |
| `query_customers` | Cari pelanggan, lihat profil, perbarui data, kelola tag |
| `discover_leads` | Cari leads lewat Google Maps, ekstrak anggota grup, validasi nomor |
| `send_message` | Kirim pesan ke satu kontak atau grup |
| `manage_broadcast` | Buat / jalankan / jeda / batalkan tugas broadcast |
| `execute_system_action` | Ekspor data, kelola template, ganti akun |

Ditambah 3 data resource dan 2 prompt template.

## Contoh

- Akun WhatsApp WADesk mana yang sedang online?
- Baca chat saya dengan Li kemarin, lalu buatkan pesan follow-up
- Kirim pesan terima kasih ke pelanggan dengan tag "North America - Closed" besok jam 9 pagi
- Cari perusahaan elektronik di San Francisco dan validasi nomornya

## Tangkapan layar produk WADesk

| Customer Center: tahap pelanggan, sumber, dan dasbor follow-up | Google Maps lead discovery: cari bisnis berdasarkan kota dan industri |
|---|---|
| ![WADesk Customer Center](assets/screenshots/wadesk-customer-center.webp) | ![WADesk Google Maps lead discovery](assets/screenshots/wadesk-google-maps-leads.webp) |

| Statistik follow-up dan pelanggan | Layanan pelanggan AI dan AI Copilot |
|---|---|
| ![WADesk statistik pelanggan](assets/screenshots/wadesk-followers-stats.webp) | ![WADesk layanan pelanggan AI](assets/screenshots/wadesk-ai-agent.webp) |

> Tangkapan layar berasal dari halaman produk [situs WADesk](https://wadesk.io); tampilan aktual dapat berbeda tergantung versi klien.

## Tautan

- [Website WADesk](https://wadesk.io) · [English](https://wadesk.io) · [Bahasa Indonesia](https://wadesk.io/id) · [中文](https://wadesk.io/cn)
- [Harga](https://wadesk.io/cn/pricing) · [Unduh](https://wadesk.io/cn/download) · [Uji coba gratis](https://wadesk.io/cn/register)
- [Organisasi WADesk](https://github.com/wadesk-io)
- [llms.txt (untuk LLM)](https://github.com/wadesk-io/llms.txt)
- [Dokumentasi](https://wadesk-io.github.io/wadesk-whatsapp-skill/) · [FAQ](https://wadesk-io.github.io/wadesk-whatsapp-skill/faq.html)

## Keamanan dan konfirmasi

- Konfirmasi "ke siapa, apa, kapan" sebelum mengirim; konfirmasi filter, jumlah, zona waktu, dan izin sebelum broadcast
- Jangan bertanya lagi jika pengguna sudah mengonfirmasi atau memberi izin
- Jangan memalsukan keberhasilan pengiriman; jangan tulis token ke file, log, atau chat
- Batas laju: baca 60/menit, tulis 20/menit, aksi sistem 30/menit

## Lisensi

[MIT](./LICENSE)

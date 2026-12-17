[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WADesk resmi WhatsApp Skill / WhatsApp MCP entegrasyonu**: WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor ve diğer yapay zeka asistanlarından WADesk'in yerel WhatsApp MCP sunucusu üzerinden WhatsApp'ı yönetin — bağlantıyı kontrol edin, sohbetleri arayın, müşterileri ve etiketleri yönetin, mesaj gönderin, toplu gönderim görevleri oluşturun ve potansiyel müşteri bulun.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> Web sitesi: <https://wadesk.io> · Dokümanlar: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Kurulum kılavuzu: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**WADesk nedir?** WADesk, ihracat ve sınır ötesi ticaret ekipleri için bir WhatsApp CRM'dir: çoklu hesap yönetimi, Team Inbox, toplu mesajlaşma, grup pazarlaması, potansiyel müşteri keşfi, numara doğrulama ve yapay zeka müşteri hizmetleri.

## Yetenekler

- `get_account_status` — hesap çevrimiçi durumu ve mesaj istatistikleri
- `get_conversation` — kişi veya anahtar kelimeye göre sohbet geçmişini arama
- `query_customers` — müşteri arama, profili görüntüleme, verileri güncelleme ve etiket yönetimi
- `discover_leads` — Google Maps ile potansiyel müşteri bulma, grup üyelerini çıkarma ve numara doğrulama
- `send_message` — bir kişiye veya gruba mesaj gönderme
- `manage_broadcast` — toplu gönderim görevleri oluşturma, çalıştırma, duraklatma veya iptal etme
- `execute_system_action` — veri dışa aktarma, şablon yönetimi ve hesap değiştirme

## Tek satırda kurulum

Bu cümleyi yapay zeka ajanınıza (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor vb.) gönderin:

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## Ön koşullar

- **WADesk masaüstü uygulaması** (macOS / Windows) ve en az bir WhatsApp hesabı oturumu açık olmalı: [indir](https://wadesk.io/cn/download)
- WADesk içinde: **Ayarlar → MCP Hizmeti → Başlat** ve bağlantı yapılandırmasını kopyalayın (`wad-...` tokeni)
- Yapay zeka istemcinize bağlayıcı ekleyin (WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP; QwenWork: Extensions → Connectors → + Add → JSON yapıştır → yeni sohbet)

## Bağlantılar

- [Web sitesi](https://wadesk.io) · [Fiyatlandırma](https://wadesk.io/cn/pricing) · [İndir](https://wadesk.io/cn/download)
- [Dokümanlar](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [Depo](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## Lisans

[MIT](./LICENSE)

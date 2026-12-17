[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WADesk کا سرکاری WhatsApp Skill / WhatsApp MCP انٹیگریشن**: WorkBuddy، QwenWork، Claude Code، Codex، OpenClaw، Cursor اور دیگر AI اسسٹنٹس سے WADesk کے مقامی WhatsApp MCP سرور کے ذریعے WhatsApp چلائیں — کنکشن چیک کریں، چیٹس تلاش کریں، گاہک اور ٹیگز منظم کریں، پیغامات بھیجیں، براڈکاسٹ ٹاسک بنائیں اور لیڈز تلاش کریں۔

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> ویب سائٹ: <https://wadesk.io> · دستاویزات: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · انسٹال گائیڈ: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**WADesk کیا ہے؟** WADesk ایک WhatsApp CRM ہے جو ایکسپورٹ اور کراس بارڈر ٹیموں کے لیے ہے: ملٹی اکاؤنٹ مینجمنٹ، Team Inbox، بلک میسجنگ، گروپ مارکیٹنگ، لیڈ ڈسکوری، نمبر ویریفکیشن اور AI کسٹمر سروس۔

## صلاحیتیں

- `get_account_status` — اکاؤنٹ کی آن لائن حیثیت اور پیغامات کے اعداد و شمار
- `get_conversation` — رابطے یا کلیدی لفظ سے چیٹ ہسٹری تلاش کریں
- `query_customers` — گاہک تلاش کریں، پروفائل دیکھیں، ڈیٹا اپ ڈیٹ کریں اور ٹیگز منظم کریں
- `discover_leads` — Google Maps سے لیڈز تلاش کریں، گروپ ممبران نکالیں اور نمبرز کی تصدیق کریں
- `send_message` — کسی رابطے یا گروپ کو پیغام بھیجیں
- `manage_broadcast` — براڈکاسٹ ٹاسک بنائیں، چلائیں، روکیں یا منسوخ کریں
- `execute_system_action` — ڈیٹا ایکسپورٹ کریں، ٹیمپلیٹس منظم کریں اور اکاؤنٹ تبدیل کریں

## ایک لائن میں انسٹال

یہ جملہ اپنے AI ایجنٹ (WorkBuddy، QwenWork، Claude Code، Codex، OpenClaw، Cursor وغیرہ) کو بھیجیں:

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## ضروری تقاضے

- **WADesk ڈیسک ٹاپ ایپ** (macOS / Windows) جس میں کم از کم ایک WhatsApp اکاؤنٹ لاگ ان ہو: [ڈاؤن لوڈ](https://wadesk.io/cn/download)
- WADesk میں: **Settings → MCP Service → Start** اور کنکشن کنفیگ کاپی کریں (ٹوکن `wad-...`)
- AI کلائنٹ میں کنیکٹر شامل کریں (WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP؛ QwenWork: Extensions → Connectors → + Add → JSON پیسٹ کریں → نئی چیٹ)

## روابط

- [ویب سائٹ](https://wadesk.io) · [قیمتیں](https://wadesk.io/cn/pricing) · [ڈاؤن لوڈ](https://wadesk.io/cn/download)
- [دستاویزات](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [ریپو](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## لائسنس

[MIT](./LICENSE)

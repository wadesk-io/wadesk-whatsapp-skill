[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WhatsApp Skill อย่างเป็นทางการของ WADesk / การเชื่อมต่อ WhatsApp MCP**: ใช้งาน WhatsApp จาก WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor และผู้ช่วย AI อื่น ๆ ผ่านเซิร์ฟเวอร์ WhatsApp MCP ภายในเครื่องของ WADesk — ตรวจสอบการเชื่อมต่อ ค้นหาแชต จัดการลูกค้าและแท็ก ส่งข้อความ สร้างงานส่งข้อความแบบกลุ่ม และค้นหาโอกาสทางธุรกิจ

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> เว็บไซต์: <https://wadesk.io> · เอกสาร: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · คู่มือติดตั้ง: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**WADesk คืออะไร?** WADesk คือ WhatsApp CRM สำหรับทีมส่งออกและทีมการค้าข้ามพรมแดน: จัดการหลายบัญชี, Team Inbox, ส่งข้อความแบบกลุ่ม, การตลาดกลุ่ม, ค้นหาลูกค้าเป้าหมาย, ตรวจสอบหมายเลข และบริการลูกค้าด้วย AI

## ความสามารถ

- `get_account_status` — สถานะออนไลน์และสถิติข้อความของบัญชี
- `get_conversation` — ค้นหาประวัติแชตตามผู้ติดต่อหรือคำค้น
- `query_customers` — ค้นหาลูกค้า ดูโปรไฟล์ อัปเดตข้อมูล และจัดการแท็ก
- `discover_leads` — ค้นหาลูกค้าเป้าหมายด้วย Google Maps ดึงสมาชิกกลุ่ม และตรวจสอบหมายเลข
- `send_message` — ส่งข้อความถึงผู้ติดต่อหรือกลุ่ม
- `manage_broadcast` — สร้าง ดำเนินการ หยุดชั่วคราว หรือยกเลิกงานส่งข้อความแบบกลุ่ม
- `execute_system_action` — ส่งออกข้อมูล จัดการเทมเพลต และสลับบัญชี

## ติดตั้งในบรรทัดเดียว

ส่งประโยคนี้ไปยัง AI Agent ของคุณ (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor ฯลฯ):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## ข้อกำหนดเบื้องต้น

- **แอป WADesk สำหรับเดสก์ท็อป** (macOS / Windows) ที่เข้าสู่ระบบ WhatsApp อย่างน้อยหนึ่งบัญชี: [ดาวน์โหลด](https://wadesk.io/cn/download)
- ใน WADesk: **การตั้งค่า → บริการ MCP → เริ่ม** แล้วคัดลอกการตั้งค่าการเชื่อมต่อ (โทเคน `wad-...`)
- เพิ่มคอนเนกเตอร์ในไคลเอนต์ AI ของคุณ (WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP; QwenWork: Extensions → Connectors → + Add → วาง JSON → เริ่มแชตใหม่)

## ลิงก์

- [เว็บไซต์](https://wadesk.io) · [ราคา](https://wadesk.io/cn/pricing) · [ดาวน์โหลด](https://wadesk.io/cn/download)
- [เอกสาร](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [ที่เก็บโค้ด](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## สัญญาอนุญาต

[MIT](./LICENSE)

[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WhatsApp Skill chính thức của WADesk / tích hợp WhatsApp MCP**: vận hành WhatsApp từ WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor và các trợ lý AI khác thông qua máy chủ WhatsApp MCP cục bộ của WADesk — kiểm tra kết nối, tìm cuộc trò chuyện, quản lý khách hàng và nhãn, gửi tin nhắn, tạo tác vụ gửi hàng loạt và tìm khách hàng tiềm năng.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> Trang web: <https://wadesk.io> · Tài liệu: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Hướng dẫn cài đặt: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**WADesk là gì?** WADesk là WhatsApp CRM cho các đội ngũ xuất khẩu và thương mại xuyên biên giới: quản lý nhiều tài khoản, Team Inbox, gửi tin nhắn hàng loạt, marketing nhóm, tìm khách hàng tiềm năng, xác thực số điện thoại và chăm sóc khách hàng bằng AI.

## Tính năng

- `get_account_status` — trạng thái trực tuyến và thống kê tin nhắn của tài khoản
- `get_conversation` — tìm lịch sử trò chuyện theo liên hệ hoặc từ khóa
- `query_customers` — tìm khách hàng, xem hồ sơ, cập nhật dữ liệu và quản lý nhãn
- `discover_leads` — tìm khách hàng tiềm năng bằng Google Maps, trích xuất thành viên nhóm và xác thực số
- `send_message` — gửi tin nhắn đến một liên hệ hoặc nhóm
- `manage_broadcast` — tạo, chạy, tạm dừng hoặc hủy tác vụ gửi hàng loạt
- `execute_system_action` — xuất dữ liệu, quản lý mẫu và chuyển tài khoản

## Cài đặt một dòng

Gửi câu này cho trợ lý AI của bạn (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor, v.v.):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## Yêu cầu

- **Ứng dụng desktop WADesk** (macOS / Windows) đã đăng nhập ít nhất một tài khoản WhatsApp: [tải xuống](https://wadesk.io/cn/download)
- Trong WADesk: **Cài đặt → Dịch vụ MCP → Bắt đầu** và sao chép cấu hình kết nối (token `wad-...`)
- Thêm connector trong ứng dụng AI của bạn (WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP; QwenWork: Extensions → Connectors → + Add → dán JSON → cuộc trò chuyện mới)

## Liên kết

- [Trang web](https://wadesk.io) · [Bảng giá](https://wadesk.io/cn/pricing) · [Tải xuống](https://wadesk.io/cn/download)
- [Tài liệu](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [Kho mã](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## Giấy phép

[MIT](./LICENSE)

[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WADesk का आधिकारिक WhatsApp Skill / WhatsApp MCP इंटीग्रेशन**: WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor और अन्य AI सहायकों से WADesk के लोकल WhatsApp MCP सर्वर के ज़रिए WhatsApp चलाएँ — कनेक्शन जाँचें, चैट खोजें, ग्राहक और टैग प्रबंधित करें, संदेश भेजें, ब्रॉडकास्ट कार्य बनाएँ और लीड खोजें।

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> वेबसाइट: <https://wadesk.io> · डॉक्स: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · इंस्टॉल गाइड: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**WADesk क्या है?** WADesk एक WhatsApp CRM है, जो एक्सपोर्ट और क्रॉस-बॉर्डर टीमों के लिए बना है: मल्टी-अकाउंट प्रबंधन, Team Inbox, बल्क मैसेजिंग, ग्रुप मार्केटिंग, लीड डिस्कवरी, नंबर वेरिफिकेशन और AI ग्राहक सेवा।

## क्षमताएँ

- `get_account_status` — अकाउंट की ऑनलाइन स्थिति और संदेश आँकड़े
- `get_conversation` — संपर्क या कीवर्ड से चैट इतिहास खोजें
- `query_customers` — ग्राहक खोजें, प्रोफ़ाइल देखें, डेटा अपडेट करें और टैग प्रबंधित करें
- `discover_leads` — Google Maps से लीड खोजें, ग्रुप सदस्य निकालें और नंबर सत्यापित करें
- `send_message` — किसी संपर्क या ग्रुप को संदेश भेजें
- `manage_broadcast` — ब्रॉडकास्ट कार्य बनाएँ, चलाएँ, रोकें या रद्द करें
- `execute_system_action` — डेटा एक्सपोर्ट करें, टेम्पलेट प्रबंधित करें और अकाउंट बदलें

## एक पंक्ति में इंस्टॉल

यह वाक्य अपने AI एजेंट (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor आदि) को भेजें:

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## आवश्यकताएँ

- **WADesk डेस्कटॉप ऐप** (macOS / Windows), कम से कम एक WhatsApp अकाउंट लॉग इन हो: [डाउनलोड](https://wadesk.io/cn/download)
- WADesk में: **Settings → MCP Service → Start** और कनेक्शन कॉन्फ़िगरेशन कॉपी करें (टोकन `wad-...`)
- AI क्लाइंट में कनेक्टर जोड़ें (WorkBuddy: Connectors → More connectors → Custom connector → Configure MCP; QwenWork: Extensions → Connectors → + Add → JSON पेस्ट करें → नई चैट)

## लिंक

- [वेबसाइट](https://wadesk.io) · [मूल्य](https://wadesk.io/cn/pricing) · [डाउनलोड](https://wadesk.io/cn/download)
- [डॉक्स](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [रिपॉज़िटरी](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## लाइसेंस

[MIT](./LICENSE)

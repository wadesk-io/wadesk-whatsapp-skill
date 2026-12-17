[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WhatsApp Skill oficial de WADesk / integración WhatsApp MCP**: opera WhatsApp desde WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor y otros asistentes de IA mediante el servidor WhatsApp MCP local de WADesk: comprueba la conexión, busca chats, gestiona clientes y etiquetas, envía mensajes, crea tareas de difusión y encuentra leads.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> Sitio web: <https://wadesk.io> · Documentación: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Guía de instalación: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**¿Qué es WADesk?** WADesk es un WhatsApp CRM para equipos de exportación y comercio transfronterizo: gestión de múltiples cuentas, Team Inbox, envío masivo, marketing de grupos, prospección de leads, validación de números y atención al cliente con IA.

## Capacidades

- `get_account_status` — estado en línea y estadísticas de las cuentas
- `get_conversation` — buscar historial de chat por contacto o palabra clave
- `query_customers` — buscar clientes, ver perfiles, actualizar datos y gestionar etiquetas
- `discover_leads` — encontrar leads con Google Maps, extraer miembros de grupos y validar números
- `send_message` — enviar mensajes a un contacto o grupo
- `manage_broadcast` — crear, ejecutar, pausar o cancelar tareas de difusión
- `execute_system_action` — exportar datos, gestionar plantillas y cambiar de cuenta

## Instalación en una línea

Envía esta frase a tu agente de IA (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor, etc.):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## Requisitos

- **Aplicación de escritorio WADesk** (macOS / Windows) con al menos una cuenta de WhatsApp iniciada: [descargar](https://wadesk.io/cn/download)
- En WADesk: **Configuración → Servicio MCP → Iniciar** y copia la configuración de conexión (token `wad-...`)
- Añade el conector en tu cliente de IA (WorkBuddy: Conectores → Más conectores → Conector personalizado → Configurar MCP; QwenWork: Extensiones → Conectores → + Añadir → pegar JSON → nueva conversación)

## Enlaces

- [Sitio web](https://wadesk.io) · [Precios](https://wadesk.io/cn/pricing) · [Descargar](https://wadesk.io/cn/download)
- [Documentación](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [Repositorio](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## Licencia

[MIT](./LICENSE)

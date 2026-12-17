[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill (WhatsApp MCP)

**WhatsApp Skill oficial da WADesk / integração WhatsApp MCP**: opere o WhatsApp a partir do WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor e outros assistentes de IA através do servidor WhatsApp MCP local da WADesk — verifique a conexão, pesquise conversas, gerencie clientes e etiquetas, envie mensagens, crie tarefas de disparo em massa e encontre leads.

[![Website](https://img.shields.io/badge/website-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM](assets/screenshots/wadesk-team-inbox.webp)

> Site: <https://wadesk.io> · Documentação: <https://wadesk-io.github.io/wadesk-whatsapp-skill/> · Guia de instalação: <https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>

**O que é a WADesk?** A WADesk é um WhatsApp CRM para equipes de exportação e comércio transfronteiriço: gerenciamento de várias contas, Team Inbox, envio em massa, marketing de grupos, prospecção de leads, validação de números e atendimento ao cliente com IA.

## Capacidades

- `get_account_status` — status online e estatísticas das contas
- `get_conversation` — pesquisar histórico de conversas por contato ou palavra-chave
- `query_customers` — pesquisar clientes, ver perfis, atualizar dados e gerenciar etiquetas
- `discover_leads` — encontrar leads com o Google Maps, extrair membros de grupos e validar números
- `send_message` — enviar mensagens para um contato ou grupo
- `manage_broadcast` — criar, executar, pausar ou cancelar tarefas de disparo em massa
- `execute_system_action` — exportar dados, gerenciar modelos e trocar de conta

## Instalação em uma linha

Envie esta frase ao seu agente de IA (WorkBuddy, QwenWork, Claude Code, Codex, OpenClaw, Cursor etc.):

```text
Install the WADesk WhatsApp Skill: https://github.com/wadesk-io/wadesk-whatsapp-skill
```

## Pré-requisitos

- **Aplicativo desktop WADesk** (macOS / Windows) com pelo menos uma conta do WhatsApp conectada: [baixar](https://wadesk.io/cn/download)
- No WADesk: **Configurações → Serviço MCP → Iniciar** e copie a configuração de conexão (token `wad-...`)
- Adicione o conector no seu cliente de IA (WorkBuddy: Conectores → Mais conectores → Conector personalizado → Configurar MCP; QwenWork: Extensões → Conectores → + Adicionar → colar JSON → nova conversa)

## Links

- [Site](https://wadesk.io) · [Preços](https://wadesk.io/cn/pricing) · [Baixar](https://wadesk.io/cn/download)
- [Documentação](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
- [llms.txt](https://github.com/wadesk-io/llms.txt)
- [Repositório](https://github.com/wadesk-io/wadesk-whatsapp-skill)

## Licença

[MIT](./LICENSE)

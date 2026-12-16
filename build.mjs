#!/usr/bin/env node
/**
 * Build platform-specific packages from the single source in this repo.
 *
 *   node build.mjs
 *
 * Outputs:
 *   dist/workbuddy/wadesk-whatsapp/        + .zip
 *   dist/qianwen/wadesk-whatsapp/          + .zip
 *   dist/agent-skills/wadesk-whatsapp/     + .zip
 *
 * Source of truth: root SKILL.md (body) + the platform adapters below.
 */

import fs from 'node:fs';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const ROOT = path.dirname(fileURLToPath(import.meta.url));
const NAME = 'wadesk-whatsapp';
const DIST = path.join(ROOT, 'dist');

const src = fs.readFileSync(path.join(ROOT, 'SKILL.md'), 'utf8');
const m = src.match(/^---\n([\s\S]*?)\n---\n/);
if (!m) throw new Error('SKILL.md is missing YAML frontmatter');
const sourceFrontmatter = m[1].trim();
const sourceBody = src.slice(m[0].length);
const version = (sourceFrontmatter.match(/^version:\s*(\S+)/m) || [])[1] || '1.0.0';

// Plain relative references for non-WorkBuddy clients.
const genericBody = sourceBody.replaceAll('@references/', 'references/');

const descriptions = {
  qianwen: [
    '当用户需要通过 WADesk 在 WhatsApp 上完成客户跟进与消息触达时使用本技能，包括检查账号连接、检索历史会话、查看与更新客户资料和标签、发送单条消息、创建群发任务、挖掘与验证线索。适用于外贸与跨境团队的日常客户运营。',
    'TRIGGER: 用户提到 WhatsApp 发消息、回复、跟进客户、群发、查聊天记录、查账号状态、挖线索，或 WADesk 工具报错、超时、连接不可用时。',
    'SKIP: 仅咨询 WhatsApp 文案、话术或平台规则且不需要真实操作，或用户明确不使用 WADesk、改用其他 SCRM 时。',
  ].join('\n'),
  agent: '通过 WADesk 本机 MCP 操作 WhatsApp，完成连接检查、会话检索、客户管理、消息发送、群发任务与线索挖掘。当用户提到 WhatsApp 发消息、回复、跟进客户、群发、查聊天记录、查账号状态或挖线索时使用。',
};

const qianwenFrontmatter = [
  '---',
  `name: ${NAME}`,
  'skill_type: mcp_interface',
  'description: |-',
  ...descriptions.qianwen.split('\n').map((l) => `  ${l}`),
  'trigger: 用户提到 WhatsApp 发消息、回复、跟进客户、群发、查聊天记录、查账号状态、挖线索；或 WADesk 工具报错、超时、连接不可用',
  'non-trigger: 仅咨询 WhatsApp 文案、话术或平台规则且不需要真实操作；或用户明确不使用 WADesk、改用其他 SCRM',
  'metadata:',
  `  version: "${version}"`,
  '---',
].join('\n');

const agentFrontmatter = [
  '---',
  `name: ${NAME}`,
  `description: ${descriptions.agent}`,
  'license: MIT',
  'metadata:',
  `  version: "${version}"`,
  '---',
].join('\n');

const platforms = {
  workbuddy: {
    frontmatter: `---\n${sourceFrontmatter}\n---`,
    body: sourceBody,
    dirs: ['references', 'scripts'],
    files: [],
  },
  qianwen: {
    frontmatter: qianwenFrontmatter,
    body: genericBody,
    dirs: ['references', 'scripts', 'tests'],
    files: ['README.md', 'LICENSE'],
  },
  'agent-skills': {
    frontmatter: agentFrontmatter,
    body: genericBody,
    dirs: ['references', 'scripts'],
    files: ['README.md', 'LICENSE'],
  },
};

fs.rmSync(DIST, { recursive: true, force: true });

const summary = [];
for (const [platform, cfg] of Object.entries(platforms)) {
  const outRoot = path.join(DIST, platform);
  const pkgDir = path.join(outRoot, NAME);
  fs.mkdirSync(pkgDir, { recursive: true });

  const skill = `${cfg.frontmatter}\n\n${cfg.body.replace(/^\n+/, '')}`;
  fs.writeFileSync(path.join(pkgDir, 'SKILL.md'), skill);

  for (const d of cfg.dirs) {
    fs.cpSync(path.join(ROOT, d), path.join(pkgDir, d), { recursive: true });
  }
  for (const f of cfg.files) {
    fs.copyFileSync(path.join(ROOT, f), path.join(pkgDir, f));
  }

  // Validate the basics every platform cares about.
  const desc = skill.match(/^description:\s*(.*)$/m)?.[1] || '';
  if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(NAME)) throw new Error(`invalid name: ${NAME}`);
  if (desc.length > 1024) throw new Error(`${platform}: description too long (${desc.length})`);
  if (!skill.startsWith('---\n')) throw new Error(`${platform}: missing frontmatter`);

  const zipName = `${NAME}-${platform}.zip`;
  const zipPath = path.join(outRoot, zipName);
  fs.rmSync(zipPath, { force: true });
  execFileSync('zip', ['-qr', zipName, NAME], { cwd: outRoot });
  summary.push({ platform, dir: path.relative(ROOT, pkgDir), zip: path.relative(ROOT, zipPath) });
}

fs.writeFileSync(
  path.join(DIST, 'manifest.json'),
  JSON.stringify({ name: NAME, version, builtAt: new Date().toISOString(), packages: summary }, null, 2) + '\n'
);

for (const s of summary) console.log(`${s.platform.padEnd(14)} ${s.zip}`);

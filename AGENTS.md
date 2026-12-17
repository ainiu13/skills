# Skills 仓库指南

## 仓库概述

本仓库存放自定义 AI skills，打包为 plugin 供 Codex 和 Claude Code 等运行时安装。

## 目录结构

```
skills/                      ← 所有 skill 目录（每个 skill 一个子目录）
  <skill-name>/
    SKILL.md                 ← 入口文件（必需）
    references/              ← 重量级参考内容（可选）
.codex-plugin/plugin.json   ← Codex plugin 清单
.claude-plugin/plugin.json  ← Claude Code plugin 清单
.claude-plugin/marketplace.json ← Claude Code marketplace 清单
AGENTS.md                   ← 本文件
README.md                   ← 用户文档
.gitignore
```

## SKILL.md 规范

### Frontmatter（YAML）

```yaml
---
name: skill-name-with-hyphens
description: Use when [具体触发条件和场景]
---
```

- `name`：最长 64 字符，仅小写字母、数字、连字符，与目录名一致
- `description`：最长 1024 字符，第三人称，**只描述何时使用**（触发条件），绝不总结流程
  - 以 "Use when..." 开头
  - 包含具体的症状、场景、触发短语
  - 为什么不能总结流程：description 会被 AI 当作快捷路径跳过 skill 正文
- 触发词以 frontmatter description 为唯一事实来源，正文和 README 不再单独定义

### 正文结构

```markdown
# 标题

## 概述
核心原则 1-2 句。

## 步骤/流程
...

## 注意事项
...
```

## Issue 生命周期规则

跨 skill 共享的 Issue 生命周期规则（讨论结果记录、关闭收尾、需求变更/取消）存放在 `skills/requirement-intake/references/issue-lifecycle.md`，是唯一事实来源。其他 skill 只按 skill 名引用，不复述规则内容。

## Issue 平台支持

Skills 同时支持 GitHub 和 GitLab：

- 通过 `git remote get-url origin` 判断平台
- GitHub 使用 `gh` CLI，GitLab 使用 `glab` CLI
- 平台差异的命令对照表统一存放在 `requirement-intake` skill 的「平台适配」章节
- CLI 不可用时降级为 `docs/TASKS.md` 文本清单

## 创建新 Skill 的流程

1. 确认这个 skill 是否真的必要（技术不是直觉显而易见的、跨项目复用的才创建）
2. 创建 `skills/<skill-name>/SKILL.md`，遵循上述规范
3. 如果 skill 内容超过 100 行，考虑把重量级参考拆到 `references/` 子目录
4. 更新 `README.md` 的 skills 列表表格
5. 运行 `.\validate.ps1` 确认全部通过
6. 运行 `.\sync.ps1` 同步到本机 AI 助手的 skills 安装目录
7. 提交推送（版本变更时更新 CHANGELOG.md）

## 约定

- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 使用用户偏好的语言
- 所有文档不包含机器特定路径（如个人用户目录）
- 每个 skill 必须有 `SKILL.md` 作为入口
- 跨 skill 引用一律按 skill 名（如"`project-init` skill 的阶段二"），**不要写仓库内相对路径**——skill 安装到使用方环境后是 `~/.claude/skills/<name>/` 或 `~/.agents/skills/<name>/`，仓库路径不存在
- 重要决策（跨 skill 的架构变更）需创建 ADR，存放在使用方项目的 `docs/decisions/`，不在本仓库重复

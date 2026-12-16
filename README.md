# Dev Workflow Skills

自定义 AI skills，打包为 plugin 供 Codex、Claude Code 等运行时安装。

## 目录结构

```
skills/                      ← 所有 skill
  issue-planner/
  issue-manager/
  project-init/
  requirement-intake/
.codex-plugin/plugin.json   ← Codex plugin 清单
.claude-plugin/             ← Claude Code plugin 清单 + marketplace
assets/
```

## Skills 列表

| Skill | 用途 | 触发短语示例 |
|-------|------|-------------|
| [requirement-intake](skills/requirement-intake/) | 需求分析、方案选择、Issue 树创建 | "我想加 XX"、"有个需求" |
| [issue-planner](skills/issue-planner/) | 推荐下一步实现哪个 Issue | "下一步"、"推荐任务" |
| [issue-manager](skills/issue-manager/) | Issue 创建/编辑/关闭、依赖管理 | "关闭 issue"、"创建 issue" |
| [project-init](skills/project-init/) | 新项目初始化（目录、AGENTS.md、标签） | "初始化项目"、"新项目" |

## 安装

### Codex

方式一：将整个仓库作为 plugin 安装（含 `.codex-plugin/plugin.json`）。

方式二：直接复制 skill 目录到本机 skills 路径：

```powershell
Copy-Item -Path ".\skills\issue-planner" -Destination "<你的codex-skills目录>\issue-planner" -Recurse
```

### Claude Code

方式一：将 `.claude-plugin/` 作为 plugin 安装。

方式二：复制 `skills/<skill-name>/` 到项目的 `.claude/skills/<skill-name>/` 或全局 `~/.claude/skills/<skill-name>/`。

安装后，对话中使用触发短语即可自动调用对应 skill。

## 贡献

参见 [AGENTS.md](AGENTS.md)。

## 约定

- 每个 skill 必须有 `SKILL.md` 作为入口，含 YAML frontmatter（name + description）
- description 只写触发条件（"Use when..."），不总结流程
- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 所有文档不包含机器特定路径

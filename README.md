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
.gitignore
```

## Skills 列表

| Skill | 用途 | 触发短语示例 |
|-------|------|-------------|
| [requirement-intake](skills/requirement-intake/) | 需求分析、方案选择、Issue 树创建 | "我想加 XX"、"有个需求" |
| [issue-planner](skills/issue-planner/) | 推荐下一步实现哪个 Issue | "下一步"、"推荐任务" |
| [issue-manager](skills/issue-manager/) | Issue 创建/编辑/关闭、依赖管理 | "关闭 issue"、"创建 issue" |
| [project-init](skills/project-init/) | 新项目初始化（目录、AGENTS.md、标签） | "初始化项目"、"新项目" |

## 安装

### Claude Code（plugin 方式，推荐）

添加 marketplace 后安装（Claude Code v2+ 语法）：

```bash
claude plugin marketplace add ainiu13/skills
claude plugin install dev-workflow@dev-workflow
```

> marketplace 名称取自 `.claude-plugin/marketplace.json` 的 `name` 字段（`dev-workflow`，不是仓库名）。不同版本的 `claude plugin` 子命令语法可能不同，以你本机 `claude plugin --help` 的输出为准。

### Codex（skills 目录方式）

将 `skills/` 下的各 skill 目录复制到 Codex 的 skills 安装目录（本机 `.codex/skills/` 路径）：

```powershell
# 单个 skill
Copy-Item -Path ".\skills\issue-planner" -Destination "<codex-skills目录>\issue-planner" -Recurse

# 全部 skills（在仓库根目录执行）
Get-ChildItem .\skills -Directory | ForEach-Object {
    Copy-Item $_.FullName -Destination "<codex-skills目录>\$($_.Name)" -Recurse -Force
}
```

Codex 也可以识别 `~/.agents/skills/` 作为跨运行时的通用 skills 路径。

### 通用（任意运行时）

大多数 AI 编码运行时（Codex、Copilot CLI、Gemini CLI 等）都支持 `~/.agents/skills/` 作为通用 skills 目录。将 skill 目录复制到该路径即可跨工具复用。

安装后，对话中使用触发短语即可自动调用对应 skill。

## 卸载

- Claude Code：`claude plugin uninstall dev-workflow`
- 手动安装：删除对应 skills 目录下的 skill 文件夹

## 贡献

参见 [AGENTS.md](AGENTS.md)。

## 约定

- 每个 skill 必须有 `SKILL.md` 作为入口，含 YAML frontmatter（name + description）
- description 只写触发条件（"Use when..."），不总结流程
- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 所有文档不包含机器特定路径

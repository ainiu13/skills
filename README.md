# Dev Workflow Skills

自定义 AI skills，打包为 plugin 供 Codex、Claude Code 等运行时安装。

## 目录结构

```
skills/                      ← 所有 skill
  requirement-intake/
  issue-planner/
  issue-manager/
  project-init/
    references/templates.md
  requirement-intake/
    references/issue-lifecycle.md  ← Issue 生命周期唯一事实来源
.codex-plugin/plugin.json   ← Codex plugin 清单
.claude-plugin/             ← Claude Code plugin 清单 + marketplace
.gitignore
```

## Skills 列表

| Skill | 用途 | 触发条件见各自 frontmatter description |
|-------|------|---------------------------------------|
| [requirement-intake](skills/requirement-intake/) | 需求分析、方案选择、Issue 树创建 | "我想加个功能"、"有个新需求" |
| [issue-planner](skills/issue-planner/) | 推荐下一步实现哪个 Issue | "下一步"、"推荐任务" |
| [issue-manager](skills/issue-manager/) | Issue 创建/编辑/关闭、依赖管理 | "创建 issue"、"关闭 issue"、"加个依赖" |
| [project-init](skills/project-init/) | 新项目初始化（目录、AGENTS.md、标签） | "初始化项目"、"新项目"、"给这个仓库加上管理" |

## Issue 平台支持

同时支持 GitHub 和 GitLab：

- 根据 `git remote get-url origin` 自动判断平台
- GitHub 使用 `gh` CLI，GitLab 使用 `glab` CLI
- 平台差异（父子关系、依赖声明、标签创建）的命令对照见 `requirement-intake` skill 的「平台适配」章节
- CLI 不可用时统一降级为 `docs/TASKS.md` 文本清单

## 全局流程

```mermaid
graph LR
    PI[project-init<br>阶段一] --> RI[requirement-intake<br>需求确认 + Issue 树]
    RI --> IP[issue-planner<br>推荐下一步]
    IP -->|用户确认| RI2[requirement-intake<br>需求讨论]
    RI2 --> IM[issue-manager<br>关闭 / 创建 implementation]
    IM -->|implementation 完成| DEVLOG[开发日志]
```

## 范围边界

本插件不覆盖：PR review 流程、多人协作分工、CI/CD 配置。

## 安装

### Claude Code（plugin 方式，推荐）

添加 marketplace 后安装（Claude Code v2+ 语法）：

```bash
# 替换 <你的用户名> 为实际 fork 或源仓库的 owner
claude plugin marketplace add <你的用户名>/skills
claude plugin install dev-workflow@dev-workflow
```

> marketplace 名称取自 `.claude-plugin/marketplace.json` 的 `name` 字段（`dev-workflow`，不是仓库名）。不同版本的 `claude plugin` 子命令语法可能不同，以你本机 `claude plugin --help` 的输出为准。

### Codex（skills 目录方式）

将 `skills/` 下的各 skill 目录复制到 Codex 的 skills 安装目录：

```powershell
# 单个 skill
Copy-Item -Path ".\skills\issue-planner" -Destination "<skills安装目录>\issue-planner" -Recurse

# 全部 skills（在仓库根目录执行）
Get-ChildItem .\skills -Directory | ForEach-Object {
    Copy-Item $_.FullName -Destination "<skills安装目录>\$($_.Name)" -Recurse -Force
}
```

### GitLab 平台额外依赖

使用 GitLab 时需安装 [glab CLI](https://gitlab.com/gitlab-org/cli) 并运行 `glab auth login`。

### 通用（任意运行时）

大多数 AI 编码运行时（Codex、Copilot CLI、Gemini CLI 等）都支持 `~/.agents/skills/` 作为通用 skills 目录。将 skill 目录复制到该路径即可跨工具复用。

安装后，对话中使用触发短语即可自动调用对应 skill。

## 验证与同步

修改 skill 后先运行验证：

```powershell
.\validate.ps1
```

验证通过后同步到本机：

```powershell
.\sync.ps1
```

版本变更时更新 [CHANGELOG.md](CHANGELOG.md)。

## 卸载

修改 skill 后运行同步脚本将最新内容复制到本机 AI 助手的 skills 安装目录：

```powershell
.\sync.ps1
```

## 卸载

- Claude Code：`claude plugin uninstall dev-workflow`
- 手动安装：删除对应 skills 目录下的 skill 文件夹

## 贡献

参见 [AGENTS.md](AGENTS.md)。

## 约定

- 每个 skill 必须有 `SKILL.md` 作为入口，含 YAML frontmatter（name + description）
- description 只写触发条件（"Use when..."），不总结流程
- Issue 生命周期规则以 `requirement-intake/references/issue-lifecycle.md` 为唯一事实来源，其他 skill 只引用不重复
- 触发词以各 skill frontmatter description 为唯一事实来源
- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 所有文档不包含机器特定路径

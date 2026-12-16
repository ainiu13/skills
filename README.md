# Skills

自定义 AI skills 仓库，打包为 plugin 供 Codex 和 Claude 安装使用。

## 目录结构

```
plugin/
├── .codex-plugin/
│   └── plugin.json          ← Codex plugin 清单
├── assets/
└── skills/
    ├── issue-planner/SKILL.md
    ├── issue-manager/SKILL.md
    ├── project-init/SKILL.md
    └── requirement-intake/SKILL.md
```

## Skills 列表

| Skill | 用途 | 触发短语示例 |
|-------|------|-------------|
| [requirement-intake](plugin/skills/requirement-intake/) | 需求分析、方案选择、Issue 树创建 | "我想加 XX"、"有个需求" |
| [issue-planner](plugin/skills/issue-planner/) | 推荐下一步实现哪个 Issue | "下一步"、"推荐任务" |
| [issue-manager](plugin/skills/issue-manager/) | Issue 创建/编辑/关闭、依赖管理 | "关闭 issue"、"创建 issue" |
| [project-init](plugin/skills/project-init/) | 新项目初始化（目录、AGENTS.md、标签） | "初始化项目"、"新项目" |

## 安装

### Codex

将 `plugin/` 目录内容复制到 Codex plugins 路径，或直接将 `plugin/skills/<skill-name>/` 复制到 `~/.codex/skills/`。

### Claude Code

将 `plugin/skills/<skill-name>/` 复制到项目的 `.claude/skills/<skill-name>/` 或全局 `~/.claude/skills/<skill-name>/`。

安装后，对话中使用触发短语即可自动调用对应 skill。

## 更新流程

1. 修改 `plugin/skills/` 下对应目录中的文件
2. 同步到你的 AI 助手 skills 安装目录
3. 提交推送

## 约定

- 每个 skill 必须有 `SKILL.md` 作为入口
- SKILL.md 包含 YAML frontmatter（name、description），同时兼容 Codex 和 Claude
- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 使用用户偏好的语言
- 所有文档不包含机器特定路径（如个人用户目录）

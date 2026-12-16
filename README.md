# Skills

自定义 Codex AI skills 仓库，供多个项目复用。

## 目录结构

```
skills/
├── issue-planner/
├── issue-manager/
├── project-init/
└── requirement-intake/
```

每个 skill 是一个独立目录，入口文件为 `SKILL.md`。

## Skills 列表

| Skill | 用途 | 触发短语示例 |
|-------|------|-------------|
| [requirement-intake](skills/requirement-intake/) | 需求分析、方案选择、Issue 树创建 | "我想加 XX"、"有个需求" |
| [issue-planner](skills/issue-planner/) | 推荐下一步实现哪个 Issue | "下一步"、"推荐任务" |
| [issue-manager](skills/issue-manager/) | Issue 创建/编辑/关闭、依赖管理 | "关闭 issue"、"创建 issue" |
| [project-init](skills/project-init/) | 新项目初始化（目录、AGENTS.md、标签） | "初始化项目"、"新项目" |

## 安装

将 `skills/<skill-name>/` 目录复制到 Codex 的 skills 安装目录（即你本机的 `.codex/skills/` 路径，具体位置因环境而异）。

例如：

```powershell
Copy-Item -Path ".\skills\issue-planner" -Destination "<你的codex-skills目录>\issue-planner" -Recurse
```

安装后，对话中使用触发短语即可自动调用对应 skill。

## 更新流程

1. 修改 `skills/` 下对应目录中的文件
2. 同步到你的 Codex skills 安装目录
3. 提交推送

## 约定

- 每个 skill 必须有 `SKILL.md` 作为入口
- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 使用用户偏好的语言
- 所有文档不包含机器特定路径（如个人用户目录）

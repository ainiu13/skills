# Skills 仓库

本仓库存放 Codex AI 助手的自定义 skills，供多个项目复用。

## Skills 列表

| Skill | 用途 | 触发短语示例 |
|-------|------|-------------|
| [requirement-intake](requirement-intake/) | 需求分析、方案选择、Issue 树创建 | "我想加 XX"、"有个需求" |
| [issue-planner](issue-planner/) | 推荐下一步实现哪个 Issue | "下一步"、"推荐任务" |
| [issue-manager](issue-manager/) | Issue 创建/编辑/关闭、依赖管理 | "关闭 issue"、"创建 issue" |
| [project-init](project-init/) | 新项目初始化（目录、AGENTS.md、标签） | "初始化项目"、"新项目" |

## 使用方式

将 skill 目录复制到 Codex 的 skills 安装目录（即你本机的 `.codex/skills/` 路径，具体位置因环境而异）。

例如：

```powershell
Copy-Item -Path ".\issue-planner" -Destination "<你的codex-skills目录>\issue-planner" -Recurse
```

安装后，对话中使用触发短语即可自动调用对应 skill。

## 更新流程

1. 在本仓库修改 skill 文件
2. 同步到你的 Codex skills 安装目录
3. 提交推送

## 注意事项

- 所有 skill 使用 `SKILL.md` 作为入口文件
- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 使用用户偏好的语言

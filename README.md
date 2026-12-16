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

### 方式一：直接安装到 Codex

将 skill 目录复制或链接到 Codex 的 skills 目录：

```
C:\Users\aojia\.codex\skills\
```

例如（Windows）：

```powershell
Copy-Item -Path "D:\work\skills\issue-planner" -Destination "C:\Users\aojia\.codex\skills\issue-planner" -Recurse
```

### 方式二：在对话中用触发短语

将 skill 安装后，对话中使用自然语言触发即可（不需要命令行调用）。

## 更新流程

1. 在本仓库修改 skill 文件
2. 同步到 `C:\Users\aojia\.codex\skills\` 对应目录
3. 提交推送

## 注意事项

- 所有 skill 使用 `SKILL.md` 作为入口文件
- 不硬编码仓库地址，始终使用当前工作目录的仓库
- 使用用户偏好的语言

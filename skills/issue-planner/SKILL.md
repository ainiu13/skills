---
name: issue-planner
description: "Use when the user asks what to do next, requests task priority recommendations, or asks which issue to implement - such as saying 下一步, 接下来做啥, 推荐任务, or 该做哪个issue."
---

# Issue Planner

触发短语：用户说`下一步`、`接下来做啥`、`推荐任务`、`该做哪个issue`时，自动使用此技能。

当用户询问"下一步该做什么"或要求推荐任务优先级时，使用此技能。适用于任何使用 GitHub Issue 追踪开发任务的仓库。

## 步骤

1. **确认当前仓库**：运行 `git remote get-url origin` 获取当前工作目录的远程仓库地址。如果是 SSH 格式（如 `git@github.com:owner/repo.git`），提取 `owner/repo` 作为 repo 参数。
2. **检查当前 Issue 状态**：运行 `gh issue list --state open --limit 200` 查看未完成的 Issue（自动使用当前仓库；`--limit 200` 避免分页漏看）。
3. **检查依赖关系**：主路径为运行 `gh issue view <编号> --json body -q .body`，在正文中查找"前置依赖"或"依赖关系"部分（文本约定适用于所有仓库）。可选增强：`gh issue view <编号> --json blockedBy -q .blockedBy` 获取结构化阻塞关系（旧版 GitHub Enterprise 或未启用该功能的仓库会报错，报错时忽略即可）。
4. **筛选候选任务**：找出所有前置依赖已完成（对应 Issue 已关闭）的任务。
5. **生成建议**：按以下优先级排序：
   - 能尽快产生实际价值的任务 > 基础设施优化
   - 无依赖且可并行的任务可同时推荐
6. **输出格式**：列出候选任务（编号 + 标题 + 依赖状态），给出推荐排序和理由（推荐一个 Issue 编号），由用户确认后再开始。

## Issue 生命周期中的角色

- 用户确认要做某个 Issue 后，该 Issue 进入需求讨论阶段（选项 + 推荐，待用户确认所有不确定项）。
- 需求讨论完成且所有不确定项经用户确认后，该 requirement Issue 可关闭，并创建对应的 implementation Issue。
- 如果有调研 Issue（标签 research），其结论需要写回相关 Issue 的正文后才能关闭。

## 所有 Issue 均已完成时

1. 建议对已完成模块进行验收（如手动验证核心流程、检查测试覆盖率、确认 CI 通过）。
2. 根据项目当前状态提出可扩展的新功能方向，供用户选择后再拆解为 Issue。
3. 新增功能前先创建父 Issue + 子 Issue，建立依赖关系（使用 `gh issue edit <子> --parent <父> --add-blocked-by <前置>`）。

## 注意事项

- 使用用户偏好的语言交流（中文用户用中文）。
- 不要在用户未确认前自动开始实现任何任务。
- 检查 Issue 状态时使用 `--state open`，避免推荐已完成的任务。
- 不硬编码仓库地址，始终使用当前工作目录的仓库。
- 异常降级：`gh` 未登录（提示用户运行 `gh auth login`）、仓库无远程（提示用户确认）、仓库未启用 Issue 追踪（降级为读取 `docs/TASKS.md` 维护任务清单）。

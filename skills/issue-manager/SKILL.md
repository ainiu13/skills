---
name: issue-manager
description: "Use when creating, editing, querying, or closing GitHub Issues - such as saying 关闭issue, 创建issue, or 任务. Also use when setting up parent-child issue relationships or recording development logs after completing tasks."
---

# Issue Manager

触发短语：用户提到`issue`、`关闭issue`、`创建issue`、`任务`时，自动使用此技能。

当需要创建、编辑、查询、关闭 GitHub Issue 时使用此技能。适用于任何仓库。

## Issue 类型与标签

任务类型通过标签区分（如果仓库中不存在这些标签，先用 `gh label create` 创建）：

- `requirement`（需求任务）：描述"做什么"和"为什么"，不涉及具体代码结构
- `implementation`（编码实现任务）：描述"怎么做"，包含文件路径、接口设计、实现细节
- `research`（调研任务）：调研目标、候选方案、产出要求

阶段/模块标签（如 `phase-1`、`module`、`infra`）根据项目实际需要创建，不硬编码。

## Issue 结构要求

每个 Issue 的正文必须包含：

- 任务描述
- 具体内容（checkbox 列表）
- 实现方式（如果是 implementation 类型）
- 验收标准
- 依赖关系（如有，用"前置依赖：#N"格式）

## 父子关系与依赖

- 父 Issue：定义整体目标和验收标准
- 子 Issue：可独立完成的原子任务
- 设置父子关系：`gh issue edit <子编号> --parent <父编号>`
- 声明依赖：`gh issue edit <子编号> --add-blocked-by <前置编号>`
- 无前置依赖的子 Issue 可在独立会话中实施

## 关闭 Issue

- 关闭前在正文末尾追加"实现总结"章节（如果是 implementation 类型）或"讨论结果"章节（如果是 requirement 类型）
- **requirement 类型关闭后必须创建实现 Issue**：无论用户怎么说、走哪条路径关闭的，都要在同一次操作里创建对应的 `implementation` Issue（除非已有实现 Issue 指向它）。这是无条件规则，不依赖任何特定措辞
- 关闭后写开发日志（如果是 implementation 类型），命名规则：`YYYY-MM-DD-issue编号-任务简述.md`
- 完整的 Issue 生命周期以 `requirement-intake` skill 的「Issue 生命周期」章节为唯一事实来源，此处不重复
- 讨论结果记录规则：纯需求细节写在 Issue 正文；重要决策写 ADR（`docs/decisions/`），正文引用 ADR 路径

## 注意事项

- 使用用户偏好的语言。
- 不硬编码仓库地址，始终使用当前工作目录的仓库。
- 创建 Issue 前必须经用户确认（由 `requirement-intake` skill 处理确认流程）。
- 异常降级：`gh` 未登录（提示用户运行 `gh auth login`）、仓库无远程（提示用户确认是否新建仓库）、仓库未启用 Issue 追踪（降级为在 `docs/TASKS.md` 维护任务清单，格式与 Issue 正文要求一致）。

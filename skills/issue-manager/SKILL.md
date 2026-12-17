---
name: issue-manager
description: "Use when creating, editing, or closing GitHub or GitLab Issues, or setting up parent-child issue relationships and dependencies - such as saying 创建issue, 关闭issue, or 加个依赖."
---

# Issue Manager

当需要创建、编辑或关闭 GitHub / GitLab Issue，或设置 Issue 依赖关系时使用此技能。适用于任何仓库。

触发条件见 frontmatter description。

## 平台适配

根据仓库远程地址判断 Issue 平台，CLI 命令对照见 `requirement-intake` skill 的「平台适配」章节。GitHub 用 `gh`，GitLab 用 `glab`；GitLab 原生不支持 Issue 父子关系，改用正文链接约定。

## Issue 类型与标签

任务类型通过标签区分（如果仓库中不存在这些标签，先用对应平台的命令创建）：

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
- 设置父子关系和依赖声明：按 `requirement-intake` skill 的「平台适配」章节选择命令
- 无前置依赖的子 Issue 可在独立会话中实施

## 关闭 Issue

关闭前的收尾动作（追加章节、创建 implementation Issue、验收 checklist、写开发日志）以及需求变更/取消的处理规则，统一见 `requirement-intake` skill 的 `references/issue-lifecycle.md`（唯一事实来源），此处不重复。

## 注意事项

- 使用用户偏好的语言。
- 不硬编码仓库地址，始终使用当前工作目录的仓库。
- 创建 Issue 前必须经用户确认（由 `requirement-intake` skill 处理确认流程）。
- 异常降级规则见 `requirement-intake` skill 的 `references/platform-adapters.md` 的「降级规则」章节。

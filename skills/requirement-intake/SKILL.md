---
name: requirement-intake
description: "Use when the user proposes a new feature, requirement, or functionality request - such as saying 我想加个功能, 有个新需求, 帮我设计一下, or 新需求. Triggers before any Issue is created for a new request."
---

# Requirement Intake

当用户提出新需求或功能请求时，使用此技能。核心原则：**未经用户明确确认，不得创建任何 Issue。**

触发条件见 frontmatter description。

## 平台适配

根据仓库远程地址判断 Issue 平台（GitHub 用 `gh`，GitLab 用 `glab`）。命令对照表和降级规则见 `references/platform-adapters.md`（唯一事实来源），本 skill 及后续步骤中的 CLI 命令按检测到的平台选择对应实现。

## 流程

### 第一步：理解需求

收到需求后，分析用户意图，识别以下不确定项：

- 功能范围：哪些是必须的，哪些是可选的
- 技术方案：有无多种实现路径（如用库 A 还是库 B）
- 影响范围：会修改哪些模块，是否与现有功能冲突
- 优先级：是紧急需求还是可以排在后续迭代
- 是否需要调研：如果某些不确定项需要外部信息（API 文档、工具能力验证、技术可行性）才能确定，标记为"需调研"

### 第二步：提出方案供选择

将不确定项整理为明确的选项，每个问题提供：

- **2-3 个选项**，每个选项附带简要说明（优缺点、适用场景）
- **一个推荐项**（标注"推荐"），并说明推荐理由
- 对于简单无需讨论的细节，不主动提问，避免过度打扰

示例输出格式：

> **问题 1：通知渠道用什么实现？**
> - A. Telegram Bot — 部署简单，API 免费（推荐）
> - B. Bark — 适合 iOS 用户，推送速度快
> - C. 邮件 — 通用性最强但不够实时

### 第三步：等待确认

- 将所有问题一次性提出，不要分批问
- 等用户逐项或整体回复后，汇总确认结果
- 如果用户选了非推荐项，不要质疑，直接按用户选择执行
- 如果用户回复"就用推荐项"，按所有推荐项执行

### 第四步：技术栈确认（条件触发）

仅当同时满足以下两个条件时才执行本步，否则整步跳过：

- 项目根 `docs/decisions/README.md` 的头部含标记 `<!-- project-init: stage=1 -->`
- `AGENTS.md` 不存在

该标记由 `project-init` 阶段一写入、阶段二完成后删除，因此本步只针对"阶段一刚完成、还没进入阶段二"的项目；已有 `AGENTS.md` 或使用 ADR 的老仓库不会命中。

满足条件时必须额外询问用户：

- **问题：项目使用什么技术栈？**（如 Go / Node.js / Python 等，给选项 + 推荐）
- **问题：项目采用什么组织形式？**（单体应用 / 微服务 / CLI 工具 / Web 全栈等，给选项 + 推荐）

这两项确认后，载入 `project-init` skill 并执行其「阶段二」章节（创建目录结构与 AGENTS.md）。不要在本 skill 里复述阶段二的细节。

### 第五步：确认后创建 Issue 树

经用户确认后，按以下规则创建 Issue 结构：

1. **创建父 Issue**：整体需求和验收标准，标签为 `requirement`
2. **拆解子 Issue**：如果需求复杂，拆解为多个子需求任务，每个子 Issue 标签为 `requirement`
3. **建立依赖**：按 `references/platform-adapters.md` 的命令设置父子关系和依赖关系（GitLab 无原生父子关系时改用正文链接）
4. **调研任务**：对于标记为"需调研"的不确定项，创建独立的调研 Issue（标签 `research`），内容包含调研目标、候选方案、产出要求。调研完成后将结论写回相关 Issue 的正文中。
5. **完成后汇报**：向用户展示完整的 Issue 树（编号、标题、依赖关系），确认无误

### 需求变更与取消

- 需求变更：更新父 Issue 的范围和验收标准，经用户确认后调整子 Issue。
- 需求取消：关闭相关 Issue 并注明原因，不创建 implementation Issue。
- 详细规则见 `references/issue-lifecycle.md`（唯一事实来源）。

### Issue 生命周期

完整生命周期规则（讨论结果记录、关闭后的收尾动作、验收 checklist、需求变更/取消）以 `references/issue-lifecycle.md` 为唯一事实来源，此处不重复。

## 注意事项

- 使用用户偏好的语言交流。
- 不硬编码仓库地址，始终使用当前工作目录的仓库。
- 如果用户的需求非常明确没有歧义，可以跳过第二步直接确认："需求清晰，我准备创建 XX 类型的 Issue，确认吗？"
- 如果需求涉及多个模块，建议拆解为父子 Issue，先让用户确认拆解方式再创建。
- 不要在用户未确认前自动创建任何 Issue。
- CLI 不可用时的降级行为见 `references/platform-adapters.md` 的「降级规则」。

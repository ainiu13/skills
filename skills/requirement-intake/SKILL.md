---
name: requirement-intake
description: "Use when the user proposes a new feature, requirement, or functionality request - such as saying 我想加, 有个需求, 帮我实现, or 新功能. Triggers before any Issue is created: analyzes the request, presents options with recommendations, and waits for explicit user confirmation before proceeding."
---

# Requirement Intake

触发短语：用户说`需求`、`我想加`、`我想做一个`、`帮我实现`、`新功能`时，自动使用此技能。

当用户提出新需求或功能请求时，使用此技能。核心原则：**未经用户明确确认，不得创建任何 Issue。**

## 流程

### 第一步：理解需求

收到需求后，分析用户意图，识别以下不确定项：

- 功能范围：哪些是必须的，哪些是可选的
- 技术方案：有无多种实现路径（如用库 A 还是库 B）
- 影响范围：会修改哪些模块，是否与现有功能冲突
- 优先级：是紧急需求还是可以排在后续迭代
- 是否需要调研：如果某些不确定项需要外部信息（API 文档、工具能力验证、技术可行性）才能确定，标记为"需调研"

**技术栈确认（阶段二触发条件）**：如果项目尚未创建目录结构和 AGENTS.md（即 `project-init` 阶段一刚完成，还没有进入阶段二），此时必须额外询问用户：

- **问题：项目使用什么技术栈？**（如 Go / Node.js / Python 等，给选项 + 推荐）
- **问题：项目采用什么组织形式？**（单体应用 / 微服务 / CLI 工具 / Web 全栈等，给选项 + 推荐）

这两项确认后，触发 `project-init` 阶段二：创建目录结构和 AGENTS.md（参见 `project-init` skill 的两阶段流程）。如果项目已完成阶段二（目录结构和 AGENTS.md 已存在），跳过此步骤。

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
>
> **问题 2：是否需要支持多平台（不止 HackerOne）？**
> - A. 仅 HackerOne，先跑通核心链路（推荐）
> - B. 同时支持 Bugcrowd 和 Intigriti

### 第三步：等待确认

- 将所有问题一次性提出，不要分批问
- 等用户逐项或整体回复后，汇总确认结果
- 如果用户选了非推荐项，不要质疑，直接按用户选择执行
- 如果用户回复"就用推荐项"，按所有推荐项执行

### 第四步：确认后创建 Issue 树

经用户确认后，按以下规则创建 Issue 结构：

1. **创建父 Issue**：整体需求和验收标准，标签为 `requirement`
2. **拆解子 Issue**：如果需求复杂，拆解为多个子需求任务，每个子 Issue 标签为 `requirement`
3. **建立依赖**：用 `gh issue edit <子> --parent <父>` 设置父子关系，用 `gh issue edit <子> --add-blocked-by <前置>` 声明依赖关系
4. **调研任务**：对于标记为"需调研"的不确定项，创建独立的调研 Issue（标签 `research`），内容包含调研目标、候选方案、产出要求。调研完成后将结论写回相关 Issue 的正文中。

**技术栈确认（阶段二触发条件）**：如果项目尚未创建目录结构和 AGENTS.md（即 `project-init` 阶段一刚完成，还没有进入阶段二），此时必须额外询问用户：

- **问题：项目使用什么技术栈？**（如 Go / Node.js / Python 等，给选项 + 推荐）
- **问题：项目采用什么组织形式？**（单体应用 / 微服务 / CLI 工具 / Web 全栈等，给选项 + 推荐）

这两项确认后，触发 `project-init` 阶段二：创建目录结构和 AGENTS.md（参见 `project-init` skill 的两阶段流程）。如果项目已完成阶段二（目录结构和 AGENTS.md 已存在），跳过此步骤。
5. **完成后汇报**：向用户展示完整的 Issue 树（编号、标题、依赖关系），确认无误

### Issue 生命周期

- 子 Issue 创建后处于 open 状态，等待用户指定开始
- 用户会询问"下一步做什么"，此时使用 skill `issue-planner` 推荐一个 Issue 编号
- 用户确认要做某个 Issue 后，讨论需求细节：给出选项 + 推荐，所有不确定项经用户确认后，该 Issue 的需求讨论阶段完成。
- 讨论结果的记录分两种情况：
  - **纯需求细节**（如具体的文案、UI 布局、功能开关等实现层面的小决策）：直接写在 Issue 正文的"讨论结果"章节中。
  - **重要决策**（如技术方案选型、架构变更、影响多个模块的设计决策）：写入新 ADR 文件（`docs/decisions/`），供整个项目长期参考。同时在 Issue 正文的"讨论结果"章节中引用该 ADR 文件路径。
- 该 requirement Issue 关闭时，正文已包含完整的讨论结果记录（纯需求细节在正文中，重要决策引用 ADR），供后续编码实现时参考。
- 关闭 requirement Issue 后，创建对应的编码实现 Issue（标签 `implementation`）。如果讨论中有重要决策产生了 ADR，在 implementation Issue 正文中引用该 ADR 文件路径；纯需求细节则直接写在 implementation Issue 正文中。

### 注意事项

- 使用用户偏好的语言交流。
- 不硬编码仓库地址，始终使用当前工作目录的仓库。
- 如果用户的需求非常明确没有歧义，可以跳过第二步直接确认："需求清晰，我准备创建 XX 类型的 Issue，确认吗？"
- 如果需求涉及多个模块，建议拆解为父子 Issue，先让用户确认拆解方式再创建。
- 不要在用户未确认前自动创建任何 Issue。





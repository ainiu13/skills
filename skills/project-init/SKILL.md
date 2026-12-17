---
name: project-init
description: "Use when the user asks to initialize a new project, set up repository infrastructure, or bootstrap a fresh codebase - or to add workflow infrastructure to an existing repository. Trigger phrases include 初始化项目, 新项目, 搭架子, or 给这个仓库加上管理."
---

# Project Init

当用户要求初始化一个新项目（或在一个已有仓库中建立开发管理基础设施）时，使用此技能。

触发条件见 frontmatter description。

## 核心原则

**初始化阶段只搭建与需求和技术栈无关的管理基础设施。** 目录结构、AGENTS.md 中的技术规范等内容依赖具体需求和技术选型，必须在需求确认后才能创建。

## 两阶段流程

### 阶段一：初始化（本 skill 执行）

此时不知道需求、不知道技术栈，只创建以下内容。模板与清单在 `references/templates.md`，执行前先读取：

1. **`docs/decisions/README.md`** — ADR 索引与格式模板（附录 A），**文件头部加一行标记 `<!-- project-init: stage=1 -->`**，用于让 `requirement-intake` 识别"阶段一刚完成"
2. **`docs/devlogs/README.md`** — 开发日志索引（附录 B）
3. **Issue 平台标签**（先与用户确认是否使用 Issue 追踪，完整清单见附录 C；GitHub 用 `gh`，GitLab 用 `glab`，命令对照见 `requirement-intake` skill 的「平台适配」章节）
4. **最小 README.md** — 只包含项目名称和一句话定位（从用户描述中提炼），不预设技术栈内容
5. **初始提交**（推送前先与用户确认）

初始化完成后，告知用户：
- 目录结构和 AGENTS.md 会在第一个需求确认后创建
- 后续可通过 `requirement-intake` skill 提出新需求

### 阶段二：项目结构（由第一个需求触发）

**进入方式**：本阶段不会自动执行，只有以下两条路径，且都要用户确认后才动手：

1. `requirement-intake` 在执行「技术栈确认」步骤时识别到阶段一标记（`docs/decisions/README.md` 含 `<!-- project-init: stage=1 -->` 且 `AGENTS.md` 不存在），载入本 skill 执行本阶段。
2. 用户在阶段一就明确给出了技术栈和需求——此时可以询问"是否直接进入阶段二"，用户同意后执行。

除这两条路径外，不要自行进入阶段二。

此时已知道技术栈和项目形态，再创建：

1. **目录结构** — 根据确认的技术栈和需求提出建议结构（如 Go 项目：`cmd/` `internal/` `pkg/` `configs/` `tests/`），让用户确认或调整后创建。

2. **AGENTS.md** — 生成包含以下章节的仓库规范（内容基于已确认的技术栈）：
   - 项目概述
   - 项目结构与模块组织（含 docs/decisions 和 docs/devlogs 的命名规则）
   - 构建与开发命令
   - 编码风格与命名规范
   - 测试规范
   - 提交与 PR 规范
   - 文档语言（默认：文档用用户偏好的语言，代码注释和标识符用英文）
   - 安全与配置注意事项

   **不要在 AGENTS.md 中写入流程性约定**（Issue 管理、需求确认流程），这些由 skills 处理。

阶段二的产出作为第一个需求 implementation Issue 的一部分，或作为独立的 bootstrap Issue 执行（与用户确认采用哪种方式）。

阶段二完成后，移除 `docs/decisions/README.md` 头部的 `<!-- project-init: stage=1 -->` 标记，避免后续被重复识别。

## 执行前确认

执行任何创建操作前，先与用户确认：

1. **仓库远程地址**：运行 `git remote get-url origin` 检查是否已有远程仓库；如果没有，询问用户是否需要创建。
2. **是否使用 Issue 追踪**：如果是，确认使用 GitHub 还是 GitLab（根据远程地址），创建标签并告知后续会用 `issue-manager` skill 管理。
3. **已有仓库（brownfield）检查**：如果仓库已存在同名标签或 Issue，先向用户展示冲突项，确认是复用还是重命名后再继续，不静默覆盖。

## 注意事项

- 使用用户偏好的语言交流。
- 不硬编码仓库地址，始终使用当前工作目录的仓库。
- 阶段一严禁创建任何依赖技术栈的目录（如 `src/`、`cmd/`）或文件。
- 如果用户在初始化时已经明确说了技术栈和需求，可以询问是否直接进入阶段二（见「阶段二 · 进入方式」路径 2）。

## 附录

模板与清单见 `references/templates.md`（附录 A：ADR 模板、附录 B：开发日志模板、附录 C：Issue 标签清单）。

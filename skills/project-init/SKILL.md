---
name: project-init
description: "Use when the user asks to initialize a new project, set up repository infrastructure, or bootstrap a fresh codebase - such as saying 初始化项目, 新项目, or 搭架子. Triggers when directory structure, AGENTS.md, ADR templates, or GitHub labels need to be created for the first time."
---

# Project Init

触发短语：用户说`初始化项目`、`新项目`、`搭架子`时，自动使用此技能。

当用户要求初始化一个新项目（或在一个已有仓库中建立开发管理基础设施）时，使用此技能。

## 前置确认

执行任何创建操作前，先与用户确认以下内容（选项 + 推荐）：

1. **仓库远程地址**：运行 `git remote get-url origin` 检查是否已有远程仓库；如果没有，询问用户是否需要创建。
2. **目录结构**：根据项目类型（Go / Node / Python 等）提出建议结构，让用户确认或调整。
3. **是否使用 GitHub Issue 追踪**：如果是，后续会用 `issue-manager` skill 管理。

## 执行内容

### 1. 创建目录结构

根据项目类型创建对应目录。Go 项目示例：

```
cmd/
internal/
pkg/
configs/
tests/
docs/
docs/decisions/
docs/devlogs/
```

### 2. 创建 AGENTS.md

生成包含以下章节的仓库规范（根据项目类型调整）：

- 项目概述
- 项目结构与模块组织（含 docs/decisions 和 docs/devlogs 的命名规则）
- 构建与开发命令
- 编码风格与命名规范
- 测试规范
- 提交与 PR 规范
- 文档语言（默认：文档用用户偏好的语言，代码注释和标识符用英文）
- 安全与配置注意事项

**不要在 AGENTS.md 中写入流程性约定**（Issue 管理、需求确认流程），这些由 skills 处理。

### 3. 创建文档模板

- `docs/decisions/README.md` — ADR 索引，包含文件命名规则和格式模板：

```markdown
# 决策记录（ADR）

本目录存放项目开发过程中的关键技术决策记录。

## 文件命名规则
NNNN-决策简述.md

## ADR 格式模板
# NNNN - 决策标题
- **日期**：YYYY-MM-DD
- **状态**：已采纳 / 已废弃 / 已替换
- **背景**：为什么需要做这个决策
- **决策**：选了什么方案
- **理由**：为什么选这个方案而不是其他方案
- **影响**：对项目架构或后续开发的影响
```

- `docs/devlogs/README.md` — 开发日志索引，命名规则：`YYYY-MM-DD-issue编号-任务简述.md`

### 4. 创建 GitHub 标签（如果使用 Issue 追踪）

```bash
gh label create "requirement" --description "需求任务" --color 76D7C4
gh label create "implementation" --description "编码实现任务" --color E74C3C
gh label create "research" --description "调研任务" --color 7057FF
```

阶段标签（如 `phase-1` / `phase-2`）根据项目实际情况创建，先与用户确认。

### 5. 初始提交

确认以上文件创建完毕后，执行：

```bash
git add .
git commit -m "docs: 初始化仓库结构与决策记录"
git push origin main
```

推送前先与用户确认。

## 注意事项

- 使用用户偏好的语言交流。
- 不硬编码仓库地址，始终使用当前工作目录的仓库。
- 初始化完成后，告知用户后续可通过 `requirement-intake` skill 提出新需求，通过 `issue-planner` skill 查看下一步建议。




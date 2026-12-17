# Project Init 模板

`project-init` 阶段一创建管理基础设施时使用。本文件内容原样写入使用方项目。

## 附录 A：ADR 模板

写入 `docs/decisions/README.md`（文件第一行加标记 `<!-- project-init: stage=1 -->`，阶段二完成后删除）：

```markdown
<!-- project-init: stage=1 -->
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

## 附录 B：开发日志模板

写入 `docs/devlogs/README.md`：

```markdown
# 开发日志

本目录存放每个开发任务的具体实施记录。

## 文件命名规则
YYYY-MM-DD-issue编号-任务简述.md
```

## 附录 C：Issue 标签清单

阶段一确认使用 Issue 追踪后，在目标仓库执行。根据仓库远程地址选择平台（GitHub 用 `gh`，GitLab 用 `glab`）：

```bash
# GitHub
gh label create "requirement" --description "需求任务" --color 76D7C4
gh label create "implementation" --description "编码实现任务" --color E74C3C
gh label create "research" --description "调研任务" --color 7057FF

# GitLab
glab label create --name "requirement" --description "需求任务" --color "#76D7C4"
glab label create --name "implementation" --description "编码实现任务" --color "#E74C3C"
glab label create --name "research" --description "调研任务" --color "#7057FF"
```

阶段标签（如 `phase-1` / `phase-2`）根据项目实际需要后续创建，先与用户确认。

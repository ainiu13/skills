# Issue 生命周期（唯一事实来源）

本文件是 Issue 从创建到关闭全过程的唯一权威规则。`requirement-intake`、`issue-planner`、`issue-manager` 都引用本文件，不再各自复述。

## 状态流转

```
requirement（open）→ 需求讨论 → 关闭（正文含讨论结果）→ implementation（open）→ 编码实现 → 验收 → 关闭（写开发日志）
```

## 需求讨论

- 用户确认要做某个 Issue 后进入需求讨论：给出选项 + 推荐，所有不确定项经用户确认后讨论完成。
- 讨论结果的记录分两种情况（判定标准）：
  - **写入 Issue 正文**：只改文案、功能开关、UI 布局等实现层面的小决策，不改动对外接口、依赖或跨模块结构。
  - **写入 ADR**（路径按仓库 AGENTS.md 约定，通常在 `docs/decisions/`）：改动对外接口、增删依赖、跨模块结构、技术方案选型。同时在 Issue 正文的"讨论结果"章节中引用该 ADR 文件路径。

## 关闭 requirement Issue

- **无条件规则（无论由哪条路径关闭）**：必须创建对应的 `implementation` Issue（标签 `implementation`），除非已有实现 Issue 指向它。
- requirement Issue 关闭时正文已包含完整讨论结果；implementation Issue 正文引用相关 ADR 文件路径（按仓库 AGENTS.md 约定的 ADR 路径），纯需求细节则直接写入。
- 调研 Issue（标签 `research`）的结论写回相关 Issue 正文后才能关闭。

## 关闭 implementation Issue

- 关闭前在正文末尾追加"实现总结"章节。
- 验收 checklist：手动验证核心流程、测试通过、CI 通过（按项目实际调整，结果写入"实现总结"）。
- 关闭后在 `docs/devlogs/` 写开发日志，命名规则 `YYYY-MM-DD-issue编号-任务简述.md`（模板见 `project-init` skill 附录 B）。

## 需求变更

- 讨论中发现需求变化：先更新父 Issue 正文（范围、验收标准），经用户确认后调整子 Issue（新增、修改描述或调整依赖）。
- 已关闭的 requirement Issue 不重开；范围外的新需求走 `requirement-intake` 新流程。

## 需求取消

- 关闭相关 requirement Issue，并在正文注明取消原因。
- 其未完成的子 Issue 一并关闭，注明"随父需求取消"。
- 取消不创建 implementation Issue。

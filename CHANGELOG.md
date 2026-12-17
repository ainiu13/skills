# Changelog

本项目遵循 [Keep a Changelog](https://keepachangelog.com/) 格式。

## [1.1.0] - 2026-12-17

### Added
- Issue 平台支持扩展到 GitLab（`glab` CLI），平台命令对照统一存放在 `requirement-intake/references/platform-adapters.md`
- CLI 不可用时统一降级为 `docs/TASKS.md` 文本清单
- 需求变更与取消流程（issue-lifecycle.md 新增章节）
- implementation Issue 关闭时的验收 checklist
- `sync.ps1` 一键同步脚本
- `validate.ps1` 规范验证脚本（frontmatter / name 一致性 / JSON / 触发词冲突 / 行数）
- `CHANGELOG.md`

### Changed
- Issue 生命周期规则收敛到 `requirement-intake/references/issue-lifecycle.md`（唯一事实来源），issue-manager 和 issue-planner 改为引用，消除三处重复
- 平台适配命令对照收敛到 `requirement-intake/references/platform-adapters.md`，消除降级规则三处重复
- `requirement-intake` 正文拆分，平台适配章节移入 references
- ADR 路径约定改为引用仓库 AGENTS.md，不再在 issue-lifecycle.md 中硬编码
- stage=1 标记从 README.md 移到 `docs/decisions/README.md` 头部，避免用户编辑 README 导致状态死锁
- `requirement-intake` description 去掉歧义触发词"帮我实现"
- `issue-manager` description 收紧：删除"任务"和"development logs"触发
- `project-init` description 补充 brownfield 场景
- README 去掉硬编码仓库地址，改为 `<你的用户名>/skills` 占位符
- README 去掉机器特定路径，改用 `<skills安装目录>` 占位符
- README 新增全局流程图（mermaid）和范围边界说明

## [1.0.0]

初始版本：requirement-intake、issue-planner、issue-manager、project-init 四个 skills，打包为 dev-workflow plugin。

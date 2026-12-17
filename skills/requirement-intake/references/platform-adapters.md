# 平台适配

`requirement-intake`、`issue-planner`、`issue-manager` 共用的平台检测、命令对照与降级规则（唯一事实来源）。

## 平台检测

运行 `git remote get-url origin` 根据远程地址判断：

- 指向 `github.com` → GitHub，使用 `gh` CLI
- 指向 GitLab（`gitlab.com` 或自建 GitLab 域名）→ GitLab，使用 `glab` CLI

## 命令对照

| 操作 | gh (GitHub) | glab (GitLab) |
|------|-------------|---------------|
| 列出 | `gh issue list --state open --limit 200` | `glab issue list --state opened` |
| 查看 | `gh issue view <编号> --json body -q .body` | `glab issue view <编号>` |
| 创建 | `gh issue create` | `glab issue create` |
| 关闭 | `gh issue close <编号>` | `glab issue close <编号>` |
| 父子关系 | `gh issue edit <子> --parent <父>` | GitLab 原生不支持；改用正文链接：父正文加"子任务：#N"，子正文加"父需求：#N" |
| 依赖 | `gh issue edit <子> --add-blocked-by <前置>` | `glab issue edit <子> --add-blocked-by <前置>`（如实例不支持，用正文"前置依赖：#N"约定） |
| 标签 | `gh label create` | `glab label create` |

## 降级规则

- **CLI 未安装或未登录**：提示用户安装并登录对应 CLI（`gh auth login` / `glab auth login`）。用户明确拒绝时降级为在 `docs/TASKS.md` 维护任务清单（格式与 Issue 正文要求一致），并跳过标签、依赖等平台功能。
- **仓库无远程**：提示用户确认远程地址（issue-manager 场景下可询问是否新建仓库）。
- **仓库未启用 Issue 追踪**：降级为在 `docs/TASKS.md` 维护任务清单。

# BoomBoomFly Skills

个人与 JMU AIR LAB 沉淀的 Agent Skills 仓库，遵循通用 Agent Skills 目录规范（`skills/<skill-name>/SKILL.md`），可直接配合 Orca、Antigravity、Claude Code、Codex、Gemini CLI 等工具使用。

## 已有 Skills

| Skill | 定位 |
| :--- | :--- |
| [`wanone`](skills/wanone/SKILL.md) | 以 wanone 的思考方式、审阅标准、表达口味与决策品味协助方案选型、文档写作、内容删减与质量挑刺（不替代各代码仓的 `AGENTS.md`）。 |

## 目录结构

```text
skills/
  └── <skill-name>/
        ├── SKILL.md          # 技能定义（必填，含 YAML frontmatter）
        ├── references/       # 按需加载的参考文档（可选）
        └── scripts/          # 配套脚本（可选）
template/
  └── SKILL.md                # 新建 Skill 的最小模板
scripts/
  └── link-local.ps1          # Windows 一键软链到本地各 Agent 目录
```

## 新增一个 Skill

1. 在 `skills/` 下新建目录，名称使用小写字母与连字符（例如 `skills/ros2-debug/`）。
2. 复制 `template/SKILL.md` 进去，写清楚 `name`、`description`（触发条件）和精简可执行的步骤。
3. 提交并推送后，其他机器可通过 `npx skills add BoomBoomFly/skills` 安装。

## 本地直接使用（实时生效）

在 Windows PowerShell 中运行本地链接脚本，会将 `skills/` 下的每个技能通过目录联接（Junction）挂到本地 Agent 目录，修改仓库文件即可立即生效：

```powershell
# 链接到 ~/.agents/skills、~/.gemini/skills 和 ~/.claude/skills
.\scripts\link-local.ps1 -Target all

# 也可链接到指定 Orca Bot 的专属 skills 目录（例如元宝）
.\scripts\link-local.ps1 -BotHome "$env:USERPROFILE\.orca\bots\bot"
```

## 编写原则

- **短而硬**：只写能改变决策的规则与稳定步骤，不堆砌废话和易过时的细节。
- **触发条件清晰**：`description` 明确说明“什么场景用、什么场景不用”。
- **按需拆分**：长参考文档放 `references/`，主 `SKILL.md` 保持精简可扫读。

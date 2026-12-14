# BoomBoomFly Skills

个人与 JMU AIR LAB（`BoomBoomFly`）沉淀的 Agent Skills 仓库，遵循通用 Agent Skills 规范（`skills/<skill-name>/SKILL.md`），按**个人工具集 + 实验室集体记忆总线**组织，适用于 Orca、Antigravity、Claude Code、Codex、Gemini CLI 等工具。

## 已有 Skills

| Skill | 定位 |
| :--- | :--- |
| [`wanone`](skills/wanone/SKILL.md) | wanone 个人高频工具集：涵盖编码设计、方案选型、排障、PR 审阅合入、压测取证、文档写作与子代理宪法。 |
| [`airlab`](skills/airlab/SKILL.md) | JMU AIR LAB 集体记忆总线：协作节奏、硬件/机器人契约底线、成员 Skill 晋升与毕业冻结规约。 |

## 目录结构

```text
skills/
  ├── wanone/                     # 个人高频工具集（按成员命名）
  │     ├── SKILL.md              # 极薄总控与路由表
  │     └── references/           # 按需加载专项（coding-core / review / debug / verify / write / worker / evolve）
  └── airlab/                     # JMU AIR LAB 公共集体记忆总线
        └── SKILL.md
template/
  └── SKILL.md.tmpl               # 新建个人或实验室 Skill 的模板（.tmpl 防安装器误扫）
```

## 安装与使用

- **跨机器安装**（通过 `skills.sh` CLI）：
  ```bash
  npx skills add BoomBoomFly/skills
  # 或个人同步镜像：npx skills add wanone111/skills
  ```
- **本地实时生效**：将 `skills/<skill-name>` 目录软链（Windows Junction / Linux symlink）到各 Agent 的 skills 目录（如 `~/.agents/skills`、`~/.gemini/skills`、`~/.claude/skills`、`~/.codex/skills`、`~/.cc-switch/skills` 或 Orca Bot 的 `skills/`）。

## 编写与沉淀原则（铁打的 Skills，流水的成员）

- **一人一目录 + 公共总线**：成员个人高频经验放 `skills/<github-handle>/`，跨成员复用 ≥2 次且经实测验证的硬规则经周五复盘晋升入 `skills/airlab/`；成员毕业后标记 `status: alumni` 冻结只读。
- **短而硬**：只写能改变决策的规则与稳定边界，不堆废话和易过时的仓库内部路径；能转 Lint/CI 的不留文字。
- **按需加载**：主 `SKILL.md` 保持精简可扫读，长专项放 `references/`。

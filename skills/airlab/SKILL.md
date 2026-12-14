---
name: airlab
description: JMU AIR LAB（BoomBoomFly）实验室集体记忆总线：协作节奏、硬件/机器人契约底线、个人 Skill 晋升与毕业归档规约；用于实验室仓库开发、周会复盘与跨成员经验沉淀，不替代各代码仓 AGENTS.md。
---

# JMU AIR LAB 集体记忆总线

铁打的 Skills，流水的成员；具体代码仓的构建、硬件引脚与架构规则以各仓 `AGENTS.md` 为准。

- **协作节奏**：例会固定周一（Triage & Sprint 规划）与周五（Demo、复盘与知识沉淀）；任务周期按 `1 天 / 3 天 / 7 天` 切分，GitHub Project `Cycle` 按 7 天滚动。
- **物理与硬件契约**：涉及传感器、飞控、运动控制、MCU/FPGA 或通信协议的代码与文档，必标清**坐标系、单位、时间戳基准与版本**；性能评估必报最坏延迟与丢样率，不只看均值；失效或人工接管后严禁自动抢权；对外发布与日志共享坚持隐私白名单。
- **总线分层**：
  - `skills/<member>/`：成员个人高频工具集与专长包（如 `skills/wanone/`），保持极简主干 + 按需 `references/`。
  - `skills/airlab/`：实验室公共总线，只收跨成员通用、经实测验证且带清晰边界的硬规矩。
- **晋升与毕业（Alumni）规约**：
  - **新建个人 Skill**：复制仓库 `template/SKILL.md.tmpl` 到 `skills/<github-handle>/SKILL.md`，目录名与 `name` 保持一致。
  - **晋升入总线**：某条排障/硬件/工程经验在实操中复用 ≥2 次，且附可复现边界或验证方式时，经周五复盘确认后合入 `skills/airlab/`（能写成仓库 Lint/CI 的优先落到目标仓，不堆 prose）。
  - **成员毕业冻结**：离组时在对应 `skills/<handle>/SKILL.md` frontmatter 标记 `metadata.status: alumni` 保留只读，高频共性硬规则抽入 `skills/airlab/`。

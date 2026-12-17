# orch-skills — Agent 接手→生产级 交付流水线技能套件

**让你的编码代理（OpenCode、Claude Code 等支持技能的代理）把任何项目从「接手」一路推到「生产级可交付」。**

源自我一次真实的项目接管：一条 orchestrator 提示词要求接手项目、 boils the ocean、以 $100M 质量标准推向 production-ready。跑完整个流程后，我把它拆解成了 6 个可复用技能。

## 技能列表

| 技能 | 用法 | 作用 |
|---|---|---|
| **orch**（主技能） | `orch [step] [zh]` | 全流程直调：brief → takeover → outclass（可选）→ ship → review，每步产出可编辑产物 |
| **orch-ask** | `orch-ask` | 运行前访谈：目标、步骤取舍、竞品、权限、环境、产物语言/详略 → `orch/00-brief.md` |
| **orch-takeover** | `orch-takeover` | 接手摸底：读 handoff → 亲自验证基线（构建/测试/环境）→ `orch/01-state.md` |
| **orch-outclass** | `orch-outclass` | 竞品超越：调研最优竞品 → 对比表 → match / exceed / keep-unique → `orch/02-competition.md` |
| **orch-ship** | `orch-ship` | 推向终点线：任务表 + 逐任务循环到质量线 + 事实清单子代理 + 真实环境验证 → `orch/03-tasks.md` |
| **orch-review** | `orch-review` | 审查闭环：委托 `code-review` 双轴审查 → 三桶分诊 → 根因修复 → 复测 → `orch/04-review.md` |

## 每步都有输出，且可随时微调

流水线的每一步都向项目的 `orch/` 目录落盘一个纯 Markdown 产物；**产物即接口**——你改完文件，它就是权威，后续步骤必须遵循，绝不静默覆盖：

```
orch/00-brief.md        # 配置：目标、终点线、启用的步骤、权限、语言/详略
orch/01-state.md        # 接手：已验证的状态评估
orch/02-competition.md  # 竞品：对比表 + 三条策略
orch/03-tasks.md        # 执行：活的任务表（状态/证据），随时重排、拆分、加验收标准
orch/04-review.md       # 收尾：发现/处置/证据，可重开任何发现
```

## 运行方式

| 命令 | 行为 |
|---|---|
| `orch` | 默认一口气跑完全流程，步间不停顿（仅在基线红灯或验证失败时停下） |
| `orch step` | 逐步暂停：每步完成后问「继续 / 先调产物 / 跳过」；任意时刻输入 `down`，剩余步骤一次性跑完，不再暂停 |
| `<任意命令> zh` | 所有回复均为中文，六个命令通用，如 `orch zh`、`orch-ship zh`（产物文件默认中文，brief 另有设定时以 brief 为准） |

单步直调任意技能（`orch-ask` / `orch-takeover` / `orch-outclass` / `orch-ship` / `orch-review`）；`orch-ask` 先行可自定义一切。

## 安装

```bash
git clone https://github.com/fishandsheep/orch-skills.git
cd orch-skills
./install.sh                    # 默认链接到 ~/.agents/links
./install.sh ~/.config/opencode/skills   # 或其他技能目录
```

六个技能以符号链接装入，`git pull` 后即自动更新。

## 设计要点

- **验证优先于声明**：接手先跑基线，文档声明必须可追溯到真实验证
- **子代理只吃事实清单**：已验证事实 + 精确路径 + 精确命令，杜绝编造
- **不为过测而弱化测试**：测试失败是对实现的反馈，不是噪音
- **审查走双轴**：复用 `code-review` 技能（标准轴 + 规格轴，并行子代理），本套件只管分诊、根因修复、复测
- **诚实的边界**：竞品有而你不做的，记为已知取舍并写明原因，不留静默空洞

## License

MIT

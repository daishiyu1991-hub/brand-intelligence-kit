# Brand Intelligence Kit — 使用指南

## 这是什么？

Brand Intelligence Kit 是一套 **AI 驱动的品牌用户智能框架**，运行在 [Claude Code](https://claude.ai/code) 上。

它帮你系统化地理解目标用户——不只是"谁买了你的产品"，而是"你的目标人群是怎样生活的"。

**核心理念：**
> 卖家关心"谁买了我的产品"；品牌关心"我的目标人群是怎样生活的"。

---

## 前提条件

| 工具 | 必需？ | 用途 |
|------|--------|------|
| [Claude Code](https://claude.ai/code) | 必需 | AI 执行引擎 |
| [Sorftime MCP](https://sorftime.com) | 推荐 | Amazon/TikTok 数据采集 |
| GitHub 账号 | 可选 | 克隆仓库 |

> 没有 Sorftime 也能用，只是数据采集部分需要手动提供数据。

---

## 安装（3 分钟）

### 方式一：命令行安装

**Mac / Linux / Git Bash：**
```bash
git clone https://github.com/daishiyu1991-hub/brand-intelligence-kit.git
cd brand-intelligence-kit
chmod +x install.sh
./install.sh
```

**Windows PowerShell：**
```powershell
git clone https://github.com/daishiyu1991-hub/brand-intelligence-kit.git
cd brand-intelligence-kit
.\install.ps1
```

### 方式二：手动安装

如果你不想用脚本，手动复制 4 个文件即可：

```
复制 skills/brand-intel-init/SKILL.md → ~/.claude/skills/brand-intel-init/SKILL.md
复制 skills/brand-intel/SKILL.md      → ~/.claude/skills/brand-intel/SKILL.md
复制 commands/brand-intel-init.md      → ~/.claude/commands/brand-intel-init.md
复制 commands/brand-intel.md           → ~/.claude/commands/brand-intel.md
```

### 验证安装

打开 Claude Code，输入 `/`，你应该能看到：
- `/brand-intel-init` — 初始化品牌智能框架
- `/brand-intel` — 执行持续用户洞察研究

---

## 快速开始

### Step 1：初始化你的品牌

在 Claude Code 中输入：
```
/brand-intel-init
```

AI 会引导你填写以下信息：

| 信息 | 说明 | 示例 |
|------|------|------|
| 品牌名 | 英文，用于创建目录 | `sunrise-home` |
| 品类 | 你的产品类别 | 厨房收纳 |
| 核心价值主张 | 一句话说清楚你卖什么价值 | "让小厨房也能整整齐齐" |
| 产品 ASIN | 你当前在售的产品 | B0XXXXXXXX |
| 目标人群 | 你觉得买你产品的是什么人 | "25-40岁注重生活品质的年轻女性" |
| 竞品 ASIN | 3-5 个主要竞品 | B0YYYYYYYY, B0ZZZZZZZZ |
| 标杆品牌 | 你欣赏的品牌（可选） | MUJI, Simplehuman |

填完后，AI 会自动创建以下目录结构：

```
brands/sunrise-home/
├── spec.md              ← 品牌锚点
├── rules.md             ← 执行规则
├── plan.md              ← 研究计划
├── checkpoint.md        ← 进度快照
├── memory-bank/
│   ├── persona.md       ← 用户画像（核心！）
│   ├── trends.md        ← 趋势追踪
│   ├── insights.md      ← 关键洞察
│   ├── vocabulary.md    ← 用户语言库
│   ├── progress.md      ← 活动记录
│   └── decisionLog.md   ← 决策日志
├── data/                ← 原始数据
└── outputs/             ← 报告产出
```

### Step 2：启动基线研究

```
/brand-intel
```

AI 会自动执行 Phase 0 基线研究（约 15-30 分钟）：

1. **Amazon 数据采集** — 拉取你和竞品的评论、关键词、流量词
2. **TikTok 数据采集** — 品类相关内容、达人、热门视频
3. **社媒/社区调研** — Reddit 讨论、Google 趋势
4. **交叉分析** — 生成用户画像 v1.0
5. **洞察提炼** — 识别 Top 3 关键发现
6. **输出报告** — 生成 HTML 基线报告

### Step 3：持续更新

基线完成后，定期执行 `/brand-intel` 即可：

| 频率 | AI 自动做什么 |
|------|-------------|
| **每周** | 拉新评论 + 关键词变化 → 更新趋势 |
| **每月** | 全维度扫描 + TikTok + 竞品 → 月报 |
| **每季度** | 画像校准 + 拓品机会 → 季度回顾 |

---

## 核心文件说明

### spec.md — 品牌锚点

定义"我们是谁、目标人群是谁、竞品是谁"。这个文件很少改动，是所有分析的出发点。

### rules.md — 执行规则

AI 每次执行时都会读这个文件，确保分析标准一致：
- 数据怎么采集
- 洞察怎么标注（信号强度、方向）
- 每条洞察必须附带 "So What"（意味着什么）

### memory-bank/persona.md — 用户画像（最重要）

这是**活文档**，持续更新，不会每次新建。包含六个维度：

| 维度 | 回答的问题 |
|------|-----------|
| **WHO** | 她是谁？人口特征、身份、消费层级 |
| **WHY** | 为什么买？动机、决策因素、替代选择 |
| **HOW** | 怎么用？场景、频率、搭配 |
| **FEEL** | 感受如何？惊喜点、失望点、情感词 |
| **LIFE** | 生活方式？日常、审美、价值观、信息渠道 |
| **CHANGE** | 在变化吗？新趋势、新需求、语言变化 |

### memory-bank/vocabulary.md — 用户语言库

记录用户描述产品时使用的真实语言。用途：
- 优化 Listing 标题和卖点
- 写更贴近用户的广告文案
- 发现用户新造的词或新表达

### memory-bank/insights.md — 关键洞察库

每条洞察包含：
- **发现内容**：具体是什么
- **信号强度**：强 / 中 / 弱
- **So What**：对产品/品牌意味着什么
- **状态**：待验证 → 已确认 → 已执行 / 已过时

---

## 使用技巧

### 1. 专项分析

除了常规更新，你可以让 AI 聚焦特定维度：

```
帮我深入分析竞品 B0XXXXXXXX 的用户评价
```
```
分析一下最近3个月关键词趋势的变化
```
```
对比我和竞品在"送礼"场景下的评论差异
```

### 2. 决策触发器

`rules.md` 中定义了自动触发机制。当 AI 发现这些信号时，会主动提醒你：

| 信号 | 建议动作 |
|------|---------|
| 某个痛点连续 3 周上升 | 评估是否需要改进产品 |
| 新使用场景出现 | 在 Listing 中增加场景描述 |
| 用户语言变化 | 更新关键词和广告文案 |
| 竞品新品被频繁提及 | 启动竞品专项分析 |

### 3. 跨会话恢复

每次新开 Claude Code 对话，AI 会自动读取 `checkpoint.md` 恢复上次进度，无需你手动说"上次做到哪了"。

### 4. 自定义数据目录

默认品牌目录在 `E:/amazon-workspace/brands/`。如果你想用其他路径，在执行 `/brand-intel-init` 时告诉 AI 即可。

---

## 架构原理

本框架参考 **Vibe Coding** 的执行架构，将同样的理念应用于品牌用户研究：

| Vibe Coding | Brand Intelligence | 作用 |
|-------------|-------------------|------|
| productContext.md | spec.md | 定义"做什么" |
| 全局规则 | rules.md | 定义"怎么做" |
| plan.md | plan.md | 当前执行计划 |
| progress.md | progress.md | 已完成记录 |
| checkpoint.md | checkpoint.md | 断点恢复 |
| 代码文件 | persona.md + insights.md | 核心产出 |

核心优势：
- **跨会话持续积累** — 不会因为开新对话就丢失之前的研究
- **AI 自主执行** — 读规则、读计划、采集数据、更新文档，无需你逐步指导
- **活文档而非报告** — 不断更新同一份画像，而不是每次生成新报告

---

## 常见问题

**Q：没有 Sorftime 能用吗？**
A：能用。数据采集部分需要你手动提供评论文本或数据文件，AI 依然可以做分析和画像更新。

**Q：可以同时追踪多个品牌吗？**
A：可以。每个品牌有独立的目录，执行 `/brand-intel` 时指定品牌名即可。

**Q：数据存在哪里？**
A：全部存在你本地的品牌目录下（`brands/{brand-name}/`），不会上传到任何地方。

**Q：如何与团队共享分析结果？**
A：`outputs/` 下的月报和季报是独立的 HTML 文件，可以直接发给团队成员查看。

---

## 反馈与贡献

如果你有改进建议或发现了问题，欢迎在 GitHub 上提 Issue：

https://github.com/daishiyu1991-hub/brand-intelligence-kit/issues

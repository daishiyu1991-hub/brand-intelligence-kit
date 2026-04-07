# Brand Intelligence Kit

AI 驱动的品牌用户智能框架 — 系统化采集、分析、积累目标人群洞察。

## 这是什么

一套让 AI 帮你持续追踪和理解目标用户的执行框架。不是做一次调研报告，而是建立一个**持续运转的用户认知系统**：

- **spec.md** — 品牌锚点（品牌定义、目标人群、竞品）
- **rules.md** — 执行规则（数据标准、分析标准、更新节奏）
- **plan.md** — 当前研究计划
- **memory-bank/** — 活文档（用户画像、趋势、洞察、用户语言库）

架构参考 Vibe Coding 的执行框架（spec + rules + plan + memory-bank），应用于品牌用户研究领域。

## 安装

### 前提条件
- [Claude Code](https://claude.ai/code) 已安装
- （可选）[Sorftime MCP](https://sorftime.com) — 用于 Amazon/TikTok 数据采集

### macOS / Linux / Git Bash
```bash
git clone <this-repo>
cd brand-intelligence-kit
chmod +x install.sh
./install.sh
```

### Windows PowerShell
```powershell
git clone <this-repo>
cd brand-intelligence-kit
.\install.ps1
```

## 使用

### 1. 初始化品牌
在 Claude Code 中输入：
```
/brand-intel-init
```
按提示填写品牌信息（品牌名、品类、ASIN、目标人群、竞品）。

### 2. 启动基线研究
```
/brand-intel
```
AI 会自动执行 Phase 0 基线研究：
- Amazon 评论分析（自己 + 竞品）
- 关键词研究
- TikTok 内容趋势
- 社媒/社区调研
- 输出完整用户画像 v1.0

### 3. 持续更新
```
/brand-intel
```
根据当前阶段自动执行：
| 频率 | 内容 |
|------|------|
| 每周 | 评论增量 + 关键词变化 |
| 每月 | 全维度扫描 + 月报 |
| 每季度 | 画像校准 + 拓品机会 |

## 文件结构

安装后会在 `~/.claude/` 下创建：
```
~/.claude/
├── skills/
│   ├── brand-intel-init/SKILL.md
│   └── brand-intel/SKILL.md
└── commands/
    ├── brand-intel-init.md
    └── brand-intel.md
```

执行 `/brand-intel-init` 后会创建品牌目录：
```
brands/{brand-name}/
├── spec.md              ← 品牌定义（锚点）
├── rules.md             ← 执行规则
├── plan.md              ← 研究计划
├── checkpoint.md        ← 进度快照
├── memory-bank/
│   ├── persona.md       ← 用户画像（核心活文档）
│   ├── trends.md        ← 趋势追踪
│   ├── insights.md      ← 关键洞察
│   ├── vocabulary.md    ← 用户语言库
│   ├── progress.md      ← 活动记录
│   └── decisionLog.md   ← 决策日志
├── data/                ← 原始数据
└── outputs/             ← 报告产出
```

## 核心理念

> 卖家关心：**谁买了我的产品**
> 品牌关心：**我的目标人群是怎样生活的**

这套框架帮你从"看评论"升级到"理解一类人"：
- **WHO** — 她是谁（人口特征、身份、消费层级）
- **WHY** — 为什么买（动机、决策因素、替代选择）
- **HOW** — 怎么用（场景、频率、搭配）
- **FEEL** — 感受如何（惊喜点、失望点、情感词）
- **LIFE** — 生活方式（日常、审美、价值观、信息渠道）
- **CHANGE** — 在变化吗（趋势、新需求、语言变化）

## License

MIT

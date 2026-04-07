---
name: brand-intel-init
description: Use when initializing a Brand Intelligence framework for a new brand or product line. Triggers when user wants to set up systematic customer research, build a customer knowledge base, or start tracking a target audience for a brand.
---

# Brand Intelligence Init

## Overview
为新品牌/产品线初始化「品牌用户智能」执行框架。自包含所有模板内容，无需外部依赖。引导用户填写品牌定义和目标人群，创建完整目录结构，启动 Phase 0 基线研究。

## When to Use
- 用户说"帮我建一个用户洞察体系" / "初始化品牌智能"
- 开始经营一个新品牌或新品类
- 想系统化地追踪目标人群

## 执行流程

```dot
digraph init_flow {
    rankdir=TB;
    "用户触发" -> "询问品牌信息";
    "询问品牌信息" -> "创建目录结构";
    "创建目录结构" -> "生成所有框架文件";
    "生成所有框架文件" -> "验证 ASIN（如有）";
    "验证 ASIN（如有）" -> "输出确认摘要";
}
```

## Step 1：收集品牌信息

用 AskUserQuestion 收集：
1. **品牌名**（英文，用于目录名）
2. **品类**
3. **核心价值主张**（一句话）
4. **产品 ASIN 清单**（当前在售）
5. **目标人群一句话画像**
6. **核心竞品 ASIN**（3-5 个）
7. **标杆品牌**（可选）

## Step 2：创建目录结构

基础目录（用户可自定义根路径，默认 `E:/amazon-workspace/brands/`）：

```
brands/{brand-name}/
├── spec.md
├── rules.md
├── plan.md
├── checkpoint.md
├── memory-bank/
│   ├── progress.md
│   ├── decisionLog.md
│   ├── persona.md
│   ├── trends.md
│   ├── insights.md
│   └── vocabulary.md
├── data/
│   ├── reviews/
│   ├── keywords/
│   ├── tiktok/
│   └── competitors/
└── outputs/
    ├── monthly-reports/
    └── quarterly-reviews/
```

## Step 3：生成框架文件

用 Write 工具创建以下每个文件，将 Step 1 收集的信息填入 `{{}}` 占位符。

### spec.md
```markdown
# Brand Intelligence Spec

## 品牌定义
- **品牌名**：{{BRAND_NAME}}
- **品类**：{{CATEGORY}}
- **核心价值主张**：{{VALUE_PROPOSITION}}
- **产品线**：
  - {{ASIN}} — {{产品名称}}

## 目标人群定义
- **一句话画像**："{{TARGET_PERSONA}}"
- **核心人口特征**：{{年龄段、性别、收入、地域}}
- **身份标签**：{{身份描述}}
- **核心场景**：{{使用场景}}
- **她们不是谁**：{{排除人群}}

## 竞品定义
- **直接竞品**：
  - {{COMPETITOR_ASIN}} — {{品牌/产品名}}
- **间接竞品/替代方案**：{{替代方式}}
- **标杆品牌**：{{参考品牌}}

## 研究目标
- **短期**：建立目标人群基线画像
- **中期**：发现拓品机会 & Listing 优化方向
- **长期**：建立品牌认知壁垒
```

### rules.md
```markdown
# Brand Intelligence Rules

## 执行原则
1. 每次新会话先读 spec.md → checkpoint.md → memory-bank/progress.md
2. 所有分析以 spec.md 中定义的目标人群为锚点
3. 数据不是越多越好，洞察必须可执行（附 So What）
4. 更新活文档（persona.md 等），不新建文件
5. 原始数据存 data/，分析结论写 memory-bank/

## 数据采集规则
1. 评论：自己产品 + Top 5 竞品，正面 + 负面都要
2. 关键词：核心词 + 长尾词 + 新兴词 三层追踪
3. TikTok：关注内容类型和传播逻辑
4. 社媒/社区：Reddit、Google Trends 等生活方式信号
5. 每次采集标注日期和样本量

## 分析标准
1. 每条洞察标注信号强度：强 / 中 / 弱
2. 趋势标注方向：上升 / 下降 / 稳定 / 新出现
3. 每个洞察附带 So What
4. 区分事实和推断，推断标注置信度

## 更新节奏
| 频率 | 动作 |
|------|------|
| 每周 | 评论增量 + 关键词变化 |
| 每月 | 全维度扫描 + 月报 |
| 每季度 | 深度回顾 + 画像校准 |

## 决策触发器
| 信号 | 触发动作 |
|------|---------|
| 痛点提及率连续 3 周上升 | 启动产品改进评估 |
| 新使用场景出现 | Listing 增加场景描述 |
| 用户语言变化 | 更新关键词策略 |
| 送礼占比上升 | 考虑包装升级 |
| 竞品新品被频繁提及 | 启动竞品分析 |
| 差评出现新共性问题 | 48h 内评估改进 |
```

### plan.md
```markdown
# 当前研究计划

## 阶段：Phase 0 — 基线建设
> 目标：建立目标人群的第一版完整画像

### 步骤
- [x] Step 1：确认 spec.md
- [ ] Step 2：Amazon 数据采集（评论 + 关键词 + 品类）
- [ ] Step 3：TikTok 数据采集（内容趋势 + 达人）
- [ ] Step 4：社媒/社区调研（Reddit + Google Trends）
- [ ] Step 5：交叉分析 → persona.md v1.0
- [ ] Step 6：Top 3 关键洞察 → insights.md
- [ ] Step 7：输出「人群基线报告」

### 完成标准
- persona.md 所有章节已填充
- insights.md 至少 3 条可执行洞察
- vocabulary.md 至少 20 个用户高频词汇
```

### checkpoint.md
```markdown
# Brand Intelligence Checkpoint

## 当前状态
- **阶段**：Phase 0 — 基线建设
- **当前步骤**：Step 2（待启动）
- **最后更新**：{{TODAY}}

## 已完成
- [x] Step 1：spec.md 已确认

## 下一步
1. 执行 /brand-intel 启动 Amazon 数据采集
```

### memory-bank/persona.md
```markdown
# 目标人群画像
> 最后更新：{{TODAY}} | 累计样本：0（待初始化）

## 1. 她是谁（WHO）
- **人口特征**：（待采集）
- **购买角色**：（待采集）
- **消费层级**：（待采集）

## 2. 为什么买（WHY）
- **核心动机**：（待采集）
- **决策因素排序**：（待采集）
- **替代选择**：（待采集）

## 3. 怎么用（HOW）
- **使用场景**：（待采集）
- **使用频率**：（待采集）
- **搭配习惯**：（待采集）

## 4. 感受如何（FEEL）
- **惊喜点**：（待采集）
- **失望点**：（待采集）
- **情感关键词**：（待采集）

## 5. 生活方式（LIFE）
- **日常场景**：（待采集）
- **信息渠道**：（待采集）
- **审美偏好**：（待采集）
- **价值观**：（待采集）
- **喜欢的品牌**：（待采集）

## 6. 变化追踪（CHANGE）
| 日期 | 发现 | 信号强度 | So What |
|------|------|---------|---------|
```

### memory-bank/trends.md
```markdown
# 趋势追踪日志
> 按时间线记录，不覆盖历史

## 格式：上升 | 下降 | 稳定 | 新出现 ｜ 信号：强/中/弱
```

### memory-bank/insights.md
```markdown
# 关键洞察库
> 状态：待验证 / 已确认 / 已过时 / 已执行
> 信号：强 / 中 / 弱

## 高优先级
（待首次研究）

## 中优先级
（待首次研究）

## 已执行/已过时
（历史记录）
```

### memory-bank/vocabulary.md
```markdown
# 用户语言库
> 记录用户描述产品/需求/感受的真实语言

## 产品描述词
| 用户用词 | 频率 | 语境 | 可用于 |
|---------|------|------|-------|

## 正面情感词
| 用户用词 | 频率 | 关联功能 |
|---------|------|---------|

## 负面情感词
| 用户用词 | 频率 | 关联问题 |
|---------|------|---------|

## 场景描述词
| 用户用词 | 频率 | 场景 |
|---------|------|------|

## 新兴词汇
| 用户用词 | 首次出现 | 趋势 |
|---------|---------|------|
```

### memory-bank/progress.md
```markdown
# 研究进度记录

| 日期 | 活动 | 产出 | 备注 |
|------|------|------|------|
| {{TODAY}} | 框架初始化 | 创建目录和文件 | Phase 0 启动 |
```

### memory-bank/decisionLog.md
```markdown
# 决策日志

| 日期 | 决策 | 依据 | 影响 |
|------|------|------|------|
```

## Step 4：验证 ASIN

如果用户提供了 ASIN，用 Sorftime `product_detail` 验证有效性，获取基本信息（产品名、价格、评分、月销量）补充到 spec.md。

## Step 5：输出确认

```
品牌智能框架已初始化：
- 品牌：{brand-name}
- 产品：{N} 个 ASIN
- 竞品：{N} 个 ASIN
- 目标人群：{一句话画像}
- 目录：{path}/brands/{brand-name}/

下一步：执行 /brand-intel 启动 Phase 0 基线研究
```

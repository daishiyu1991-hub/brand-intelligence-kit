---
name: brand-intel
description: Use when running ongoing brand intelligence research — weekly review updates, monthly full scans, quarterly persona calibration, or ad-hoc customer insight analysis for an existing brand. Triggers when user says "更新用户洞察", "跑一轮品牌分析", "用户画像更新", or references a brand directory under E:/amazon-workspace/brands/.
---

# Brand Intelligence — 持续研究执行

## Overview
对已初始化的品牌执行持续的用户洞察研究。读取品牌框架文件（spec → rules → checkpoint），按当前 plan 执行研究，更新 memory-bank 活文档。

**前置要求**：品牌目录必须已通过 `/brand-intel-init` 初始化。

## When to Use
- 用户说"更新用户洞察" / "跑品牌分析" / "用户画像更新"
- 定期研究节奏到了（每周/每月/每季度）
- 想针对某个维度做深度分析
- 需要竞品对比或趋势追踪

## 执行流程

```dot
digraph research_flow {
    rankdir=TB;
    "读取 spec.md + rules.md" -> "读取 checkpoint.md";
    "读取 checkpoint.md" -> "确定当前任务";
    "确定当前任务" -> "Phase 0?" [label="未完成基线"];
    "确定当前任务" -> "判断更新类型" [label="基线已完成"];
    "Phase 0?" -> "执行 plan.md 下一步";
    "判断更新类型" -> "每周增量";
    "判断更新类型" -> "每月全量";
    "判断更新类型" -> "每季度校准";
    "判断更新类型" -> "专项分析";
    "每周增量" -> "采集新评论 + 关键词变化";
    "每月全量" -> "全维度扫描 + 月报";
    "每季度校准" -> "深度画像校准 + 拓品机会";
    "专项分析" -> "聚焦用户指定维度";
    "执行 plan.md 下一步" -> "更新 memory-bank";
    "采集新评论 + 关键词变化" -> "更新 memory-bank";
    "全维度扫描 + 月报" -> "更新 memory-bank";
    "深度画像校准 + 拓品机会" -> "更新 memory-bank";
    "聚焦用户指定维度" -> "更新 memory-bank";
    "更新 memory-bank" -> "更新 checkpoint.md";
    "更新 checkpoint.md" -> "输出摘要给用户";
}
```

## Step 0：加载上下文

```
1. 询问品牌名或自动检测（如果只有一个品牌目录）
2. 品牌目录 = E:/amazon-workspace/brands/{brand-name}/
3. 读取：spec.md → rules.md → checkpoint.md → memory-bank/progress.md
4. 确定当前阶段和下一步动作
```

## Phase 0：基线研究（首次执行）

按 plan.md 中的步骤顺序执行：

### Step 2：Amazon 数据采集
- `product_reviews`：拉取自家 + 竞品评论（正面 + 负面各 100 条）
- `product_detail`：获取产品详情（价格、评分、销量）
- `competitor_product_keywords`：竞品关键词分布
- `product_traffic_terms`：自家产品流量词
- `keyword_extends`：品类延伸关键词
- 原始数据存入 `data/reviews/` 和 `data/keywords/`

### Step 3：TikTok 数据采集
- `tiktok_similar_product`：品类相关产品
- `tiktok_product_video`：热门带货视频
- `tiktok_author`：相关达人
- 数据存入 `data/tiktok/`

### Step 4：社媒/社区调研
- Web 搜索相关 Reddit 社区讨论
- Google Trends 品类搜索趋势
- 行业报告/消费趋势文章

### Step 5：交叉分析 → 输出 persona.md v1.0
对所有数据做四层拆解：
1. **需求分类**（功能/质量/体验/场景）
2. **情感强度**（必须有/有了加分/无感）
3. **竞品对比**（优势/短板/行业机会）
4. **用户画像**（WHO/WHY/HOW/FEEL/LIFE）

更新 `memory-bank/persona.md` 所有章节。

### Step 6：提炼洞察
从分析中识别 Top 3+ 关键洞察，写入 `memory-bank/insights.md`。
每条洞察必须有：发现内容 + 信号强度 + So What。

### Step 7：输出基线报告
生成 HTML 格式报告存入 `outputs/`，自动打开。

## 持续更新模式（Phase 0 完成后）

### 每周增量更新
```
1. 拉取自家 + 竞品最新评论
2. 对比上周关键词排名变化
3. 标注新出现的信号
4. 更新 persona.md「变化追踪」表
5. 更新 trends.md 追加本周发现
```

### 每月全量扫描
```
1. 执行每周增量的全部内容
2. TikTok 趋势扫描
3. 竞品动态分析
4. 更新 vocabulary.md（用户语言变化）
5. 输出月度报告 HTML → outputs/monthly-reports/
6. 检查决策触发器（见 rules.md）
```

### 每季度深度校准
```
1. 执行每月全量的全部内容
2. 重新校准 persona.md 全部章节
3. 评估人群画像是否需要调整
4. 分析拓品机会
5. 输出季度回顾 HTML → outputs/quarterly-reviews/
6. 更新 plan.md 下一季度研究重点
```

## 输出标准
- 每次更新后必须更新 `checkpoint.md` 和 `memory-bank/progress.md`
- 洞察标注信号强度（强/中/弱）和方向（上升/下降/稳定/新出现）
- 报告推送 Obsidian 知识库（按 CLAUDE.md 规则 7）
- HTML 报告自动弹出打开

## 常见误区
| 误区 | 正确做法 |
|------|---------|
| 只看自己评论 | 必须拉竞品评论做对比 |
| 数据堆砌不分析 | 每条数据必须附 So What |
| 每次新建报告 | 更新活文档，不新建 |
| 只看购后数据 | 结合社媒/搜索/TikTok 多渠道 |
| 分析完就忘了 | 检查决策触发器，该行动就行动 |

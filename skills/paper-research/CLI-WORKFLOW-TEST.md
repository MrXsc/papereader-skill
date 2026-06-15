# Paper Research Skill — CLI 工作流测试报告

> 测试日期: 2026-06-12
> 测试论文: **Attention Is All You Need** (arXiv: 1706.03762, Vaswani et al. 2017)
> 测试平台: Windows (OpenCode)
> 测试目的: 验证 `paper-research` skill 在 OpenCode 中的完整工作流

---

## 测试环境

| 项目 | 值 |
|------|-----|
| OS | Windows (PowerShell 5.1) |
| AI Agent | OpenCode (Sisyphus) |
| Skill 文件位置 | `~/.config/opencode/skills/paper-research/` |
| 论文笔记目录 | `~/papers/{domain}/` |
| 论文索引 | `~/papers/_index.md` |

## 前置准备

### 1. 安装 skill

从 GitHub 下载 `Hu1Lcode/myskills` 仓库中的 `paper-research` 目录到本地 skills 路径：

```bash
# 目标路径
~/.config/opencode/skills/paper-research/
# 包含文件:
#   SKILL.md        — skill 本体（YAML frontmatter + 工作流指令）
#   README.md       — 安装说明
#   papers/
#     _index.md     — 论文索引模板
```

### 2. 创建论文目录

```bash
# 创建论文笔记目录和领域子目录
mkdir -p ~/papers/{ai-ml,systems,security,theory}
# 复制索引模板
cp paper-research/papers/_index.md ~/papers/_index.md
```

## 测试流程

### Step 1: 获取元数据

**操作**: 提供 arXiv ID `1706.03762`，Agent 自动访问 arXiv 获取元数据。

**结果**: ✅ 成功

| 字段 | 内容 |
|---|---|
| 标题 | Attention Is All You Need |
| 作者 | Ashish Vaswani, Noam Shazeer, ... (8人) |
| 提交 | 2017-06-12 (v1) / 2023-08-02 (v7) |
| 分类 | cs.CL, cs.LG |
| 摘要 | 提出 Transformer，纯 Attention 架构 |

**文件创建**: `~/papers/ai-ml/2017-06-12-attention-is-all-you-need.md`
- 自动填写 YAML frontmatter (title, authors, arxiv_id, year, domain, tags)

**交互**: Agent 展示元数据后等待用户确认论文是否正确。

### Step 2: 问题解析

**操作**: 从摘要和引言中提取论文要解决的三个核心问题。

**结果**: ✅ 成功

解析出的问题框架：

1. **问题背景**: RNN/CNN 在序列建模中的串行瓶颈
2. **问题定义**: 需要一种可并行、能直接建模任意位置依赖的架构
3. **现有方案不足**:
   - RNN → 时序依赖无法并行，长距离梯度衰减
   - CNN → 需要 O(n/k) 层才能覆盖距离 k
   - Attention as add-on → 仅辅助，非主干

**交互**: Agent 展示问题分析后等待用户确认理解是否正确。

### Step 3: 创新点分析

**操作**: 识别并深度解析 4 个核心创新点。

**结果**: ✅ 成功（含深度扩展）

| # | 创新点 | 关键公式 | 解决的关键问题 |
|---|--------|---------|--------------|
| 1 | Scaled Dot-Product Attention | $\text{softmax}(QK^T/\sqrt{d_k})V$ | 计算效率，防止梯度消失 |
| 2 | Multi-Head Attention | $\text{Concat}(\text{head}_1, ..., \text{head}_h)W^O$ | 多子空间表示 |
| 3 | 纯 Attention 架构 | Encoder/Decoder 6 层堆叠 | 完全并行，O(1) 路径长度 |
| 4 | Positional Encoding | $\sin/\cos$ 不同频率 | 注入位置信息，支持外推 |

**深度扩展**（应要求细化后追加）:
- Attention 与 Additive 的对比表（复杂度/硬件适配/梯度流）
- $\sqrt{d_k}$ 缩放的数学推导（点积方差 = $d_k$）
- 多头计算量证明（$h \cdot (d_{model}/h) \cdot n^2 = d_{model} \cdot n^2$）
- FFN 解读为 key-value memory
- 残差连接 + LayerNorm 的梯度分析
- 正弦编码的线性变换性质（旋转矩阵 $T(k)$）
- 各层类型复杂度对比表

**交互**: Agent 展示创新点后询问是否需要深入某个创新点。

### Step 4: 提取图表

**操作**: 访问 arXiv HTML 版提取所有图片和表格。

**结果**: ✅ 成功

提取到的图表：

| 图表 | 类型 | 说明 |
|------|------|------|
| Figure 1 | 架构图 | Transformer 完整架构（Encoder + Decoder） |
| Figure 2 | 示意图 | Scaled Dot-Product Attention + Multi-Head Attention |
| Figure 3 | 可视化 | Layer 5 长距离依赖 attention 热图 |
| Figure 4 | 可视化 | 指代消解 attention 分布 |
| Figure 5 | 可视化 | 句法结构 attention 模式 |
| Table 1 | 对比表 | 各层类型复杂度 $O(n^2)$ vs $O(n)$ vs $O(kn)$ |
| Table 2 | 结果表 | EN-DE / EN-FR BLEU 得分及训练成本 |
| Table 3 | 消融表 | 头数/维度/层数/dropout 等详细消融 |
| Table 4 | 结果表 | 句法分析 WSJ F1 得分 |

**方法**: 使用 `webfetch` 获取 HTML，正则提取 `<figure>` + `<img>` + `<figcaption>`。

**已知限制**: 部分论文没有 arXiv HTML 版（只有 PDF），此时需提示用户手动查看。

### Step 5: 结果与批判

**操作**: 分析关键实验结果 + 5 维度批判性分析。

**结果**: ✅ 成功

核心数据：
- Transformer (big) EN-DE: **28.4 BLEU**（超越所有 ensemble，+2 BLEU）
- Transformer (big) EN-FR: **41.8 BLEU**（单模型 SOTA，$1/4$ 训练成本）
- Base 模型训练仅 **12 小时 / 8 GPU**

批判框架：

| 维度 | 结论 |
|------|------|
| 假设合理性 | ✅ 句子级别成立，长序列 $O(n^2)$ 有限制 |
| 方法严谨性 | ✅ 消融全面，但未与其他 attention 变体对比 |
| 结果泛化性 | ⚠️ 论文仅验证 NLP，后续证明可泛化到 CV/语音 |
| 遗漏面 | 未讨论旋转编码、head 冗余度、warmup 必要性 |
| 复现难度 | ✅ 开源，超参完整，但 8 GPU 成本不低 |

**交互**: 无额外确认，直接输出到笔记。

### Step 6: 关联与索引

**操作**: 查找关联论文并更新索引。

**结果**: ✅ 成功

关联论文：
- **前置**: Bahdanau Attention (2014), Seq2Seq LSTM (2014), ConvS2S (2017)
- **后续**: BERT (2019), GPT-3 (2020), ViT (2021), Whisper
- **同期**: ConvS2S, MoE

索引更新：`~/papers/_index.md` 已添加条目。

### Step 7: 附录翻译

**操作**: 将 Introduction / Method / Experiments & Conclusion 三部分翻译为中文。

**结果**: ✅ 成功

翻译规范遵循 skill 内置术语表：
- 首次出现双语标注（如"缩放定律（Scaling Laws）"）
- 专有名词不翻译（Transformer、Attention、FFN）
- 公式保留 LaTeX
- 图表保留原始编号

---

## 测试结论

### 工作流完整性

| 步骤 | 是否通过 | 备注 |
|------|---------|------|
| Step 1: 获取元数据 | ✅ | 需要用户确认论文 |
| Step 2: 问题解析 | ✅ | 结构清晰，3 层分析 |
| Step 3: 创新点分析 | ✅ | 支持深入追问细化 |
| Step 4: 提取图表 | ✅ | 依赖 arXiv HTML 可用性 |
| Step 5: 结果与批判 | ✅ | 5 维度批判框架有深度 |
| Step 6: 关联与索引 | ✅ | WikiLink 格式兼容 Obsidian |
| Step 7: 附录翻译 | ✅ | 术语表覆盖 4 个领域 |

### 最终产出

```
~/papers/
├── _index.md                                    ← 论文索引（已更新）
└── ai-ml/
    └── 2017-06-12-attention-is-all-you-need.md  ← 完整论文笔记（499 行）
```

笔记包含：YAML frontmatter → 一句话概括 → 问题解析 → 创新点深度分析 → 架构图 → 结果表 → 批判分析 → 关联论文 → 附录翻译。

### 改进建议

1. **目录自动创建**: Step 1 应自动创建 `~/papers/{domain}` 子目录
2. **图表降级策略**: 当 arXiv HTML 不可用时，应尝试 PDF 文本提取
3. **English triggers**: 补充英文触发词（"read this paper", "analyze paper"）
4. **`allowed_tools`**: frontmatter 应限制工具白名单
5. **并行模式**: 增加"全部跑完"模式跳过每步确认

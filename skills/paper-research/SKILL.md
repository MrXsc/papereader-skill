---
name: paper-research
description: Use when translating or summarizing frontier research papers from arXiv, conducting critical analysis of paper contributions, tracking paper relationships, or managing reading notes. Triggers: paper translation, paper summary, 论文翻译, 论文总结, arXiv论文, 阅读笔记, 前沿论文, critical analysis, 论文分析, 论文笔记.
---

# Paper Research Skill

面向 arXiv 前沿论文的结构化翻译-总结-分析-管理 Skill。输出以中文为主，术语保留英文。采用问题驱动（problem-driven）的论文解读方式。

## When to Use

- 用户提供 arXiv ID 或链接要求翻译/总结/分析论文
- 用户提到"论文"、"paper"、"arXiv"、"翻译"、"总结"、"阅读笔记"
- 用户要查阅已有论文笔记或查找关联论文
- 用户提到论文批判性分析或创新点解读

## When NOT to Use

- 用户只是简单查询论文信息（不需要完整流程）
- 用户要写论文而非读论文
- 非学术论文的翻译需求

## Core Workflow

### Workflow 1: 论文翻译与总结（分步执行）

```dot
digraph summarize_paper {
  "Step1: 获取元数据" -> "用户确认论文信息?" -> "Step2: 问题解析" -> "用户确认理解?" -> "Step3: 创新点分析" -> "Step4: 提取图表" -> "Step5: 结果与批判" -> "Step6: 关联与索引" -> "Step7: 附录翻译";
}
```

**默认分步执行，用户可跳步、深入、或说"全部跑完"一键执行。**

> **重要：所有步骤包含的内容必须写入笔记文件；附录翻译（Step 7）如用户已阅读论文原文可能不需要，但其它步骤默认执行。**

#### Step 1: 获取元数据

1. 从用户输入中提取 arXiv ID（如 `2401.12345` 或链接 `https://arxiv.org/abs/2401.12345`）
2. 使用 `webfetch` 访问 `https://arxiv.org/abs/{ID}` 获取标题、作者、摘要
3. 展示元数据，询问用户确认是否为正确论文
4. 确认后创建笔记文件：`~/papers/{domain}/{YYYY-MM-DD}-{slug}.md`

#### Step 2: 问题解析

1. 从摘要和引言中识别论文要解决的问题
2. 用中文解释：
   - **问题背景**：为什么重要？谁会关心？
   - **问题定义**：形式化或直观描述
   - **现有方案不足**：为什么之前的方法不够好？
3. 展示问题解析，询问用户是否理解正确、是否需要深入某个问题

#### Step 3: 创新点分析

1. 识别论文的每个核心创新点
2. 对每个创新点用中文解释：
   - **要解决的问题**：链接到 Step 2 的对应问题
   - **创新做法**：详细解释，术语保留英文
   - **关键洞察**：为什么这个做法能解决问题
3. 建立**创新点与问题的对应关系表**
4. 询问用户是否需要更深入某个创新点

#### Step 4: 提取图表

1. 使用 `webfetch` 访问 `https://arxiv.org/html/{ID}` 获取 HTML 版本
2. 从中提取关键图示：
   - 算法伪代码（Figure/Algorithm）
   - 架构图
   - 流程图
   - 方法对比图
3. 用 Markdown 图片语法嵌入笔记（`![描述](URL)`）
4. 用中文描述每个图的内容和作用
5. 如果 HTML 版本不可用，提示用户手动查看 PDF 并描述关键图表

#### Step 5: 结果与批判

1. 总结关键实验结果（支撑创新点声称的数据和结论）
2. 按以下维度进行批判性分析：

| 维度 | 引导问题 |
|------|---------|
| 假设合理性 | 核心假设是否现实？在什么条件下会失效？ |
| 方法论严谨性 | 实验设计是否有对照？消融是否充分？ |
| 结果泛化性 | 结论能否推广到其他场景？ |
| 遗漏面 | 没讨论但很重要的点是什么？ |
| 复现难度 | 是否开源？超参是否完整？数据可得性？ |

#### Step 6: 关联与索引

1. 读取 `~/papers/_index.md`，查找与当前论文相关的已有笔记
2. 在笔记中填写关联论文（前置工作、后续改进、同期竞争）
3. 更新 `~/papers/_index.md` 添加新条目
4. 如相关领域目录不存在，创建之

#### Step 7: 附录翻译

在笔记文件末尾添加附录，包含论文关键部分的中文翻译：

```
---

## 附录：论文原文翻译

### A.1 Introduction（引言）
[论文引言部分的中文翻译，重点阐述问题背景、现有方法的不足、本文贡献]

### A.2 Method（方法）
[论文算法/方法部分的中文翻译，包含核心公式、架构描述、实现细节]

### A.3 Experiments & Conclusion（实验与结论）
[实验设置、主要结果表格、消融实验、论文结论的中文翻译]
```

翻译要求：
- Introduction 要覆盖：问题背景、现有方法的三个局限性、本文核心思路
- Method 要覆盖：方法总览、核心模块细节（公式 + 架构）、训练策略
- Experiments 要覆盖：实验设置、主要结果表格、消融实验、论文结论
- 术语遵循本 skill 的翻译规范（首次出现双语，专有名词不翻译）
- 公式保留 LaTeX，图表保留原始编号
- 如无法获取完整 PDF（太大或受限），基于摘要、项目主页、可获取的信息综合重构

### Workflow 2: 查阅笔记

1. 用户说"我之前读过一篇关于xxx的论文"或类似意图
2. 搜索 `~/papers/_index.md` 中的关键词
3. 找到匹配笔记后读取并返回摘要
4. 如有多条匹配，列出供用户选择

### Workflow 3: 查找关联论文

1. 用户提供论文标识
2. 读取其笔记中的 `related_papers`
3. 在 `_index.md` 中搜索关联
4. 返回关联图（前置→当前→后续）

## Note Template

每篇论文生成一个 Markdown 文件，使用以下模板：

```markdown
---
title: "论文标题英文原文"
authors: [作者列表]
arxiv_id: "arXiv ID"
year: 发表年份
domain: ai-ml|systems|security|theory
date_read: YYYY-MM-DD
related_papers: []
tags: []
status: reading|completed
---

# [论文标题英文原文]

## 一句话概括
[中文，30字内：这篇论文解决了什么问题、给出了什么答案]

## 要解决的问题

### 问题背景
[这个问题为什么重要？谁会关心？]

### 问题的具体定义
[形式化或直观地描述问题]

### 为什么现有方案不够好？
[现有方法的瓶颈或缺陷]

## 核心创新点

### 创新 1：[名称]
**要解决的问题**：[链接到上面对应的问题]
**创新做法**：[详细解释，术语保留英文]
**关键洞察**：[为什么这个做法能解决问题？]

### 创新 2：[名称]
...

### 创新点与问题的对应关系
| 问题 | 对应创新点 | 解决机制 |
|------|-----------|---------|
| 问题1 | 创新1 | 通过xxx解决了xxx |

## 算法/方法描述图
[从论文中提取的关键图示]

## 关键结果
[支撑创新点声称的实验数据和结论]

## 局限性与批判性分析
[论文自述局限 + 独立批判]

## 关联论文
- 前置工作：[[xxx]]
- 后续改进：[[xxx]]
- 同期竞争：[[xxx]]

## 启发与想法
[对自身研究的应用启发]

---

## 附录：论文原文翻译

### A.1 Introduction（引言）
[论文引言的中文翻译]

### A.2 Method（方法）
[论文方法的中文翻译，含公式与架构描述]

### A.3 Experiments & Conclusion（实验与结论）
[实验与结论的中文翻译，含结果表格]
```

## 索引文件格式

`~/papers/_index.md` 格式：

```markdown
# 论文阅读索引

## AI/ML
- [[YYYY-MM-DD-slug]] | 标题 | 作者 年份 | relates_to: [[其他论文slug]]

## Systems
- ...

## Security
- ...

## Theory
- ...

## 按标签

### scaling
- [[YYYY-MM-DD-slug]] | 标题

### transformer
- ...
```

## 翻译规范

1. **术语保留英文**：Transformer、Attention、Gradient Descent、Zero-shot 等专有名词不翻译
2. **首次出现双语**：如"缩放定律（Scaling Laws）"、"微调（Fine-tuning）"
3. **领域术语对照**：使用下方术语表
4. **公式保留**：LaTeX 公式直接保留 `$...$` 或 `$$...$$`
5. **图表编号保留**：保留原始 Figure/Table 编号

## 术语表

### AI/ML

| 英文 | 中文 | 说明 |
|------|------|------|
| Transformer | Transformer | 不翻译 |
| Attention | Attention（注意力机制） | 首次双语 |
| Loss function | 损失函数 | 常规翻译 |
| Gradient descent | 梯度下降 | 常规翻译 |
| Fine-tuning | Fine-tuning（微调） | 首次双语 |
| Pre-training | 预训练 | 常规翻译 |
| Zero-shot | Zero-shot | 不翻译 |
| Few-shot | Few-shot | 不翻译 |
| In-context learning | In-context learning（上下文学习） | 首次双语 |
| Prompt | Prompt（提示词） | 首次双语 |
| Token | Token | 不翻译 |
| Embedding | Embedding（嵌入） | 首次双语 |
| Batch normalization | 批归一化 | 常规翻译 |
| Reinforcement learning | 强化学习 | 常规翻译 |
| Curriculum learning | 课程学习 | 常规翻译 |
| Knowledge distillation | 知识蒸馏 | 常规翻译 |
| Scaling laws | Scaling laws（缩放定律） | 首次双语 |
| Chain-of-thought | Chain-of-thought（思维链） | 首次双语 |
| Retrieval-augmented generation | 检索增强生成 | 常规翻译 |
| LoRA | LoRA（低秩适配） | 首次双语 |
| RLHF | RLHF（基于人类反馈的强化学习） | 首次双语 |

### Systems

| 英文 | 中文 | 说明 |
|------|------|------|
| Consensus | 共识 | 常规翻译 |
| Replication | 复制 | 常规翻译 |
| Sharding | Sharding（分片） | 首次双语 |
| Load balancing | 负载均衡 | 常规翻译 |
| Throughput | 吞吐量 | 常规翻译 |
| Latency | 延迟 | 常规翻译 |
| Fault tolerance | 容错 | 常规翻译 |
| Distributed system | 分布式系统 | 常规翻译 |
| Consistency | 一致性 | 常规翻译 |
| Availability | 可用性 | 常规翻译 |
| Partition tolerance | 分区容忍性 | 常规翻译 |
| Raft | Raft | 不翻译 |
| Paxos | Paxos | 不翻译 |
| MapReduce | MapReduce | 不翻译 |
| Morphosis | Morphosis | 不翻译 |

### Security/Cryptography

| 英文 | 中文 | 说明 |
|------|------|------|
| Zero-knowledge proof | 零知识证明 | 常规翻译 |
| Hash function | 哈希函数 | 常规翻译 |
| Encryption | 加密 | 常规翻译 |
| Side-channel attack | 侧信道攻击 | 常规翻译 |
| Differential privacy | 差分隐私 | 常规翻译 |
| Secure multi-party computation | 安全多方计算 | 常规翻译 |
| Homomorphic encryption | 同态加密 | 常规翻译 |
| Byzantine fault | 拜占庭故障 | 常规翻译 |
| Symmetric encryption | 对称加密 | 常规翻译 |
| Asymmetric encryption | 非对称加密 | 常规翻译 |
| Digital signature | 数字签名 | 常规翻译 |
| Man-in-the-middle attack | 中间人攻击 | 常规翻译 |

### Theory

| 英文 | 中文 | 说明 |
|------|------|------|
| Computational complexity | 计算复杂度 | 常规翻译 |
| Approximation ratio | 近似比 | 常规翻译 |
| NP-hard | NP-hard | 不翻译 |
| Polynomial time | 多项式时间 | 常规翻译 |
| Randomized algorithm | 随机化算法 | 常规翻译 |
| Approximation algorithm | 近似算法 | 常规翻译 |
| Online algorithm | 在线算法 | 常规翻译 |
| Sublinear algorithm | 亚线性算法 | 常规翻译 |
| Competitive ratio | 竞争比 | 常规翻译 |
| PTAS | PTAS（多项式时间近似方案） | 首次双语 |
| NP-complete | NP-complete | 不翻译 |
| Reduction | 归约 | 常规翻译 |

## 批判性分析框架

对每篇论文从以下维度分析：

| 维度 | 引导问题 |
|------|---------|
| 假设合理性 | 核心假设是否现实？在什么条件下会失效？ |
| 方法论严谨性 | 实验设计是否有对照？消融是否充分？ |
| 结果泛化性 | 结论能否推广到其他场景？ |
| 遗漏面 | 没讨论但很重要的点是什么？ |
| 复现难度 | 是否开源？超参是否完整？数据可得性？ |

## Common Mistakes

- **翻译所有术语**：应该保留英文专有名词，首次出现时双语标注
- **只描述方法不解释问题**：应以问题为导向，先说问题再说方法
- **跳过批判性分析**：每篇论文都必须有独立批判，不能只复述论文自述局限
- **一次性跑完全部步骤**：默认应该分步执行，每步等待用户确认
- **忽略图表**：算法描述图、架构图应从 HTML 版本提取，用中文说明其含义
- **不更新索引**：每篇新论文笔记完成后必须更新 `_index.md`
- **忽略附录翻译**：笔记末尾必须添加 Appendix 附录，包含 Introduction、Method、Experiments & Conclusion 的中文翻译
- **目录选错**：论文应归入 ai-ml/systems/security/theory 对应目录
# papereader-skill

> arXiv 前沿论文的结构化阅读、翻译、批判分析与笔记管理 skill — 适用于 OpenCode

基于 [Hu1Lcode/myskills](https://github.com/Hu1Lcode/myskills) 中的 `paper-research` skill，经实测验证并包含完整示例笔记。

## 项目结构

```
papereader-skill/
├── README.md                          # 本文件
├── CLI-WORKFLOW-TEST.md               # CLI 工作流测试报告
└── skills/
    └── paper-research/
        ├── SKILL.md                   # skill 本体（YAML frontmatter + 工作流指令）
        ├── README.md                  # skill 安装说明
        └── papers/
            ├── _index.md              # 论文索引模板（已更新）
            └── ai-ml/
                └── 2017-06-12-attention-is-all-you-need.md
                                      # 实测生成的完整论文笔记（499行）
```

## Skill 功能

7 步交互式工作流：

1. **获取元数据** — 通过 arXiv ID 提取标题、作者、摘要
2. **问题解析** — 拆解问题背景 → 问题定义 → 现有方案不足
3. **创新点分析** — 识别创新点 + 深度扩展 + 追问细化
4. **提取图表** — 从 arXiv HTML 版自动提取图表嵌入笔记
5. **结果与批判** — 关键数据 + 5 维度批判性分析框架
6. **关联与索引** — 查找前置/后续/同期论文，更新索引
7. **附录翻译** — Introduction / Method / Experiments 三段式中译

## 安装

```bash
# 复制到 OpenCode skills 目录
cp -r skills/paper-research ~/.config/opencode/skills/paper-research

# 创建论文笔记目录
mkdir -p ~/papers/{ai-ml,systems,security,theory}

# 复制索引模板
cp skills/paper-research/papers/_index.md ~/papers/_index.md
```

## 使用

在聊天中直接提供 arXiv ID 或链接：

```
https://arxiv.org/abs/1706.03762
2401.12345
"帮我读这篇论文：https://arxiv.org/abs/2306.07915"
```

Skill 自动触发分步执行，每步等待用户确认。

## 实测验证

已用 **Attention Is All You Need**（NeurIPS 2017，引用 10 万+）完整测试 7 步流程。

测试报告详见 [`CLI-WORKFLOW-TEST.md`](./CLI-WORKFLOW-TEST.md)。

生成示例笔记：`skills/paper-research/papers/ai-ml/2017-06-12-attention-is-all-you-need.md`（499 行，含架构图、结果表、批判分析、关联索引、附录翻译）。

## 许可

MIT

# MasterSkill

> OpenCode 多技能集合 — 收录高质量 AI agent skills，即装即用。

## 收录 Skills

| Skill | 说明 | 目录 |
|-------|------|------|
| **paper-research** 📄 | arXiv 前沿论文的结构化阅读、翻译、批判分析与笔记管理 | `skills/paper-research/` |
| **public-appearance-tracker** 🎤 | 追踪指定人物的公开登台（产品发布会、主题演讲等），三层漏斗验证 | `skills/public-appearance-tracker/` |

## 安装

将需要的 skill 复制到 OpenCode skills 目录：

```bash
# 安装 paper-research
cp -r skills/paper-research ~/.config/opencode/skills/paper-research
mkdir -p ~/papers/{ai-ml,systems,security,theory}
cp skills/paper-research/papers/_index.md ~/papers/_index.md

# 安装 public-appearance-tracker
cp -r skills/public-appearance-tracker ~/.config/opencode/skills/public-appearance-tracker
```

## 项目结构

```
MasterSkill/
├── README.md
├── LICENSE
└── skills/
    ├── paper-research/
    │   ├── SKILL.md
    │   ├── README.md
    │   ├── CLI-WORKFLOW-TEST.md    # 实测验证报告
    │   └── papers/
    │       ├── _index.md
    │       └── ai-ml/
    │           └── 2017-06-12-attention-is-all-you-need.md
    └── public-appearance-tracker/
        ├── SKILL.md
        ├── lei-jun-report.md
        └── tim-cook-report.md
```

## 许可

MIT

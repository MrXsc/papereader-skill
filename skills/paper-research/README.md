# paper-research skill

arXiv 前沿论文的翻译、总结、批判性分析和笔记管理 skill。

## 安装

### 1. 复制 skill 文件

```bash
# Linux/Mac
cp -r paper-research ~/.agents/skills/paper-research

# Windows PowerShell
Copy-Item -LiteralPath "paper-research" -Destination "$env:USERPROFILE\.agents\skills\paper-research" -Recurse
```

### 2. 创建笔记目录

```bash
# Linux/Mac
mkdir -p ~/papers/{ai-ml,systems,security,theory}

# Windows PowerShell
New-Item -ItemType Directory -Path "~\papers\ai-ml" -Force
New-Item -ItemType Directory -Path "~\papers\systems" -Force
New-Item -ItemType Directory -Path "~\papers\security" -Force
New-Item -ItemType Directory -Path "~\papers\theory" -Force
```

### 3. 放入索引文件

将 `papers/_index.md` 复制到 `~/papers/_index.md`。

### 完成

在聊天中输入 arXiv 论文 ID 或链接（如 `https://arxiv.org/abs/2606.04527`），skill 会自动触发。

## 结构

```
paper-research/
  SKILL.md                    # skill 本体
  README.md                   # 本文件
  papers/
    _index.md                 # 论文索引模板
    ai-ml/                    # AI/ML 领域
    systems/                  # 系统领域
    security/                 # 安全领域
    theory/                   # 理论领域
```

## 使用

skill 提供 6 步交互式工作流：
1. 获取元数据
2. 问题解析
3. 创新点分析
4. 提取图表
5. 结果与批判
6. 关联与索引 + 附录翻译

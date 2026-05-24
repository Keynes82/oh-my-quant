# Oh My Quant

> 量化投研自动化框架 — 从因子挖掘到实盘交易的全生命周期管理

## 这是什么

Oh My Quant 是专为量化私募基金设计的 AI 驱动投研自动化框架。它将 `Oh My Hermes` 的 CTO Loop 思想映射到量化投资领域：

- **CIO Agent** 统筹投研流程
- **Research Agent** 挖掘因子、跑回测
- **Risk Agent** 过拟合检验、风险暴露检查
- **Trading Agent** 交易执行监控
- **Data Agent** 数据质量保障

## 核心 Workflow

```
因子立项 → 因子开发 → 回测验证 → 过拟合检验 → 风控审查 → CIO审批 → 模拟盘 → 实盘 → 归因迭代
```

## 与 Oh My Hermes 的映射

| Oh My Hermes | Oh My Quant | 说明 |
|-------------|-------------|------|
| CTO Loop | **CIO Loop** | 投研流程自动化 |
| PM Agent | **PM Agent** | 因子待办管理 |
| Dev Agent | **Research Agent** | 因子研发 |
| QA Agent | **Risk Agent** | 风控审查 |
| Ops Agent | **Trading Agent** | 交易执行 |
| Security Agent | **Data Agent** | 数据质量 |
| Idea-to-Deploy | **Factor-to-Live** | 因子到实盘 |

## 安装

```bash
curl -fsSL https://raw.githubusercontent.com/Keynes82/oh-my-quant/main/install.sh | bash
```

## 快速开始

```bash
# 1. 安装框架
bash install.sh

# 2. 初始化量化项目
cd your-quant-project
bash scripts/bootstrap-quant.sh

# 3. 启动 CIO Loop
hermes: "set up the CIO loop for [owner/repo]"
```

## 目录结构

```
oh-my-quant/
├── skills/          # 量化专用 skills
├── workflows/       # 投研 workflows
├── agents/          # AI Agent 定义
├── scripts/         # 安装和初始化脚本
└── docs/            # 文档
```

## 依赖

- [Hermes Agent](https://github.com/NousResearch/hermes-agent)
- Python 3.12+
- GitHub CLI (`gh`)

## License

MIT

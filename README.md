# 个人现代数学知识系统（项目种子 v1.0）

这个仓库把长期对话固化为可移植、可版本化、可编译的知识工程。

## 核心原则

- 认知逻辑优先：先目标结论、旧工具失败，再按需引入概念；证明阶段恢复严格数学逻辑。
- 结果中心：地标由可获得的能力、定理、构造或转换命名，不由概念词条命名。
- S-N-R 三轨：N（连续叙事）、S（高密度无跳步公式流）、R（最小主动重建）。
- 有广泛经验的初学者：高级术语默认从局部零基础建立，但利用已有微积分、线代、控制经验作支点。
- 后台完整，前台简洁：YAML/规范保存全部字段；正文只展示地标图、连续叙事、完整公式链。
- 应用只作视图：控制、规划、机器人、RL、可微仿真用于迁移检验，不支配数学内核。

## 快速开始

```bash
./scripts/build.sh
```

Windows PowerShell：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1
```

同一 `modules/A1.tex` 通过 `views/` 中的轻量入口生成四种界面：`A1_v0.6.1_N.pdf`（阅读讲义）、`A1_v0.6.1_S.pdf`（抄写本）、`A1_v0.6.1_R.pdf`（重建页）和 `A1_v0.6.1_all.pdf`（合并版）。稳定交付物位于 `output/pdf/`；v0.3、v0.4 仅作为被否决的历史审计材料保留，v0.5 是内容基准候选，v0.6 是正式冻结前的结构候选。

A2 使用同一公共排版层和独立视图入口。构建用户评审候选版：

```bash
./scripts/build_A2.sh
```

Windows PowerShell：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build_A2.ps1
```

该命令生成 `A2_N.pdf`、`A2_S.pdf`、`A2_R.pdf` 与 `A2_all.pdf`，均位于 `output/pdf/`。

## 每次代理任务的读取顺序

1. `AGENTS.md`
2. `context/CURRENT_STATE.md`
3. `PROJECT_CHARTER.md`
4. `STYLE_GUIDE.md`
5. `ROADMAP.yaml`
6. 当前模块源码与 `CHANGELOG.md`

## 推荐工作流

- ChatGPT Project：保存本对话、项目指令和冻结文件。
- ChatGPT Work：执行较长的研究、重写、审计或交付任务。
- Codex：维护本仓库、编辑 LaTeX、编译、检查、提交版本。
- Git：唯一可靠的版本历史；聊天记录不是权威正文。

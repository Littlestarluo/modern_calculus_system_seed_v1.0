# Codex 任务模板

读取仓库根目录的 AGENTS.md 后执行。

任务：完成 ROADMAP 中指定的一个最小地标任务；编辑 LaTeX 源码、编译并验证。

必须：
1. 先写/确认验收标准。
2. 使用 TikZ 矢量图，不得字符画。
3. 运行 `./scripts/build.sh`；修复编译错误与 overfull/underfull 警告中的实质问题。
4. 检查术语首次出现、量词、定义条件、反例、符号声明。
5. 自修订一轮。
6. 更新 ROADMAP.yaml 与 CHANGELOG.md。
7. 输出变更摘要与仍需用户决策的问题。

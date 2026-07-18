# A1 v0.6.1 黄金样例

本目录是 A1 正式冻结后的不可变快照，用于后续地标的结构比较，不作为可继续编辑的工作副本。

## 内容

- `A1_MODULE.tex`：N/S/R 共用正文快照。
- `A1_N.tex`、`A1_S.tex`、`A1_R.tex`、`A1_all.tex`：四个独立入口。
- `A1_main.tex`、`preamble_A1.tex`、`landmark_A1.tex`：可复现构建所需的主文件、排版和地标快照。
- `A1_v0.6.1_*.pdf`：四份冻结输出。
- `A1_DECISIONS.md`：不能被后续 Goal 改写的内容、认知和视觉决策。
- `A1_AUDIT.md`：冻结前审计记录。

## 复现

从仓库根目录运行：

```powershell
latexmk -cd -xelatex -interaction=nonstopmode -halt-on-error golden/A1/A1_N.tex
latexmk -cd -xelatex -interaction=nonstopmode -halt-on-error golden/A1/A1_S.tex
latexmk -cd -xelatex -interaction=nonstopmode -halt-on-error golden/A1/A1_R.tex
latexmk -cd -xelatex -interaction=nonstopmode -halt-on-error golden/A1/A1_all.tex
```

哈希记录见 `SHA256SUMS.txt`。任何哈希变化都意味着黄金样例被改动，必须停止当前 Goal 并报告。

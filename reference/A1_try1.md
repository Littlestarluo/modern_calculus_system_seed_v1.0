# 模块 A1-v0.2

## 从逐方向斜率到统一一阶模型

### 地标

```text
┌──────────┬───────────┬──────────┐
│   (D)    │   + lin   │  + unif  │
│ ∀v D_vF │ ∃A: D_v=Av│ ΔF=Ah+o │
├──────────┴───────────┴──────────┤
│       (D)  ⇐  (G)  ⇐  (F)       │
│   ∀v lim_t    ∃A∀v     ∃A lim_h  │
├──────────┬───────────┬──────────┤
│  h∈X     │ A∈𝓛(X,Y) │ DF / df   │
└──────────┴───────────┴──────────┘
          ∀v lim_{t→0}  ≠  lim_{h→0}
```

其中

[
\Delta F:=F(x+h)-F(x),\qquad
\mathcal L(X,Y):={X\to Y\text{ 的连续线性映射}}.
]

本节最终要建立的不是一个新的求导公式，而是三种强度不同的一阶信息：

[
\begin{aligned}
(D);&:\quad \text{每个固定方向分别存在斜率};\
(G);&:\quad \text{这些斜率能由同一个线性映射表示};\
(F);&:\quad \text{该线性映射能统一近似所有小扰动}.
\end{aligned}
]

真正意义上的局部一阶模型是 ((F))。

---

## 1. 从一维导数中重新发现“一阶模型”

一元导数通常写作

[
f'(x)=\lim_{h\to0}\frac{f(x+h)-f(x)}{h},
]

但这个极限最重要的等价表达是

[
f(x+h)-f(x)=f'(x)h+o(|h|),
]

即

[
\boxed{f(x+h)=f(x)+f'(x)h+o(|h|).}
]

这里

[
r(h)=o(|h|)
\quad\Longleftrightarrow\quad
\lim_{h\to0}\frac{|r(h)|}{|h|}=0.
]

因此导数并不只是“某一点的斜率”，它实际上给出了一个局部线性模型：

[
h\longmapsto f'(x)h.
]

以

[
f(x)=x^2
]

为例，

[
\begin{aligned}
f(x+h)-f(x)
&=(x+h)^2-x^2\
&=2xh+h^2\
&=\underbrace{2xh}*{\text{关于 }h\text{ 的线性项}}
+\underbrace{h^2}*{o(|h|)}.
\end{aligned}
]

因为

[
\frac{|h^2|}{|h|}=|h|\longrightarrow0,
]

所以

[
Df(x)[h]=2xh.
]

在一维中，每个线性映射 (\mathbb R\to\mathbb R) 都是“乘以一个数”，因此我们习惯把映射

[
h\mapsto f'(x)h
]

压缩成数字 (f'(x))。到了多维或无限维空间，导数不再能被一个数字完整表示，必须恢复成“线性映射”本身。

---

## 2. 三种候选的一阶性质

设 (X,Y) 为赋范线性空间，(F:X\supset U\to Y)，固定 (x\in U)。暂不使用标准术语，只比较下列三个性质。

[
\tag{D}
\forall v\in X,\qquad
D_vF(x):=
\lim_{t\to0}
\frac{F(x+tv)-F(x)}{t}
\quad\text{存在};
]

[
\tag{G}
\exists A\in\mathcal L(X,Y),\quad
\forall v\in X,\qquad
D_vF(x)=Av;
]

[
\tag{F}
\exists A\in\mathcal L(X,Y),\qquad
\lim_{h\to0}
\frac{|F(x+h)-F(x)-Ah|_Y}{|h|_X}=0.
]

三者逐步增强：

[
(F)\Longrightarrow(G)\Longrightarrow(D).
]

((D)) 只沿每条固定直线 (x+tv) 分别观察；((G)) 要求所有方向斜率能够拼成同一个线性映射；((F)) 则要求这个线性映射对所有趋近方式都提供统一的一阶近似。下面两个反例分别破坏两个逆命题。

---

## 3. 第一次失败：各方向都有斜率，但不能拼成线性模型

定义

[
f(x,y):=
\begin{cases}
\dfrac{x^3}{x^2+y^2},&(x,y)\neq(0,0),[2mm]
0,&(x,y)=(0,0).
\end{cases}
]

先确认该函数在原点连续：

[
|f(x,y)|
=\frac{|x|^3}{x^2+y^2}
\le \frac{|x|(x^2+y^2)}{x^2+y^2}
=|x|
\le\sqrt{x^2+y^2},
]

故

[
(x,y)\to(0,0)\quad\Longrightarrow\quad f(x,y)\to0.
]

对任意非零方向 (v=(a,b))，沿直线 ((x,y)=t(a,b)) 有

[
\begin{aligned}
f(ta,tb)
&=\frac{t^3a^3}{t^2a^2+t^2b^2}
=t\frac{a^3}{a^2+b^2},\
D_vf(0)
&=\lim_{t\to0}\frac{f(tv)-f(0)}{t}
=\frac{a^3}{a^2+b^2}.
\end{aligned}
]

因此每个方向导数都存在，函数满足 ((D))。但令

[
e_1=(1,0),\qquad e_2=(0,1),
]

则

[
D_{e_1}f(0)=1,\qquad
D_{e_2}f(0)=0,\qquad
D_{e_1+e_2}f(0)=\frac12.
]

若存在一个线性映射 (A:\mathbb R^2\to\mathbb R) 统一表示这些方向导数，则必须有

[
A(e_1+e_2)=Ae_1+Ae_2,
]

即

[
D_{e_1+e_2}f(0)
=D_{e_1}f(0)+D_{e_2}f(0)=1,
]

与实际结果 (1/2) 矛盾。因此

[
\boxed{(D)\centernot\Longrightarrow(G).}
]

这说明“每个方向上都有斜率”仍然只是一组彼此分离的一维数据。真正的一阶模型必须具有线性叠加结构：

[
A(\alpha v+\beta w)=\alpha Av+\beta Aw.
]

否则不同方向的局部信息不能被视为同一个整体线性近似。

---

## 4. 第二次失败：方向斜率能拼成线性映射，但仍不能统一近似

定义

[
g(x,y):=
\begin{cases}
\dfrac{x^4y}{x^6+y^2},&(x,y)\neq(0,0),[2mm]
0,&(x,y)=(0,0).
\end{cases}
]

先证明其在原点连续。由

[
2|x^3y|\le x^6+y^2
]

可得

[
|g(x,y)|
=|x|\frac{|x^3y|}{x^6+y^2}
\le\frac{|x|}{2}
\le\frac12\sqrt{x^2+y^2},
]

故

[
g(x,y)\longrightarrow0
\qquad((x,y)\to0).
]

现在固定方向 (v=(a,b))。若 (b\neq0)，则

[
\begin{aligned}
\frac{g(ta,tb)-g(0)}{t}
&=\frac{t^5a^4b}{t(t^6a^6+t^2b^2)}\
&=\frac{t^2a^4b}{t^4a^6+b^2}
\longrightarrow0.
\end{aligned}
]

若 (b=0)，则

[
g(ta,0)=0
\quad\Longrightarrow\quad
D_vg(0)=0.
]

因此

[
D_vg(0)=0\qquad\forall v\in\mathbb R^2.
]

所有方向导数不仅存在，而且由同一个线性映射

[
A:\mathbb R^2\to\mathbb R,\qquad Av=0
]

统一表示，所以 (g) 满足 ((G))。

然而，沿弯曲路径

[
h_x=(x,x^3)
]

趋近原点时，

[
g(x,x^3)
=\frac{x^4x^3}{x^6+x^6}
=\frac{x}{2},
]

且

[
|h_x|_2
=\sqrt{x^2+x^6}
=|x|\sqrt{1+x^4}.
]

由于候选线性模型为 (A=0)，其相对误差满足

[
\begin{aligned}
\frac{|g(h_x)-g(0)-Ah_x|}{|h_x|_2}
&=\frac{|x|/2}{|x|\sqrt{1+x^4}}\
&=\frac{1}{2\sqrt{1+x^4}}
\longrightarrow\frac12\neq0.
\end{aligned}
]

因此

[
\boxed{(G)\centernot\Longrightarrow(F).}
]

这个反例中的每一条固定直线都给出零斜率，但当趋近方向随位置变化时，函数仍然保留与 (|h|) 同阶的变化。逐方向极限只检查

[
h=tv,\qquad v\text{ 固定},\quad t\to0,
]

而统一一阶近似必须控制所有

[
h\to0,
]

包括方向随 (h) 一起变化的直线序列和弯曲路径。

这里真正不同的是量词结构：

[
\forall v\in X,\quad
\lim_{t\to0}Q(t,v)=0
]

并不推出

[
\lim_{h\to0}Q(h)=0.
]

更形象地写：

[
\boxed{\forall v;\lim_{t\to0}\neq\lim_{h\to0}.}
]

前者是“逐方向成立”，后者是“统一成立”。

---

## 5. 现在赋予标准名称

必要性链已经建立，现在再为三个性质命名。

[
\tag{D}
\forall v,\quad D_vF(x)\text{ 存在}
]

称为**所有方向导数存在**。

若存在 (A\in\mathcal L(X,Y))，使得

[
\forall v\in X,\qquad D_vF(x)=Av,
]

则称 (F) 在 (x) 处 **Gâteaux 可微**，记作

[
D_GF(x)=A.
]

若存在 (A\in\mathcal L(X,Y))，使得

[
\lim_{h\to0}
\frac{|F(x+h)-F(x)-Ah|_Y}{|h|_X}=0,
]

则称 (F) 在 (x) 处 **Fréchet 可微**，记作

[
DF(x)=A.
]

等价地，存在余项 (r(h)\in Y)，满足

[
F(x+h)=F(x)+DF(x)[h]+r(h),
]

且

[
\frac{|r(h)|_Y}{|h|_X}\longrightarrow0.
]

通常压缩为

[
\boxed{F(x+h)=F(x)+DF(x)[h]+o(|h|_X).}
]

本项目采用 (D_GF(x)\in\mathcal L(X,Y))，即要求 Gâteaux 导数为连续线性映射。部分文献只要求其线性，甚至只把各方向极限称为 Gâteaux 导数；阅读论文时需要先检查作者采用的定义。

---

## 6. 为什么要求 (A) 线性且连续

线性来自“一阶叠加”的要求。若 (h_1,h_2) 是两个微小扰动，则它们的一阶联合效应应满足

[
A(h_1+h_2)=Ah_1+Ah_2,
]

而缩放扰动应满足

[
A(\lambda h)=\lambda Ah.
]

连续性则保证线性预测不会在小扰动下突然失控。对连续线性映射 (A:X\to Y)，存在有限算子范数

[
|A|
:=\sup_{|h|_X\le1}|Ah|_Y<\infty,
]

并且

[
|Ah|_Y\le|A|,|h|_X.
]

所以线性项本身确实是 (O(|h|)) 量级，而余项是 (o(|h|)) 量级：

[
\underbrace{Ah}*{O(|h|)}
+
\underbrace{r(h)}*{o(|h|)}.
]

在有限维空间中，每个线性映射自动连续；在无限维空间中，线性不再自动推出连续，因此必须明确保留这一条件。

---

## 7. ((F)\Rightarrow(G)\Rightarrow(D))

第二个蕴含由定义立即成立：

[
(G)\Longrightarrow(D).
]

现在证明

[
(F)\Longrightarrow(G).
]

设

[
F(x+h)=F(x)+Ah+r(h),
\qquad
\frac{|r(h)|_Y}{|h|_X}\to0.
]

固定 (v\in X)，令 (h=tv)，则

[
F(x+tv)-F(x)=tAv+r(tv),
]

从而

[
\frac{F(x+tv)-F(x)}{t}
=Av+\frac{r(tv)}{t}.
]

又因为

[
\left|\frac{r(tv)}{t}\right|_Y
=\frac{|r(tv)|_Y}{|t|}
=\frac{|r(tv)|_Y}{|tv|_X},|v|_X
\longrightarrow0,
]

故

[
D_vF(x)
=\lim_{t\to0}\frac{F(x+tv)-F(x)}{t}
=Av.
]

因此

[
\boxed{(F)\Longrightarrow(G)\Longrightarrow(D),}
]

而两个反例已证明逆向一般不成立：

[
\boxed{(D)\centernot\Longrightarrow(G),\qquad
(G)\centernot\Longrightarrow(F).}
]

---

## 8. 真正的一阶模型为什么唯一

若 (A,B\in\mathcal L(X,Y)) 都满足 ((F))，则存在 (r_A,r_B) 使

[
F(x+h)=F(x)+Ah+r_A(h),
]

[
F(x+h)=F(x)+Bh+r_B(h),
]

且

[
\frac{|r_A(h)|}{|h|}\to0,
\qquad
\frac{|r_B(h)|}{|h|}\to0.
]

两式相减：

[
(A-B)h=r_B(h)-r_A(h)=o(|h|).
]

固定任意 (v\neq0)，令 (h=tv)，则

[
\frac{|(A-B)(tv)|}{|tv|}
=\frac{|t|,|(A-B)v|}{|t|,|v|}
=\frac{|(A-B)v|}{|v|}
\longrightarrow0.
]

左端与 (t) 无关，故只能有

[
|(A-B)v|=0.
]

对所有 (v\in X) 成立，因此

[
A=B.
]

所以 Fréchet 导数是唯一的：

[
\boxed{\exists A\text{ 满足 }(F)\quad\Longrightarrow\quad\exists!A.}
]

---

## 9. 真正的一阶模型自动保证连续性

由

[
F(x+h)-F(x)=Ah+r(h),
\qquad
r(h)=o(|h|),
]

有

[
\begin{aligned}
|F(x+h)-F(x)|_Y
&\le|Ah|_Y+|r(h)|_Y\
&\le|A|,|h|_X+|r(h)|_Y\
&=\left(
|A|+\frac{|r(h)|_Y}{|h|_X}
\right)|h|_X
\longrightarrow0.
\end{aligned}
]

故

[
\boxed{\text{Fréchet 可微}\Longrightarrow\text{连续}.}
]

连续性只是要求

[
F(x+h)-F(x)\to0;
]

Fréchet 可微则进一步要求存在一个确定的一阶主项：

[
F(x+h)-F(x)=Ah+o(|h|).
]

所以连续性远弱于可微性。

---

## 10. Jacobian 只是导数的坐标矩阵

设

[
F:\mathbb R^n\to\mathbb R^m.
]

若 (F) 在 (x) 处 Fréchet 可微，则

[
DF(x)\in\mathcal L(\mathbb R^n,\mathbb R^m).
]

选择标准基

[
e_1,\ldots,e_n
]

后，线性映射 (DF(x)) 由其在基向量上的作用决定：

[
DF(x)[e_j]
==========

\begin{bmatrix}
\partial_jF_1(x)\
\vdots\
\partial_jF_m(x)
\end{bmatrix}.
]

因此其矩阵表示为

[
J_F(x)
======

\begin{bmatrix}
\partial_1F_1(x)&\cdots&\partial_nF_1(x)\
\vdots&\ddots&\vdots\
\partial_1F_m(x)&\cdots&\partial_nF_m(x)
\end{bmatrix},
]

并满足

[
DF(x)[h]=J_F(x)h.
]

所以严格地区分：

[
\boxed{
DF(x):\text{线性映射},
\qquad
J_F(x):\text{该线性映射在选定基下的矩阵}.
}
]

在欧氏坐标中经常把两者视为同一个对象，是因为标准基已被默认固定。

---

## 11. 熟悉的偏导连续判据为什么有效

在实际多元微积分中，我们通常不会直接验证

[
\frac{|F(x+h)-F(x)-Ah|}{|h|}\to0,
]

而使用一个更容易检查的充分条件：

> 若 (F:\mathbb R^n\to\mathbb R^m) 在 (x) 的邻域内具有连续偏导数，则 (F) 在 (x) 处 Fréchet 可微，且
> [
> DF(x)[h]=J_F(x)h.
> ]

其核心推导如下。定义一元路径

[
\gamma(t)=x+th,\qquad t\in[0,1],
]

并令

[
\phi(t)=F(\gamma(t))=F(x+th).
]

由一元微积分基本定理，

[
\begin{aligned}
F(x+h)-F(x)
&=\phi(1)-\phi(0)\
&=\int_0^1\phi'(t),dt\
&=\int_0^1J_F(x+th)h,dt.
\end{aligned}
]

减去候选线性项 (J_F(x)h)：

[
\begin{aligned}
F(x+h)-F(x)-J_F(x)h
&=\int_0^1
\bigl[J_F(x+th)-J_F(x)\bigr]h,dt.
\end{aligned}
]

于是

[
\begin{aligned}
\frac{|F(x+h)-F(x)-J_F(x)h|}{|h|}
&\le
\int_0^1
|J_F(x+th)-J_F(x)|,dt\
&\le
\sup_{0\le t\le1}
|J_F(x+th)-J_F(x)|.
\end{aligned}
]

由 (J_F) 在 (x) 处连续，右端随 (h\to0) 而趋于零，故

[
F(x+h)
======

F(x)+J_F(x)h+o(|h|).
]

这说明“偏导连续”之所以重要，不只是因为偏导存在，而是它们共同保证 Jacobian 对附近方向具有统一控制。

---

## 12. 实值函数的导数为什么落在对偶空间

当

[
f:X\to\mathbb R
]

Fréchet 可微时，

[
Df(x):X\to\mathbb R
]

是连续线性映射。所有这种映射组成空间

[
X^*:=\mathcal L(X,\mathbb R),
]

称为 (X) 的对偶空间。因此

[
\boxed{df_x:=Df(x)\in X^*.}
]

给定扰动 (h\in X)，数值

[
df_x[h]\in\mathbb R
]

就是 (f) 在点 (x) 附近沿扰动 (h) 的一阶变化。

在 (\mathbb R^n) 中，

[
df_x[h]
=======

\sum_{i=1}^n
\frac{\partial f}{\partial x_i}(x)h_i
=====================================

J_f(x)h.
]

这里 (df_x) 天然是“接收向量、输出标量”的线性映射，而不是天然属于 (X) 的向量。只有进一步给 (X) 配备内积，才能把 (df_x\in X^*) 表示成某个 (\nabla f(x)\in X)：

[
df_x[h]
=======

\langle\nabla f(x),h\rangle.
]

这将是下一地标的核心问题。

---

# S 轨：紧凑证明流

## S-A1.0　性质链

[
\begin{aligned}
(D);&:\quad
\forall v\in X,\quad
D_vF(x):=
\lim_{t\to0}\frac{F(x+tv)-F(x)}{t}
\ \exists;\
(G);&:\quad
\exists A\in\mathcal L(X,Y),\quad
\forall v\in X,\quad D_vF(x)=Av;\
(F);&:\quad
\exists A\in\mathcal L(X,Y),\quad
\lim_{h\to0}
\frac{|F(x+h)-F(x)-Ah|_Y}{|h|_X}=0;\
(F)&\Longrightarrow(G)\Longrightarrow(D),\qquad
(D)\centernot\Longrightarrow(G),\quad
(G)\centernot\Longrightarrow(F).
\end{aligned}
]

## S-A1.1　((D)\centernot\Rightarrow(G))

[
\begin{aligned}
f(x,y)
&:=
\begin{cases}
\dfrac{x^3}{x^2+y^2},&(x,y)\neq0,\
0,&(x,y)=0;
\end{cases}\
|f(x,y)|
&=\frac{|x|^3}{x^2+y^2}
\le |x|
\le|(x,y)|*2
\Longrightarrow f(x,y)\xrightarrow[(x,y)\to0]{}0;\
v=(a,b)\neq0:\qquad
f(tv)
&=t\frac{a^3}{a^2+b^2},\
D_vf(0)
&=\lim*{t\to0}\frac{f(tv)-f(0)}{t}
=\frac{a^3}{a^2+b^2};\
D_{(1,0)}f(0)
&=1,\qquad
D_{(0,1)}f(0)=0,\qquad
D_{(1,1)}f(0)=\frac12;\
D_{(1,1)}f(0)
&\neq D_{(1,0)}f(0)+D_{(0,1)}f(0);\
\therefore\qquad
(D)&\centernot\Longrightarrow(G).
\end{aligned}
]

## S-A1.2　((G)\centernot\Rightarrow(F))

[
\begin{aligned}
g(x,y)
&:=
\begin{cases}
\dfrac{x^4y}{x^6+y^2},&(x,y)\neq0,\
0,&(x,y)=0;
\end{cases}\
2|x^3y|
&\le x^6+y^2
\Longrightarrow
|g(x,y)|
=|x|\frac{|x^3y|}{x^6+y^2}
\le\frac{|x|}{2}
\le\frac{|(x,y)|_2}{2};\
&\hspace{36mm}\therefore\quad
g(x,y)\xrightarrow[(x,y)\to0]{}0;\
v=(a,b),\ b\neq0:\qquad
\frac{g(tv)-g(0)}{t}
&=
\frac{t^2a^4b}{t^4a^6+b^2}
\xrightarrow[t\to0]{}0;\
b=0:\qquad
\frac{g(ta,0)-g(0)}{t}
&=0;\
\therefore\qquad
D_vg(0)&=0\quad\forall v,\qquad A:=0;\
h_x:=(x,x^3):\qquad
g(h_x)&=\frac{x}{2},\qquad
|h_x|_2=|x|\sqrt{1+x^4};\
\frac{|g(h_x)-g(0)-Ah_x|}{|h_x|_2}
&=
\frac{1}{2\sqrt{1+x^4}}
\xrightarrow[x\to0]{}\frac12\neq0;\
\therefore\qquad
(G)&\centernot\Longrightarrow(F).
\end{aligned}
]

## S-A1.3　Fréchet 定义与余项形式

[
\begin{aligned}
F\text{ 在 }x\text{ 处 Fréchet 可微}
&\Longleftrightarrow
\exists A\in\mathcal L(X,Y):\
&\qquad
\lim_{h\to0}
\frac{|F(x+h)-F(x)-Ah|_Y}{|h|_X}=0;\
DF(x)&:=A;\
r(h)&:=F(x+h)-F(x)-DF(x)[h];\
\frac{|r(h)|_Y}{|h|_X}&\to0;\
F(x+h)&=F(x)+DF(x)[h]+o(|h|_X).
\end{aligned}
]

## S-A1.4　((F)\Rightarrow(G))

[
\begin{aligned}
F(x+h)&=F(x)+Ah+r(h),\qquad
\frac{|r(h)|}{|h|}\to0;\
h&:=tv;\
\frac{F(x+tv)-F(x)}{t}
&=Av+\frac{r(tv)}{t};\
\left|\frac{r(tv)}{t}\right|
&=
\frac{|r(tv)|}{|tv|}|v|
\to0;\
D_vF(x)&=Av\qquad\forall v;\
\therefore\qquad
(F)&\Longrightarrow(G).
\end{aligned}
]

## S-A1.5　唯一性

[
\begin{aligned}
F(x+h)&=F(x)+Ah+r_A(h)
=F(x)+Bh+r_B(h);\
(A-B)h&=r_B(h)-r_A(h)=o(|h|);\
h&:=tv,\quad v\neq0;\
\frac{|(A-B)(tv)|}{|tv|}
&=
\frac{|(A-B)v|}{|v|}
\to0;\
(A-B)v&=0\qquad\forall v;\
A&=B.
\end{aligned}
]

## S-A1.6　连续性

[
\begin{aligned}
F(x+h)-F(x)&=Ah+r(h);\
|F(x+h)-F(x)|
&\le|A||h|+|r(h)|\
&=
\left(
|A|+\frac{|r(h)|}{|h|}
\right)|h|
\to0;\
\therefore\qquad
F\text{ Fréchet 可微}
&\Longrightarrow F\text{ 连续}.
\end{aligned}
]

## S-A1.7　连续 Jacobian 判据

[
\begin{aligned}
F:\mathbb R^n&\to\mathbb R^m,\qquad
J_F\text{ 在 }x\text{ 附近存在且在 }x\text{ 连续};\
\phi(t)&:=F(x+th),\qquad 0\le t\le1;\
F(x+h)-F(x)
&=\phi(1)-\phi(0)
=\int_0^1\phi'(t),dt\
&=\int_0^1J_F(x+th)h,dt;\
F(x+h)-F(x)-J_F(x)h
&=
\int_0^1
[J_F(x+th)-J_F(x)]h,dt;\
\frac{|F(x+h)-F(x)-J_F(x)h|}{|h|}
&\le
\sup_{0\le t\le1}
|J_F(x+th)-J_F(x)|
\to0;\
\therefore\qquad
DF(x)[h]&=J_F(x)h.
\end{aligned}
]

## S-A1.8　实值函数与对偶空间

[
\begin{aligned}
f:X&\to\mathbb R,\qquad
f\text{ 在 }x\text{ 处 Fréchet 可微};\
Df(x)&\in\mathcal L(X,\mathbb R)=X^*;\
df_x&:=Df(x);\
df_x[h]
&=\text{沿扰动 }h\text{ 的一阶标量变化};\
f(x+h)
&=f(x)+df_x[h]+o(|h|).
\end{aligned}
]

---

# R 轨：最小重建

### R-A1.1　量词辨析

补全并解释两式为何不同：

[
\forall v\in X,\qquad
\lim_{t\to0}\underline{\hspace{4cm}}=0,
]

[
\lim_{h\to0}\underline{\hspace{6cm}}=0.
]

合格解释必须指出：第一式固定 (v) 后令尺度 (t\to0)，第二式允许扰动方向与尺度同时变化。

### R-A1.2　恢复性质链

不看正文，重写

[
(D),\qquad(G),\qquad(F)
]

并写出

[
(F)\Longrightarrow(G)\Longrightarrow(D).
]

### R-A1.3　恢复第一个反例

从

[
f(x,y)=\frac{x^3}{x^2+y^2}
]

推出

[
D_{(a,b)}f(0)=\frac{a^3}{a^2+b^2},
]

再用 (e_1,e_2,e_1+e_2) 证明其方向导数映射非线性。

### R-A1.4　恢复第二个反例

从

[
g(x,y)=\frac{x^4y}{x^6+y^2}
]

推出

[
D_vg(0)=0\qquad\forall v,
]

再沿

[
h_x=(x,x^3)
]

证明相对余项不趋于零。

### R-A1.5　定义复写

只给出

[
F:U\subseteq X\to Y,\qquad x\in U,
]

闭卷写出 Fréchet 可微定义及其 (o(|h|)) 形式。

### R-A1.6　公式—语言翻译

把

[
df_x\in X^*
]

完整解释为：

> (df_x) 是从扰动空间 (X) 到标量域的连续线性映射；它接收 (h\in X)，输出 (f) 在 (x) 附近沿 (h) 的一阶变化 (df_x[h])。

不得只写“(df_x) 是一个测量器”。

---

## A1 的冻结结论

[
\boxed{
\text{方向导数是一组逐方向信息，Fréchet 导数是一个统一的一阶线性模型。}
}
]

[
\boxed{
DF(x)\in\mathcal L(X,Y),\qquad
f:X\to\mathbb R\Rightarrow df_x\in X^*.
}
]

[
\boxed{
\text{Jacobian 是 }DF(x)\text{ 在有限维坐标中的矩阵表示，而不是导数的数学本体。}
}
]

评价：
1. 个人感觉可读性感觉略微欠缺了一点，整体扫视下来没有之前几个版本那么友好，但其他地方我感觉没问题了； 2. 路牌的绘画效果太粗暴了，一点也不想我期望的类似“关键路径图”的框图，我记得latex应该是可以正确绘制这种复杂图形的，而不是单纯的字符画；同事也不要被文字内容挤满，除了主体部分围绕公式，其他应该用可以不严谨但是很明晰可读好高辨识的符号。
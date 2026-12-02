# Blekherman 猜想 7.3 的三元反例

Grigoriy Blekherman 在《Nonnegative polynomials and sums of squares》最后一页提出猜想 7.3，见 *Journal of the American Mathematical Society* **25** (2012), 617–635，第 635 页。[原文 PDF](https://www.ams.org/jams/2012-25-03/S0894-0347-2012-00733-4/S0894-0347-2012-00733-4.pdf#page=19)

## 原命题与反例

在三元情形，设实三元齐次三次型构成的三维子空间 $W$ 无复射影公共零点。假定 $W$ 中任意两式在复射影平面的横截交点中至多有一对非实共轭点。猜想断言，总能在 $W$ 中选出两式横截相交且所有交点均为实点。作者同时提出四元情形；本反例解决三元情形，即足以否定原来的全称命题。

令 $t=(1+\sqrt5)/2$。取 $F_x=x(x^2-3t y^2+3z^2/t)$，另两个生成元 $F_y,F_z$ 由 $(x,y,z)\mapsto(y,z,x)$ 循环置换得到。令 $W$ 为这三个生成元的实线性张成空间。**每个横截交都恰有七个实点和一对非实共轭点。**

## 如何验证

1. 三个纯立方单项式给出三个独立的生成元。在每一个非空坐标支撑上，令相应的 $F_i=0$，除去非零坐标后得到关于相应坐标平方的齐次线性方程组。系数矩阵的一阶、二阶、三阶主子式分别全等于 $1,10,-80$，故不存在复射影公共零点。
2. 以这三个生成元为坐标定义射影映射 $f=[F_x:F_y:F_z]$。取 $W$ 中任意一对独立的型，两个系数向量在目标平面定义两条直线，它们的交点为 $q$。两条三次曲线的交集恰是 $f^{-1}(q)$。
3. 令 $h_x=x(x^2-t^{-2}y^2-t^2z^2)$，另两个 $h$ 循环定义。精确恒等式为 $-\det DF/27=h_x^2+h_y^2+h_z^2+20x^2y^2z^2$。Euler 齐次公式说明行列式的消失等价于射影微分降秩。平方和的六个实射影零点为 $[0:1:\pm t]$ 及其循环置换。
4. 删去这六点的像，余下的实射影平面连通。逆函数定理与实射影平面的紧致性保证实原像数局部恒定，因此在整个余集恒定。每个复横截纤维所对应的实目标点均属于该余集。
5. 取 $q=[1:0:0]$，则 $x=1$ 是纤维内统一可用的仿射坐标。下表给出 $(y^2,z^2)$ 的全部解。两坐标均非零时，每组平方值对应四种独立的符号。

| $y^2$ | $z^2$ | 实点数 | 非实点数 |
|---:|---:|---:|---:|
| $0$ | $0$ | 1 | 0 |
| $0$ | $3t$ | 2 | 0 |
| $-3/t$ | $0$ | 0 | 2 |
| $3(t+2)/5$ | $3(3-t)/5$ | 4 | 0 |

九点相异，按 Bézout 定理每点的交数均为 1，故这个纤维横截。任意横截交的实点数因此均为七，而复交点总数均为九。余下两点在复共轭下互换。

## 文件与复现

- `Blekherman73.pdf` 为中文数学论证，`Blekherman73.typ` 为对应的 Typst 源文件。
- `Blekherman73Verify.py` 以 SymPy 验证主子式、雅可比恒等式、临界点及其像、例示纤维的完整分类和每个点处的横截性。
- `Blekherman73Jacobian.lean` 以整数对表示 $a+bt$，使用 Lean 内核归约验证雅可比恒等式展开后的所有系数均为零。完整几何论证见论文。
- `plot_fibre.py` 生成 `sample_fibre.png`。图中分别显示仿射平面上的七个实点，以及两枚非实点的复数 $y$ 坐标。图使用数值近似，计数与证明使用精确运算。
- `verification.txt` 记录本次运行的版本与实际输出。

~~~sh
python -m pip install sympy==1.14.0 matplotlib
python Blekherman73Verify.py
lean Blekherman73Jacobian.lean
python plot_fibre.py
~~~

Lean 版本为 4.8.0，只需标准发行版。Typst 源文件使用 Noto CJK 中文字体。

## 文献与优先权

- G. Blekherman, *Nonnegative polynomials and sums of squares*, J. Amer. Math. Soc. 25 (2012), 617–635, Conj. 7.3. [DOI](https://doi.org/10.1090/S0894-0347-2012-00733-4)
- N. Hitchin, *Spherical harmonics and the icosahedron*, 命题 3–4，给出二十面体六条轴相关的调和三次型空间。[全文](https://arxiv.org/pdf/0706.0088) 另参见 *Vector bundles and the icosahedron*, §5。[全文](https://arxiv.org/pdf/0906.4208)
- D. Kalaj and J.-F. Zhu, *A Lewy theorem for harmonic quasiregular mappings in three-space*, §6.1，给出在正交坐标变换下等价的三次映射，并研究其雅可比实零集。[全文](https://arxiv.org/html/2607.04720v3)
- B. El Khadir, *On Sum of Squares Representation of Convex Forms and Generalized Cauchy–Schwarz Inequalities*, §6，在讨论凸三元六次型时条件性地引用猜想 7.3。[全文](https://arxiv.org/pdf/1909.07546)

为复核与 Kalaj–Zhu 的构造完全相同，令 $L=\sqrt{t+2}$。以 $Q$ 表示该论文 §6.1 按原顺序列出的三个三次型，有

$$
Q\left(\frac{z-ty}{L},x,\frac{y+tz}{L}\right)
=\left(\frac{F_y+tF_z}{L},F_x,\frac{-tF_y+F_z}{L}\right).
$$

左右涉及的源坐标和目标坐标变换均为正交变换。SymPy 脚本逐项核验这一等式。

本稿给出上述三次型对猜想 7.3 的直接反例及可复核的代数证书。检索截至 2026 年 12 月 2 日，尚未找到此前明确作出这一反驳的文献。发表优先权尚待独立核实。

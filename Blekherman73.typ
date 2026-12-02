#set document(title: "Blekherman 猜想 7.3 的三元三次反例", author: "研究札记", keywords: ("ternary cubics", "real fibers", "sum of squares"))
#set page(paper: "a4", margin: (x: 25mm, top: 23mm, bottom: 21mm), footer: context align(center, text(size: 8.5pt, fill: rgb("526471"))[#counter(page).display("1")]))
#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), lang: "zh", region: "CN", size: 12pt, fill: rgb("202727"))
#set par(justify: true, leading: 0.82em, spacing: 0.81em)
#show heading.where(level: 1): h => block(above: 13pt, below: 6pt, text(font: ("Libertinus Sans", "Noto Sans CJK SC"), weight: "bold", size: 15pt, fill: rgb("224B49"), h.body))
#let ref(n, body) = grid(columns: (1.7em, 1fr), gutter: 3pt, [\[#n\]], body)
#align(center)[#text(size: 20pt, weight: "bold")[Blekherman 猜想 7.3 的三元三次反例]\
#v(4pt)
#text(size: 11pt)[实射影平面上三次映射的七点纤维]\
#v(3pt)
#text(size: 9pt, fill: rgb("526471"))[研究札记　·　2026 年 12 月 2 日]]
#v(9pt)
*摘要*　构造一个无复基点的实三元三次型空间 $W$。其中每一对横截相交的三次曲线恰有七个实交点和一对非实共轭交点。证明先以平方和恒等式确定射影映射的六个实临界点，再由一个显式纤维求出所有实正则值的原像个数。这给出 Blekherman 猜想 7.3 在三元六次平方和情形中的反例。

= 1　猜想与反例
用 $H_(n,d)$ 表示 $n$ 个变量、次数为 $d$ 的实齐次多项式空间。Blekherman 在讨论非负多项式与平方和的对偶锥时提出如下猜想 [1，第 635 页]。对 $(n,2d)=(3,6)$ 或 $(4,4)$，设 $W subset H_(n,d)$ 的维数为 $n$，且 $W$ 中各式在复射影空间没有公共零点。若从 $W$ 选出的任意 $n-1$ 个横截相交的型至多有一对非实共轭交点，则存在一组横截相交的型，其交点全部为实点。

在 $(n,d)=(3,3)$ 时，“横截”要求两个方程在每个复射影交点处的局部微分线性无关。由贝祖定理，此时恰有九个互异的复射影交点。下面的空间使每一次横截交都恰好留下两个非实点。

*定理。* 设 $phi=(1+sqrt(5))/2$，令 $F_1,F_2,F_3$ 分别为
$ x(x^2-3phi y^2+3phi^(-1)z^2), quad y(y^2-3phi z^2+3phi^(-1)x^2), $
$ z(z^2-3phi x^2+3phi^(-1)y^2). $
则 $W=op("span")_RR {F_1,F_2,F_3}$ 满足上述猜想的两个假设，但其中任意横截交都恰有七个实点。

= 2　复基点与射影映射
三个纯立方项分别出现，故三式线性无关。设 $F=(F_1,F_2,F_3)$。假定 $F(x,y,z)=0$，在向量 $(x,y,z)$ 的非零坐标支集 $I$ 上逐分量除以相应坐标，便得到关于非零坐标平方的齐次线性系统。其系数矩阵是
$ M=mat(1,-3phi,3/phi; 3/phi,1,-3phi; -3phi,3/phi,1) $
的主子矩阵 $M_(I,I)$。由 $phi^2=phi+1$，一阶、二阶和三阶主子式分别为 $1,10,-80$。因此支集只能为空，三式无复射影基点，给出映射 $f:bb(P)^2_CC -> bb(P)^2_CC$，其坐标式为 $f([u])=[F(u)]$。
#pagebreak()
= 3　实临界值
由欧拉恒等式 $D F(u)u=3F(u)$，径向直线在微分下映到非零径向直线。取两端模去径向直线的商空间，便知 $f$ 在 $[u]$ 处的微分可逆当且仅当 $det D F(u) != 0$。令
$ H_1=x(x^2-phi^(-2)y^2-phi^2 z^2), $
并以循环置换定义 $H_2,H_3$。利用 $phi^2=phi+1$，直接展开行列式得到
$ -(1/27)det D F=H_1^2+H_2^2+H_3^2+20x^2 y^2 z^2. $
故实临界点至少有一个坐标为零。若 $z=0$，方程 $H_1=H_2=0$ 强制 $x,y$ 均非零，且 $y=plus.minus phi x$。再对坐标作循环置换，实临界点集 $K$ 恰为下列六点。
$ [1:plus.minus phi:0], quad [0:1:plus.minus phi], quad [plus.minus phi:0:1]. $
记 $D=f(K)$。实射影平面移去有限集 $D$ 后仍道路连通。每个 $b in bb(P)^2_RR without D$ 的实原像均为微分可逆点。由于实射影平面紧，实原像有限，且其个数在 $b$ 的邻域内恒定。在各原像处用逆函数定理取两两不交的邻域，其并的补集紧，像避开 $b$，故可缩小目标邻域以排除其他原像。连通性遂给出全体 $b in bb(P)^2_RR without D$ 上相同的实原像个数。

= 4　一个可手算的纤维
取 $b_0=[1:0:0]$。其纤维由 $F_2=F_3=0$ 给出。若 $x=0$，只有 $y=z=0$ 能满足这两个方程（两坐标均非零时，平方变量系数行列式为 $10$），故可置 $x=1$。此时
$ y(y^2-3phi z^2+3/phi)=0, quad z(z^2-3phi+3y^2/phi)=0. $
按 $y,z$ 是否为零分类，得到全部解。表中两个符号可独立选取。

#align(center, table(columns: (auto, auto, auto), inset: (x: 11pt, y: 3pt), align: (left, center, center), stroke: none,
 table.hline(stroke: 0.6pt), [*解 $(y,z)$*], [*实点数*], [*非实点数*], table.hline(stroke: 0.35pt),
 [$(0,0)$], [1], [0], [$(plus.minus sqrt(-3/phi),0)$], [0], [2], [$(0,plus.minus sqrt(3phi))$], [2], [0],
 [$(plus.minus sqrt(frac(3(phi+2),5)),plus.minus sqrt(frac(3(3-phi),5)))$], [4], [0],table.hline(stroke: 0.6pt)))

最后一行由系数行列式为 $10$ 的二元一次方程组求得，且 $1<phi<2$。因此共有七个实点、一对非实共轭点。对照第 3 节的临界点表，只须考察 $y=0$ 的两个非轴实点，其 $z^2=3phi$，而这一坐标平面内临界点的 $z^2=phi^(-2)$（取 $x=1$）。故 $b_0$ 不属于 $D$。
#pagebreak()
= 5　从一个纤维到全部横截交
设 $P,Q in W$ 是线性无关的实三次型，可写为 $P=L_1(F), Q=L_2(F)$，其中 $L_1,L_2$ 是线性无关的实线性型。两条目标射影直线相交于唯一的实点 $b$，且
$ V_(CC) (P,Q)=f^(-1)(b). $
反之，每个实点 $b$ 均可由两条这样的实直线切出。在线性型 $L_0(b) != 0$ 所定的仿射坐标片中，$L_1/L_0,L_2/L_0$ 为 $b$ 处的局部坐标。它们拉回后就是 $P/(L_0(F)),Q/(L_0(F))$。因此，横截相交等价于 $f$ 在纤维的每个复点微分可逆。线性相关的两式不构成横截交。

若 $P,Q$ 横截，则 $b$ 避开实临界值集 $D$。由第 3、4 节的计数，这个纤维恰有七个实点。贝祖定理给出的九个互异复交点中，其余两个点在复共轭作用下互换。第 4 节的纤维本身即为一次横截交。两三次式的公共零集有限，表中九个解互异，贝祖定理迫使每一交点的重数恰为一。综上，$W$ 满足至多一对非实共轭点的要求，但没有全实横截交。#h(1fr) $square.stroked$

= 6　构造来源与结论范围
这个三维空间已见于 Hitchin [2，命题 3–4] 对正二十面体六条轴的研究。Kalaj 与 Zhu [3，第 6.1 节] 给出了与本文的 $F$ 正交等价的三次映射，并证明雅可比在球面上的零点恰为正二十面体的十二个顶点。配套代码核对了两个坐标表示的等价性。这里用该空间反驳猜想 7.3 所需的另两步，是排除复基点，并证明横截纤维恰有七个实点。

结论限于三元三次型空间，对应原猜想的 $(n,2d)=(3,6)$ 分支。单个反例即已推翻原猜想的普遍陈述。$(4,4)$ 分支需另行研究。文献归属以所列来源为准，本札记未经过同行评审。

= 参考文献
#ref(1)[G. Blekherman, “Nonnegative polynomials and sums of squares,” _Journal of the American Mathematical Society_ *25* (2012), 617–635. #link("https://doi.org/10.1090/S0894-0347-2012-00733-4")[DOI 10.1090/S0894-0347-2012-00733-4].]
#ref(2)[N. Hitchin, “Spherical harmonics and the icosahedron,” _Groups and Symmetries_, CRM Proceedings & Lecture Notes *47* (2009), 215–231. #link("https://arxiv.org/abs/0706.0088")[arXiv:0706.0088].]
#ref(3)[D. Kalaj and J.-F. Zhu, “A Lewy theorem for harmonic quasiregular mappings in three-space,” preprint (2026), §6.1. #link("https://arxiv.org/html/2607.04720v3")[arXiv:2607.04720v3].]

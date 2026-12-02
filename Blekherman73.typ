#set document(title: "A ternary cubic counterexample to Blekherman’s Conjecture 7.3", keywords: ("ternary cubics", "real fibers", "sums of squares"))
#set page(paper: "a4", margin: (x: 25mm, top: 23mm, bottom: 21mm), numbering: "1")
#set text(font: "Libertinus Serif", lang: "en", size: 11.5pt)
#set par(justify: true, leading: 0.65em, spacing: 0.65em)
#set heading(numbering: "1.")
#align(center)[#text(size: 20pt, weight: "bold")[A ternary cubic counterexample to\ Blekherman’s Conjecture 7.3]\
#v(4pt)
#text(size: 12pt)[Seven real points in the fibers of a cubic map of the real projective plane]\
#text(size: 10pt)[Research note · December 2, 2026]]
#v(8pt)
*Abstract.* We exhibit a three-dimensional space of real ternary cubics with no common complex projective zero. Every transverse intersection of two of its members consists of seven real points and one nonreal conjugate pair. A sum-of-squares identity identifies the six real critical points of the associated projective map. Counting the points in one explicit fiber then determines the number of real preimages of every real regular value. This gives a counterexample to the ternary case of Blekherman’s Conjecture 7.3.

= The conjecture and the counterexample
Let $H_(n,d)$ denote the space of real homogeneous polynomials of degree $d$ in $n$ variables. Blekherman proposed the following conjecture in his study of nonnegative polynomials and the dual cone of sums of squares [1, p. 635].

*Conjecture 7.3 (Blekherman).* Suppose $(n,2d)$ is $(3,6)$ or $(4,4)$. Let $W subset H_(n,d)$ be an $n$-dimensional subspace with no common complex projective zero. Suppose every transverse intersection of $n-1$ members of $W$ contains at most one pair of nonreal conjugate points. Then some $n-1$ members intersect transversely in real points only.

For ternary cubics, transversality means that the differentials of the two local equations are independent at every complex projective intersection point. By Bézout’s theorem, such an intersection consists of nine distinct points.

*Theorem.* Set $phi=(1+sqrt(5))/2$ and define
$ F_1 &= x(x^2-3phi y^2+3phi^(-1)z^2), \
  F_2 &= y(y^2-3phi z^2+3phi^(-1)x^2), \
  F_3 &= z(z^2-3phi x^2+3phi^(-1)y^2). $
The space $W=op("span")_RR {F_1,F_2,F_3}$ satisfies both hypotheses of the conjecture. Every transverse intersection of two of its members has exactly seven real points.

= Complex base points and the projective map
Each generator contains a pure cube absent from the other two, so the three generators are linearly independent. Write $F=(F_1,F_2,F_3)$. Suppose $F(x,y,z)=0$, and let $I$ index the nonzero coordinates. Divide each equation indexed by $I$ by its corresponding coordinate. The resulting homogeneous linear system in the squares of those coordinates has coefficient matrix $M_(I,I)$, where
$ M=mat(1,-3phi,3/phi; 3/phi,1,-3phi; -3phi,3/phi,1). $
Using $phi^2=phi+1$, the principal minors of orders one, two and three are respectively $1$, $10$ and $-80$. Every nonempty support therefore leads to a contradiction. The forms have no complex projective base point and define a map $f:bb(P)^2_CC -> bb(P)^2_CC$ by $f([u])=[F(u)]$.
#pagebreak()
= Real critical values
Euler’s identity $D F(u)u=3F(u)$ shows that the derivative maps the radial line isomorphically onto the radial line at the image. Passing to the quotient by these lines shows that the derivative of $f$ at $[u]$ is invertible exactly when $det D F(u)!=0$. Put
$ H_1=x(x^2-phi^(-2)y^2-phi^2z^2), $
and define $H_2,H_3$ by cyclic permutation. Expanding the determinant and using $phi^2=phi+1$ gives
$ -(1/27)det D F=H_1^2+H_2^2+H_3^2+20x^2 y^2 z^2. $
At a real critical point at least one coordinate must vanish. If $z=0$, the equations $H_1=H_2=0$ force $x,y$ to be nonzero and $y=plus.minus phi x$. These two solutions and their cyclic permutations give exactly six real critical points:
$ [1:plus.minus phi:0], quad [0:1:plus.minus phi], quad [plus.minus phi:0:1]. $

Let $D$ be the set of their images. The complement of this finite set in the real projective plane is path-connected. For a point $b$ in that complement, its real fiber is compact and discrete, hence finite. Choose pairwise disjoint inverse-function neighborhoods around its real preimages. The complement of their union is compact, and its image misses $b$. A small enough neighborhood of $b$ avoids that image and lies in the image of each inverse-function neighborhood. Thus the number of real preimages is locally constant. By connectedness it is constant throughout $bb(P)^2_RR without D$.

= An explicit fiber
Take $b_0=[1:0:0]$. Its fiber is cut out by $F_2=F_3=0$. Throughout the fiber $F_1!=0$, so $x!=0$ and we may set $x=1$. The two equations become
$ y(y^2-3phi z^2+3/phi)=0, quad z(z^2-3phi+3y^2/phi)=0. $
Splitting according to whether $y$ and $z$ vanish gives the following complete list. The two signs in the last row may be chosen independently.

#align(center, table(columns: (auto,auto,auto), inset: (x: 11pt,y: 4pt), align:(left,center,center), stroke:none,
table.hline(stroke:0.65pt), [*Solutions $(y,z)$*],[*Real points*],[*Nonreal points*],table.hline(stroke:0.35pt),
[$(0,0)$],[1],[0],[$(plus.minus i sqrt(3/phi),0)$],[0],[2],[$(0,plus.minus sqrt(3phi))$],[2],[0],
[$(plus.minus sqrt(3(phi+2)/5),plus.minus sqrt(3(3-phi)/5))$],[4],[0],table.hline(stroke:0.65pt)))

When $y z!=0$, the linear system in $y^2,z^2$ has determinant $10$ and gives the last row. Both squares are positive since $1<phi<2$. The count is seven real points and one nonreal conjugate pair. To see directly that $b_0$ avoids $D$, compare the real solutions with the list of critical points. The only candidates have $y=0$ and $z^2=3phi$, whereas a critical point with $x=1$ and $y=0$ has $z^2=phi^(-2)$.
#pagebreak()
= From one fiber to all transverse intersections
Let $P,Q in W$ be independent. Write $P=L_1(F)$ and $Q=L_2(F)$ for independent real linear forms $L_1,L_2$. Their two lines in the target meet at a unique real point $b$, and
$ V_CC (P,Q)=f^(-1)(b). $
Conversely, two real lines through any real point $b$ cut it out in this way. Choose a linear form $L_0$ with $L_0(b)!=0$. The ratios $L_1/L_0$ and $L_2/L_0$ are local coordinates at $b$. Their pullbacks are $P/L_0(F)$ and $Q/L_0(F)$. Consequently $P,Q$ intersect transversely exactly when the derivative of $f$ is invertible at every complex point of the fiber. A linearly dependent pair cannot intersect transversely.

For a transverse pair, $b$ therefore avoids the real critical values $D$. Sections 3 and 4 imply that its fiber has seven real points. Bézout’s theorem gives nine distinct complex intersection points in all. The two remaining points are exchanged by complex conjugation.

The fiber in Section 4 is itself transverse. Its nine listed solutions are distinct and exhaust the intersection, so the cubics have no common component. Their total intersection multiplicity is nine by Bézout’s theorem. Each point must therefore have multiplicity one. This proves that $W$ satisfies the bound of one nonreal conjugate pair, while admitting no entirely real transverse intersection. #h(1fr) $square.stroked$

= Sources and scope
Hitchin [2, Propositions 3–4] studied this three-dimensional space in connection with the six axes of the regular icosahedron. Kalaj and Zhu [3, Section 6.1] gave a cubic map orthogonally equivalent to $F$ and showed that its Jacobian vanishes on the unit sphere exactly at the twelve vertices of an icosahedron. The accompanying symbolic calculation checks the change of coordinates. To apply this space to Conjecture 7.3, we also ruled out complex base points and counted the real points in every transverse fiber.

The counterexample disproves the conjecture as stated by settling its $(n,2d)=(3,6)$ case. The $(4,4)$ case requires a separate argument. This research note has not undergone peer review.

#heading(numbering:none)[References]
#let ref(n,body)=grid(columns:(1.8em,1fr),[\[#n\]],body)
#ref(1)[G. Blekherman. Nonnegative polynomials and sums of squares. _Journal of the American Mathematical Society_ *25* (2012), 617–635. #link("https://doi.org/10.1090/S0894-0347-2012-00733-4")[DOI 10.1090/S0894-0347-2012-00733-4].]
#ref(2)[N. Hitchin. Spherical harmonics and the icosahedron. In _Groups and Symmetries_, CRM Proceedings & Lecture Notes *47* (2009), 215–231. #link("https://arxiv.org/abs/0706.0088")[arXiv:0706.0088].]
#ref(3)[D. Kalaj and J.-F. Zhu. A Lewy theorem for harmonic quasiregular mappings in three-space. Preprint (2026), Section 6.1. #link("https://arxiv.org/html/2607.04720v3")[arXiv:2607.04720v3].]

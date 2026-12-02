# A ternary cubic counterexample to Blekherman’s Conjecture 7.3

Grigoriy Blekherman proposed Conjecture 7.3 on the final page of “Nonnegative polynomials and sums of squares,” *Journal of the American Mathematical Society* **25** (2012), 617–635. [Original paper, p. 635](https://www.ams.org/jams/2012-25-03/S0894-0347-2012-00733-4/S0894-0347-2012-00733-4.pdf#page=19)

## The conjecture and the counterexample

In the ternary case, let $W$ be a three-dimensional space of real homogeneous cubics in three variables with no common zero in the complex projective plane. Suppose every transverse intersection of two members of $W$ contains at most one pair of nonreal conjugate points. The conjecture asserts that some two members intersect transversely in real points only. Blekherman also formulated a quaternary case. The ternary counterexample suffices to disprove the general statement.

Set $t=(1+\sqrt{5})/2$ and define

$$
\begin{aligned}
F_x &= x(x^2-3t y^2+3z^2/t),\\
F_y &= y(y^2-3t z^2+3x^2/t),\\
F_z &= z(z^2-3t x^2+3y^2/t).
\end{aligned}
$$

Let $W$ be the real span of these three cubics. **Every transverse intersection of two members of this space consists of seven real points and one nonreal conjugate pair.** The [paper](Blekherman73.pdf) gives the full proof.

## Verifying the counterexample

1. **Exclude complex base points.** The three pure cubes show that the generators are independent. On any nonempty coordinate support, divide each relevant equation $F_i=0$ by its nonzero coordinate. This yields a homogeneous linear system in the squares of the nonzero coordinates. The principal minors of orders one, two and three of the coefficient matrix are respectively $1$, $10$ and $-80$. Every such system is nonsingular, so there is no common projective zero.
2. **Identify intersections with fibers.** Define the projective map $f=[F_x:F_y:F_z]$. The coefficients of any two independent members of $W$ define two real lines in the target plane. If $q$ is the point where those lines meet, the original cubics intersect precisely in $f^{-1}(q)$.
3. **Find the real critical points.** Put $h_x=x(x^2-t^{-2}y^2-t^2 z^2)$ and define $h_y,h_z$ cyclically. Writing $F=(F_x,F_y,F_z)$, one has

   $$
   -\det DF/27=h_x^2+h_y^2+h_z^2+20x^2y^2z^2.
   $$

   Euler’s identity shows that the projective differential drops rank precisely where this determinant vanishes. Its six real projective zeros are $[0:1:\pm t]$ and their cyclic permutations.
4. **Extend one count to every transverse fiber.** Removing the images of those six points leaves the real projective plane connected. The inverse function theorem and compactness of the real projective plane imply that the number of real preimages is locally constant there, hence constant throughout the complement. The target point of every transverse intersection lies in this complement.
5. **Count one explicit fiber.** Take $q=[1:0:0]$. Every point above $q$ lies in the chart $x=1$. The table lists all possible squared coordinates. In the last row the signs of $y$ and $z$ can be chosen independently.

| $y^2$ | $z^2$ | Real points | Nonreal points |
|---:|---:|---:|---:|
| $0$ | $0$ | 1 | 0 |
| $0$ | $3t$ | 2 | 0 |
| $-3/t$ | $0$ | 0 | 2 |
| $3(t+2)/5$ | $3(3-t)/5$ | 4 | 0 |

In particular, the nonreal pair is $[1:i\sqrt{3/t}:0]$ and $[1:-i\sqrt{3/t}:0]$. These nine distinct points exhaust the intersection. Bézout’s theorem gives total intersection multiplicity nine, so each point has multiplicity one and the intersection is transverse. Every transverse intersection therefore has seven real points out of nine. The remaining two are exchanged by complex conjugation.

## Files and reproduction

- [Paper](Blekherman73.pdf) and [editable Typst source](Blekherman73.typ).
- [SymPy verifier](Blekherman73Verify.py). It checks the principal minors, the Jacobian identity, the critical points and their images, the complete list of solutions in the sample fiber, and transversality at each of its nine points.
- [Lean certificate](Blekherman73Jacobian.lean). It represents $a+bt$ by a pair of integers and uses kernel reduction to check that every coefficient in the expanded Jacobian identity vanishes. The paper supplies the geometric argument for the count in every transverse fiber.
- [Plotting script](plot_fibre.py) and [fiber plot](sample_fibre.png). The left panel shows the seven real points in the affine chart. The right panel plots the complex $y$ coordinates of the two nonreal points. The figure uses numerical approximations. The verification uses exact arithmetic.
- [Verification log](verification.txt), including software versions and console output.

Run the following commands in the extracted directory with Python 3 and the standard Lean 4.8.0 distribution:

~~~sh
python -m pip install sympy==1.14.0 matplotlib
python Blekherman73Verify.py
lean Blekherman73Jacobian.lean
python plot_fibre.py
~~~

To rebuild the paper, run `typst compile Blekherman73.typ`.

## Sources and priority

- G. Blekherman, “Nonnegative polynomials and sums of squares,” *J. Amer. Math. Soc.* **25** (2012), 617–635, Conjecture 7.3. [DOI](https://doi.org/10.1090/S0894-0347-2012-00733-4)
- N. Hitchin, “Spherical harmonics and the icosahedron,” Propositions 3–4, describes the space of harmonic cubics associated with the six axes of an icosahedron. See also Section 5 of “Vector bundles and the icosahedron.” [First paper](https://arxiv.org/pdf/0706.0088) · [Second paper](https://arxiv.org/pdf/0906.4208)
- D. Kalaj and J.-F. Zhu, “A Lewy theorem for harmonic quasiregular mappings in three-space,” Section 6.1, give an orthogonally equivalent cubic map and study the real zero set of its Jacobian. [Full text](https://arxiv.org/html/2607.04720v3)
- B. El Khadir, “On Sum of Squares Representation of Convex Forms and Generalized Cauchy–Schwarz Inequalities,” Section 6, invokes Conjecture 7.3 conditionally in the discussion of convex ternary sextics. [Full text](https://arxiv.org/pdf/1909.07546)

To identify the map with that of Kalaj and Zhu, let $L=\sqrt{t+2}$ and write $Q$ for the ordered triple in their Section 6.1. Then

$$
Q\left(\frac{z-ty}{L},x,\frac{y+tz}{L}\right)
=\left(\frac{F_y+tF_z}{L},F_x,\frac{-tF_y+F_z}{L}\right).
$$

Both coordinate changes are orthogonal. The SymPy script checks this identity coefficient by coefficient.

This note gives a direct application of these cubics to Conjecture 7.3, together with a reproducible algebraic certificate. The literature search reported in the original note, through December 2, 2026, found no earlier publication explicitly making this application. Publication priority remains to be independently established.

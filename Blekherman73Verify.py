#!/usr/bin/env python3
"""Check the algebra in a counterexample to Blekherman's JAMS Conjecture 7.3.

Run with Python 3 and SymPy: python Blekherman73Verify.py
All calculations are exact over Q(sqrt(5)). The final global fibre-count
argument uses the inverse function theorem and compactness, as in the paper.
"""

from itertools import combinations

import sympy as sp


sqrt5 = sp.sqrt(5)
t = (1 + sqrt5) / 2
x, y, z = sp.symbols("x y z", real=True)
Y, Z = sp.symbols("Y Z", real=True)
variables = (x, y, z)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def scalar(expr):
    """Canonicalise an algebraic number without numerical approximation."""
    return sp.expand(sp.radsimp(sp.expand(expr)))


def check_identity(left, right, *indeterminates):
    difference = sp.Poly(left - right, *indeterminates, extension=sqrt5)
    require(difference.is_zero, f"Failed polynomial identity: {difference}")


def cyclic(a, b, c):
    return ((a, b, c), (b, c, a), (c, a, b))


def f(a, b, c):
    return a * (a**2 - 3*t*b**2 + 3*c**2/t)


def h(a, b, c):
    return a * (a**2 - b**2/t**2 - t**2*c**2)


F = sp.Matrix([f(*args) for args in cyclic(*variables)])


def check_base_points():
    # F_i = x_i times row i of A applied to (x^2, y^2, z^2).
    A = sp.Matrix([[1, -3*t, 3/t], [3/t, 1, -3*t], [-3*t, 3/t, 1]])
    linear_parts = A * sp.Matrix([v**2 for v in variables])
    for i, v in enumerate(variables):
        check_identity(F[i], v * linear_parts[i], *variables)
    for size, expected in [(1, 1), (2, 10), (3, -80)]:
        for support in combinations(range(3), size):
            minor = scalar(A.extract(support, support).det())
            require(minor == expected, f"Principal minor {support} = {minor}")
    print("All seven nonempty principal minors: 1,1,1; 10,10,10; -80.")
    print("Hence no nonzero complex vector can be a common zero.")


def check_critical_points():
    # By Euler's identity the projective differential is singular precisely
    # where det(DF)=0, since the base locus is empty.
    J = F.jacobian(variables)
    for component in J * sp.Matrix(variables) - 3*F:
        check_identity(component, 0, *variables)
    D = -J.det() / 27
    H = [h(*args) for args in cyclic(*variables)]
    check_identity(D, sum(g**2 for g in H) + 20*(x*y*z)**2, *variables)
    # The SOS forces xyz=0 on its real zero locus. This restriction and its
    # two cyclic rotations find *every* real critical point.
    boundary = (y**2 - z**2/t**2)**2 * (y**2 + t**4*z**2)
    check_identity(D.subs(x, 0), boundary, y, z)
    targets = []
    for sign in [-1, 1]:
        for p, q in zip(cyclic(0, 1, sign*t), cyclic(0, 1, -sign/t)):
            sub = dict(zip(variables, p))
            image = F.subs(sub).applyfunc(scalar)
            require(scalar(D.subs(sub)) == 0, f"Noncritical point: {p}")
            require(any(c != 0 for c in image), f"Base point: {p}")
            cross = image.cross(sp.Matrix(q)).applyfunc(scalar)
            require(cross == sp.zeros(3, 1), f"Incorrect critical image: {p}")
            targets.append(sp.Matrix(q))
    axis = sp.Matrix([1, 0, 0])
    for a, b in combinations(targets + [axis], 2):
        require(any(scalar(c) != 0 for c in a.cross(b)), "Repeated target")
    print("Jacobian SOS identity and its exact boundary factorisation passed.")
    print("Six real critical points have six distinct images, all away from [1:0:0].")


def check_sample_fibre():
    # F_1 is divisible by x, so every point over [1:0:0] is in the x=1 chart.
    # With Y=y^2 and Z=z^2, F_2=y*g_0 and F_3=z*g_1.
    chart = F.subs(x, 1)
    factors = (Y - 3*t*Z + 3/t, Z - 3*t + 3*Y/t)
    for i, coord in enumerate((y, z)):
        check_identity(chart[i+1], coord*factors[i].subs({Y:y**2, Z:z**2}), y, z)
    # In this chart nonzero determinant of d(F_2,F_3) gives complex
    # transversality at any common zero for which F_1 is nonzero.
    affine_det = chart[1:3, :].jacobian([y, z]).det()
    affine_even = (3*Y - 3*t*Z + 3/t)*(3*Z - 3*t + 3*Y/t) + 36*Y*Z
    check_identity(affine_det, affine_even.subs({Y:y**2, Z:z**2}), y, z)
    possible = [
        ((),         (0, 0)),
        ((0,),       (-3/t, 0)),
        ((1,),       (0, 3*t)),
        ((0, 1),     (3*(t+2)/5, 3*(3-t)/5)),
    ]
    complex_total = real_total = 0
    for active, expected in possible:
        squared = (Y, Z)
        fixed = {v: 0 for i, v in enumerate(squared) if i not in active}
        if active:
            unknowns = [squared[i] for i in active]
            equations = [factors[i].subs(fixed) for i in active]
            A, rhs = sp.linear_eq_to_matrix(equations, unknowns)
            require(scalar(A.det()) != 0, f"Singular square system: {active}")
            fixed.update(zip(unknowns, (A.inv()*rhs).applyfunc(scalar)))
        for i, variable in enumerate(squared):
            require(scalar(fixed[variable] - expected[i]) == 0, f"Bad {variable}")
        require(scalar((1 - 3*t*Y + 3*Z/t).subs(fixed)) != 0, "F_1 is zero")
        require(scalar(affine_even.subs(fixed)) != 0, "Nontransverse root")
        # The discriminant of u^2-s is 4s. Its sign decides reality and
        # its nonvanishing ensures two distinct square roots for active u.
        discriminants = [scalar(4*fixed[squared[i]]) for i in active]
        for disc in discriminants:
            require(disc.is_positive is True or disc.is_negative is True,
                    f"Could not verify a nonzero sign for {disc}")
        complex_count = 2**len(active)
        real_count = complex_count if all(d.is_positive for d in discriminants) else 0
        complex_total += complex_count
        real_total += real_count
        print(f"  (y^2, z^2) = ({fixed[Y]}, {fixed[Z]}): "
              f"{complex_count} complex point(s), {real_count} real.")
    require((complex_total, real_total) == (9, 7), "Incorrect fibre counts")
    print("The sample fibre has nine distinct transverse points, seven real.")


def check_kalaj_zhu_coordinates():
    # Section 6.1 of arXiv:2607.04720v3. Multiply both sides by L^3,
    # with L^2 = t+2, to check a polynomial equality over Q(sqrt(5)).
    L = sp.symbols("L")
    u, v, w = z - t*y, L*x, y + t*z
    published = (
        u**3 - 3*u*v**2 + 3*w*(u**2 - v**2),
        6*u*v*w - 3*u**2*v + v**3,
        w*(2*w**2 - 3*u**2 - 3*v**2),
    )
    cyclic_basis = (L**2*(F[1] + t*F[2]), L**3*F[0],
                    L**2*(-t*F[1] + F[2]))
    for left, right in zip(published, cyclic_basis):
        residual = sp.rem(sp.expand(left - right), L**2 - (t+2), L)
        check_identity(residual, 0, x, y, z, L)
    print("The two orthogonal coordinate changes match Kalaj-Zhu, section 6.1.")


if __name__ == "__main__":
    check_base_points()
    check_critical_points()
    check_sample_fibre()
    check_kalaj_zhu_coordinates()
    print("All exact algebraic checks passed.")

/-!
Lean 4.8.0, core only.
The kernel evaluates all coefficients of det(DF) + 27 (sum h_i^2 + 20(xyz)^2).
All coefficients lie in Z[t]/(t^2-t-1); the coordinates are formal indeterminates.
This file certifies the polynomial identity used in the projective-geometric proof.
Run: lean Blekherman73Jacobian.lean
-/

namespace Blekherman73

-- A pair (a,b) denotes a+b*t. The product uses t^2 = t+1.
structure Coeff where
  a : Int
  b : Int
  deriving DecidableEq

def addC (u v : Coeff) : Coeff := ⟨u.a+v.a, u.b+v.b⟩
def mulC (u v : Coeff) : Coeff :=
  ⟨u.a*v.a + u.b*v.b, u.a*v.b + u.b*v.a + u.b*v.b⟩
def integer (n : Int) : Coeff := ⟨n,0⟩

structure Powers where
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq

def addPowers (u v : Powers) : Powers := ⟨u.x+v.x, u.y+v.y, u.z+v.z⟩

-- A polynomial is an unsorted list of (monomial, coefficient) terms.
abbrev Term := Powers × Coeff
abbrev Poly := List Term

def monomial (i j k : Nat) (v : Coeff) : Poly := [(⟨i,j,k⟩,v)]
def addP (p q : Poly) : Poly := p ++ q
def scale (v : Coeff) (p : Poly) : Poly :=
  p.map (fun (e,c) => (e, mulC v c))
def subP (p q : Poly) : Poly := p ++ scale (integer (-1)) q
def mulP (p q : Poly) : Poly :=
  p.bind (fun (e,c) => q.map (fun (d,b) => (addPowers e d, mulC c b)))
def sq (p : Poly) : Poly := mulP p p

-- Insert a term by adding like coefficients, dropping the term if it vanishes.
def collectTerm (m : Powers) (v : Coeff) : Poly → Poly
  | [] => if v = integer 0 then [] else [(m,v)]
  | (d,b) :: rest =>
      if m = d then
        let s := addC v b
        if s = integer 0 then rest else (d,s) :: rest
      else (d,b) :: collectTerm m v rest

def collect (p : Poly) : Poly :=
  p.foldl (fun acc (m,v) => collectTerm m v acc) []

-- Rotation represents substitution (x,y,z) ↦ (y,z,x).
def rotate (p : Poly) : Poly :=
  p.map (fun (e,c) => (⟨e.z,e.x,e.y⟩,c))

inductive Variable
  | X | Y | Z

def derivative (i : Variable) (p : Poly) : Poly :=
  p.bind (fun (e,c) =>
    let (n, d) : Nat × Powers := match i with
      | .X => (e.x, ⟨e.x-1,e.y,e.z⟩)
      | .Y => (e.y, ⟨e.x,e.y-1,e.z⟩)
      | .Z => (e.z, ⟨e.x,e.y,e.z-1⟩)
    if n = 0 then [] else [(d, mulC (integer n) c)])

-- x(x^2-3t y^2+3t^{-1}z^2), using t^{-1}=t-1.
def f : Poly :=
  monomial 3 0 0 (integer 1) ++
  monomial 1 2 0 ⟨0,-3⟩ ++ monomial 1 0 2 ⟨-3,3⟩

-- x(x^2-t^{-2}y^2-t^2z^2), using t^{-2}=2-t and t^2=t+1.
def h : Poly :=
  monomial 3 0 0 (integer 1) ++
  monomial 1 2 0 ⟨-2,1⟩ ++ monomial 1 0 2 ⟨-1,-1⟩

def minor (a b c d : Poly) : Poly := subP (mulP a d) (mulP b c)

def jacobianDet (p q r : Poly) : Poly :=
  let px := derivative .X p
  let py := derivative .Y p
  let pz := derivative .Z p
  let qx := derivative .X q
  let qy := derivative .Y q
  let qz := derivative .Z q
  let rx := derivative .X r
  let ry := derivative .Y r
  let rz := derivative .Z r
  addP (subP (mulP px (minor qy qz ry rz)) (mulP py (minor qx qz rx rz)))
       (mulP pz (minor qx qy rx ry))

def sumOfSquares : Poly :=
  sq h ++ sq (rotate h) ++ sq (rotate (rotate h)) ++
  monomial 2 2 2 (integer 20)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
theorem jacobian_sos_coefficients :
    collect (addP (jacobianDet f (rotate f) (rotate (rotate f)))
                  (scale (integer 27) sumOfSquares)) = [] := by decide

#print axioms jacobian_sos_coefficients

end Blekherman73

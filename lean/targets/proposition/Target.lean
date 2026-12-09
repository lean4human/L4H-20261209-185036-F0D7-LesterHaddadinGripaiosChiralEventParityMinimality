import Mathlib

/-- Four ordered momenta p, q, a, b with the energy in component zero. -/
abbrev ParityMinimalityEvent := Fin 4 → Fin 4 → ℝ

noncomputable def parityMinimalityMetric : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![1, -1, -1, -1]

noncomputable def parityMinimalityDot (x y : Fin 4 → ℝ) : ℝ :=
  x 0 * y 0 - x 1 * y 1 - x 2 * y 2 - x 3 * y 3

def parityMinimalityForwardCone : Set (Fin 4 → ℝ) := {x |
  0 ≤ x 0 ∧ x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 ≤ x 0 ^ 2}

/-- The proper orthochronous Lorentz transformations for signature (+, -, -, -). -/
def parityMinimalityProperOrthochronous : Set (Matrix (Fin 4) (Fin 4) ℝ) := {lam |
  lam.transpose * parityMinimalityMetric * lam = parityMinimalityMetric ∧
    Matrix.det lam = 1 ∧ 0 < lam 0 0}

noncomputable def parityMinimalityReverseMomentum (x : Fin 4 → ℝ) : Fin 4 → ℝ :=
  ![x 0, -x 1, -x 2, -x 3]

noncomputable def parityMinimalityReverse (x : ParityMinimalityEvent) : ParityMinimalityEvent :=
  ![parityMinimalityReverseMomentum (x 0), parityMinimalityReverseMomentum (x 1),
  parityMinimalityReverseMomentum (x 2), parityMinimalityReverseMomentum (x 3)]

/-- One Lorentz transformation on every momentum and independent permutations of the two pairs. -/
noncomputable def parityMinimalityAct (lam : Matrix (Fin 4) (Fin 4) ℝ)
    (sigma tau : Equiv.Perm (Fin 2)) (x : ParityMinimalityEvent) : ParityMinimalityEvent :=
  ![Matrix.mulVec lam (x (Fin.castAdd 2 (sigma 0))),
    Matrix.mulVec lam (x (Fin.castAdd 2 (sigma 1))),
    Matrix.mulVec lam (x (Fin.natAdd 2 (tau 0))),
    Matrix.mulVec lam (x (Fin.natAdd 2 (tau 1)))]

def parityMinimalityChiral (x : ParityMinimalityEvent) : Prop :=
  ¬ ∃ lam ∈ parityMinimalityProperOrthochronous, ∃ sigma tau,
      parityMinimalityAct lam sigma tau x = parityMinimalityReverse x

def parityMinimalityAllEvents : Set ParityMinimalityEvent :=
  {x | ∀ i, x i ∈ parityMinimalityForwardCone}

/-- The collision subdomain cut out by the strict Minkowski Gram inequality. -/
def parityMinimalityCollisionEvents : Set ParityMinimalityEvent := {x |
  x ∈ parityMinimalityAllEvents ∧ parityMinimalityDot (x 0) (x 0) * parityMinimalityDot (x 1) (x 1) <
    parityMinimalityDot (x 0) (x 1) ^ 2}

def parityMinimalityAdmissible (om : Set ParityMinimalityEvent)
    (f : ParityMinimalityEvent → ℝ) : Prop :=
  ContinuousOn f om ∧
    (∀ x ∈ om, ∀ lam ∈ parityMinimalityProperOrthochronous, ∀ sigma tau,
      f (parityMinimalityAct lam sigma tau x) = f x) ∧
    (∀ x ∈ om, f (parityMinimalityReverse x) = -f x)

/-- On either domain, every admissible pair has a common zero at a chiral event. -/
def wishpool_target_prop : Prop :=
  ∀ om ∈ ({parityMinimalityAllEvents, parityMinimalityCollisionEvents} : Set (Set ParityMinimalityEvent)),
    ∀ f₁ f₂, parityMinimalityAdmissible om f₁ → parityMinimalityAdmissible om f₂ →
      ∃ x ∈ om, parityMinimalityChiral x ∧ f₁ x = 0 ∧ f₂ x = 0

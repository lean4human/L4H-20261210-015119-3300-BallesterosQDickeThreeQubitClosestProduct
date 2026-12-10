import Mathlib

noncomputable def QDickeClosestProductTarget.dicke1 (q : ℝ) : EuclideanSpace ℂ (Fin 2 × Fin 2 × Fin 2) :=
  WithLp.toLp 2 fun p =>
    (if p = (0, 0, 1) then (Real.sqrt q : ℂ)
     else if p = (0, 1, 0) then 1
     else if p = (1, 0, 0) then (Real.sqrt q : ℂ)⁻¹ else 0) /
      (Real.sqrt (q + 1 + q⁻¹) : ℂ)

noncomputable def QDickeClosestProductTarget.dicke2 (q : ℝ) : EuclideanSpace ℂ (Fin 2 × Fin 2 × Fin 2) :=
  WithLp.toLp 2 fun p =>
    (if p = (0, 1, 1) then (Real.sqrt q : ℂ)
     else if p = (1, 0, 1) then 1
     else if p = (1, 1, 0) then (Real.sqrt q : ℂ)⁻¹ else 0) /
      (Real.sqrt (q + 1 + q⁻¹) : ℂ)

noncomputable def QDickeClosestProductTarget.symQ (q : ℝ) : Submodule ℂ (EuclideanSpace ℂ (Fin 2 × Fin 2 × Fin 2)) :=
  Submodule.span ℂ {EuclideanSpace.single (0, 0, 0) 1,
    QDickeClosestProductTarget.dicke1 q, QDickeClosestProductTarget.dicke2 q, EuclideanSpace.single (1, 1, 1) 1}

noncomputable def QDickeClosestProductTarget.prod (a b c : EuclideanSpace ℂ (Fin 2)) :
    EuclideanSpace ℂ (Fin 2 × Fin 2 × Fin 2) :=
  WithLp.toLp 2 fun p => a p.1 * b p.2.1 * c p.2.2

def QDickeClosestProductTarget.IsClosestProduct (q : ℝ) (a b c : EuclideanSpace ℂ (Fin 2)) : Prop :=
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ ‖c‖ = 1 ∧
    ∀ a' b' c' : EuclideanSpace ℂ (Fin 2), ‖a'‖ = 1 → ‖b'‖ = 1 → ‖c'‖ = 1 →
      ‖inner ℂ (QDickeClosestProductTarget.dicke1 q) (QDickeClosestProductTarget.prod a' b' c')‖ ≤
        ‖inner ℂ (QDickeClosestProductTarget.dicke1 q) (QDickeClosestProductTarget.prod a b c)‖

def wishpool_target_prop : Prop :=
  ∀ q : ℝ, 0 < q → ∃ a b c,
    QDickeClosestProductTarget.IsClosestProduct q a b c ∧
      QDickeClosestProductTarget.prod a b c ∈ QDickeClosestProductTarget.symQ q

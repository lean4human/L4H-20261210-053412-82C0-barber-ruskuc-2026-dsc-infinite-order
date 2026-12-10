import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (G : Type) (group : Group G),
    letI := group
    (∀ R : G → G → Prop,
      (∀ x : G, R x x) →
      (∀ ⦃x y u v : G⦄, R x y → R u v → R (x * u) (y * v)) →
      Equivalence R) ∧
    ∃ g : G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1

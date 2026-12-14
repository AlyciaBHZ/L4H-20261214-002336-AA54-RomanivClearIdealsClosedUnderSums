import Mathlib

universe u

def romanivIsClearElement {T : Type u} [Ring T] (a : T) : Prop :=
  ∃ (r : T) (s v : Tˣ), a = r + (s : T) ∧ r = r * (v : T) * r

def romanivIsClearIdeal {T : Type u} [Ring T] (P : TwoSidedIdeal T) : Prop :=
  ∀ a ∈ P, romanivIsClearElement a

def wishpool_target_prop : Prop :=
  ∀ (T : Type u) [Ring T] [Nontrivial T] (P₁ P₂ : TwoSidedIdeal T),
    romanivIsClearIdeal P₁ → romanivIsClearIdeal P₂ →
      romanivIsClearIdeal (P₁ ⊔ P₂)

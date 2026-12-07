import Mathlib

/-- The length-`n` factor beginning at index `i` of a one-sided infinite word. -/
def ReflectionComplexity.factor {A : Type*} (x : ℕ → A) (n i : ℕ) : Fin n → A :=
  fun k => x (i + k)

/-- The distinct length-`n` factors that occur in the word. -/
noncomputable def ReflectionComplexity.factors {A : Type*} [Fintype A] (x : ℕ → A) (n : ℕ) :
    Finset (Fin n → A) := by
  classical
  exact Finset.univ.filter fun w => ∃ i, w = ReflectionComplexity.factor x n i

def ReflectionComplexity.reflectivelyEquivalent {A : Type*} {n : ℕ} (u v : Fin n → A) : Prop :=
  v = u ∨ v = u ∘ Fin.rev

noncomputable def ReflectionComplexity.factorComplexity {A : Type*} [Fintype A] (x : ℕ → A) (n : ℕ) : ℕ :=
  (ReflectionComplexity.factors x n).card

/-- Count reflection classes of the occurring factors. -/
noncomputable def ReflectionComplexity.reflectionComplexity {A : Type*} [Fintype A] (x : ℕ → A) (n : ℕ) : ℕ :=
  Nat.card (Quot (fun u v : ↥(ReflectionComplexity.factors x n) =>
    ReflectionComplexity.reflectivelyEquivalent u.val v.val))

/-- Conjecture 28, boundedness of the signed first difference. -/
def wishpool_target_prop : Prop :=
  ∀ (A : Type) [Fintype A] (x : ℕ → A),
    (∃ C : ℕ, ∀ n : ℕ, ReflectionComplexity.factorComplexity x n ≤ C * (n + 1)) →
      ∃ B : ℕ, ∀ n : ℕ,
        Int.natAbs ((ReflectionComplexity.reflectionComplexity x (n + 1) : ℤ) -
          (ReflectionComplexity.reflectionComplexity x n : ℤ)) ≤ B

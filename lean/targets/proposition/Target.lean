import Mathlib

open scoped BigOperators ComplexOrder Kronecker

abbrev DMSMatrixMap (a b : ℕ) :=
  Matrix (Fin a) (Fin a) ℂ →ₗ[ℂ] Matrix (Fin b) (Fin b) ℂ

/-- Left amplification by the identity on the first factor, in product-index order. -/
noncomputable def dmsAmplify {a b : ℕ} (k : ℕ) (Φ : DMSMatrixMap a b)
    (X : Matrix (Fin k × Fin a) (Fin k × Fin a) ℂ) :
    Matrix (Fin k × Fin b) (Fin k × Fin b) ℂ :=
  fun p q => ∑ i : Fin a, ∑ j : Fin a,
    Φ (Matrix.single i j 1) p.2 q.2 * X (p.1, i) (q.1, j)

/-- The cone of finite sums of Kronecker products of positive semidefinite matrices. -/
def dmsSeparable {m n : ℕ} (W : Matrix (Fin m × Fin n) (Fin m × Fin n) ℂ) : Prop :=
  ∃ (r : ℕ) (A : Fin r → Matrix (Fin m) (Fin m) ℂ) (B : Fin r → Matrix (Fin n) (Fin n) ℂ),
    (∀ i, (A i).PosSemidef ∧ (B i).PosSemidef) ∧
      W = ∑ i : Fin r, A i ⊗ₖ B i

def dmsIsPositiveAmplification {a b : ℕ} (k : ℕ) (Φ : DMSMatrixMap a b) : Prop :=
  ∀ ⦃X : Matrix (Fin k × Fin a) (Fin k × Fin a) ℂ⦄,
    X.PosSemidef → (dmsAmplify k Φ X).PosSemidef

/-- Definition 3.1 with k = 2. -/
def dmsIsTwoEntanglementBreaking {a b : ℕ} (Φ : DMSMatrixMap a b) : Prop :=
  dmsIsPositiveAmplification 2 Φ ∧
    ∀ X : Matrix (Fin 2 × Fin a) (Fin 2 × Fin a) ℂ,
      X.PosSemidef → dmsSeparable (dmsAmplify 2 Φ X)

/-- A sum of a completely positive map and a completely copositive map. -/
def dmsIsDecomposable {a b : ℕ} (Φ : DMSMatrixMap a b) : Prop :=
  ∃ P Q : DMSMatrixMap a b,
    (∀ k : ℕ, 0 < k → dmsIsPositiveAmplification k P) ∧
    (∀ k : ℕ, 0 < k →
      dmsIsPositiveAmplification k
        ((Matrix.transposeLinearEquiv (Fin b) (Fin b) ℂ ℂ).toLinearMap.comp Q)) ∧
    Φ = P + Q

/-- The affirmative statement of Devendra–Mallick–Sumesh, Open Problem 1. -/
def wishpool_target_prop : Prop :=
  ∀ (a b : ℕ), 0 < a → 0 < b →
    ∀ Φ : DMSMatrixMap a b, dmsIsTwoEntanglementBreaking Φ → dmsIsDecomposable Φ

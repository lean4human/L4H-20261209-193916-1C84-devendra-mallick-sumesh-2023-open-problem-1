-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.EntanglementBreaking.DevendraMallickSumeshOpenProblemOne

open D5.S3.Quantum.Entanglement.EntanglementBreaking
  (amplify amplify_apply claim IsKEB IsDecomposable devendraMallickSumesh_openProblem1_refuted)
open D5.S3.Resource.CompositeCones (separableCone)

private theorem dmsAmplify_eq_amplify {a b : ℕ} (k : ℕ) (Φ : DMSMatrixMap a b)
    (X : Matrix (Fin k × Fin a) (Fin k × Fin a) ℂ) :
    dmsAmplify k Φ X = amplify k Φ X := by
  ext ⟨p, u⟩ ⟨q, v⟩
  rw [amplify_apply] <;> rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, dmsIsTwoEntanglementBreaking, IsKEB,
    dmsIsDecomposable, IsDecomposable, dmsIsPositiveAmplification,
    D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf.MatrixMap.IsPositive,
    dmsAmplify_eq_amplify, dmsSeparable, separableCone] using
    devendraMallickSumesh_openProblem1_refuted

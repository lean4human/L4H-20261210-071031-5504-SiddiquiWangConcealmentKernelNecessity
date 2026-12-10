-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.QuantumChannels.ConcealmentKernelNecessityRefutation

open scoped BigOperators ComplexOrder MatrixOrder
open Matrix
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf
open D5.S3.Quantum.QuantumChannels.ConcealmentKernelNecessityRefutation
  (AdjointKernel Compatible Concealed IsPOVM dual_kraus)

private theorem concealment_matches {din dout : ℕ} {κ Ω Λ : Type}
    [Fintype κ] [Fintype Ω] [Fintype Λ]
    (K : κ → Matrix (Fin dout) (Fin din) ℂ) (T : Set (Matrix (Fin din) (Fin din) ℂ))
    (M : Ω → Matrix (Fin dout) (Fin dout) ℂ)
    (N : Λ → Matrix (Fin dout) (Fin dout) ℂ) :
    concealmentKernelConcealed K T M N ↔ Concealed (MatrixMap.of_kraus K K) T M N := by
  simp only [concealmentKernelConcealed, Concealed, concealmentKernelCompatible, Compatible,
    concealmentKernelPOVM, IsPOVM, concealmentKernelChannel, MatrixMap.of_kraus,
    LinearMap.sum_apply, LinearMap.coe_mk, AddHom.coe_mk]

private theorem kernel_matches {din dout : ℕ} {κ : Type} [Fintype κ]
    (K : κ → Matrix (Fin dout) (Fin din) ℂ) :
    concealmentKernelAdjoint K = AdjointKernel (MatrixMap.of_kraus K K) := by
  apply Set.ext
  intro A
  change (A.IsHermitian ∧ (∑ j, (K j)ᴴ * A * K j) = 0) ↔
    (A.IsHermitian ∧ (MatrixMap.of_kraus K K).dual A = 0)
  rw [dual_kraus]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro necessity
  apply D5.S3.Quantum.QuantumChannels.ConcealmentKernelNecessityRefutation.result
  intro din dout κ₁ κ₂ _ _ K₁ K₂ hK₁ hK₂ T hT equivalent
  have same := necessity din din dout κ₁ κ₂ K₁ K₂ hK₁ hK₂ T T hT hT (by
    intro Ω Λ _ _ M N hM hN
    exact (concealment_matches K₁ T M N).trans
      ((equivalent Ω Λ M N hM hN).trans (concealment_matches K₂ T M N).symm))
  rw [kernel_matches K₁, kernel_matches K₂] at same
  exact same

import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder
open Matrix

def concealmentKernelPOVM {d : ℕ} {Ω : Type} [Fintype Ω]
    (M : Ω → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, (M a).PosSemidef) ∧ ∑ a, M a = 1

def concealmentKernelCompatible {d : ℕ} {Ω Λ : Type} [Fintype Ω] [Fintype Λ]
    (M : Ω → Matrix (Fin d) (Fin d) ℂ) (N : Λ → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  concealmentKernelPOVM M ∧ concealmentKernelPOVM N ∧
    ∃ J : Ω × Λ → Matrix (Fin d) (Fin d) ℂ,
      concealmentKernelPOVM J ∧
        (∀ a, ∑ b, J (a, b) = M a) ∧ (∀ b, ∑ a, J (a, b) = N b)

def concealmentKernelTomography {d : ℕ} (T : Set (Matrix (Fin d) (Fin d) ℂ)) : Prop :=
  (∀ ρ ∈ T, ρ.PosSemidef ∧ trace ρ = 1) ∧
    Submodule.span ℝ T = selfAdjoint.submodule ℝ (Matrix (Fin d) (Fin d) ℂ)

noncomputable def concealmentKernelChannel {din dout : ℕ} {κ : Type} [Fintype κ]
    (K : κ → Matrix (Fin dout) (Fin din) ℂ) (ρ : Matrix (Fin din) (Fin din) ℂ) :
    Matrix (Fin dout) (Fin dout) ℂ :=
  ∑ j, K j * ρ * (K j)ᴴ

def concealmentKernelConcealed {din dout : ℕ} {κ Ω Λ : Type}
    [Fintype κ] [Fintype Ω] [Fintype Λ]
    (K : κ → Matrix (Fin dout) (Fin din) ℂ) (T : Set (Matrix (Fin din) (Fin din) ℂ))
    (M : Ω → Matrix (Fin dout) (Fin dout) ℂ)
    (N : Λ → Matrix (Fin dout) (Fin dout) ℂ) : Prop :=
  ∃ F : Ω → Matrix (Fin dout) (Fin dout) ℂ,
  ∃ G : Λ → Matrix (Fin dout) (Fin dout) ℂ,
    concealmentKernelCompatible F G ∧
      (∀ ρ ∈ T, ∀ a,
        trace (F a * concealmentKernelChannel K ρ) =
          trace (M a * concealmentKernelChannel K ρ)) ∧
      (∀ ρ ∈ T, ∀ b,
        trace (G b * concealmentKernelChannel K ρ) =
          trace (N b * concealmentKernelChannel K ρ))

def concealmentKernelAdjoint {din dout : ℕ} {κ : Type} [Fintype κ]
    (K : κ → Matrix (Fin dout) (Fin din) ℂ) : Set (Matrix (Fin dout) (Fin dout) ℂ) :=
  {A | A.IsHermitian ∧ (∑ j, (K j)ᴴ * A * K j) = 0}

def wishpool_target_prop : Prop :=
  ∀ (din₁ din₂ dout : ℕ) (κ₁ κ₂ : Type) [Fintype κ₁] [Fintype κ₂]
    (K₁ : κ₁ → Matrix (Fin dout) (Fin din₁) ℂ)
    (K₂ : κ₂ → Matrix (Fin dout) (Fin din₂) ℂ),
    (∑ j, (K₁ j)ᴴ * K₁ j) = 1 → (∑ j, (K₂ j)ᴴ * K₂ j) = 1 →
    ∀ (T₁ : Set (Matrix (Fin din₁) (Fin din₁) ℂ))
      (T₂ : Set (Matrix (Fin din₂) (Fin din₂) ℂ)),
    concealmentKernelTomography T₁ → concealmentKernelTomography T₂ →
    (∀ (Ω Λ : Type) [Fintype Ω] [Fintype Λ]
      (M : Ω → Matrix (Fin dout) (Fin dout) ℂ)
      (N : Λ → Matrix (Fin dout) (Fin dout) ℂ),
      concealmentKernelPOVM M → concealmentKernelPOVM N →
      (concealmentKernelConcealed K₁ T₁ M N ↔ concealmentKernelConcealed K₂ T₂ M N)) →
    concealmentKernelAdjoint K₁ = concealmentKernelAdjoint K₂

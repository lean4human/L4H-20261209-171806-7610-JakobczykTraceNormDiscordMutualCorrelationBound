import Mathlib

open Matrix
open scoped Kronecker ComplexOrder Matrix.Norms.L2Operator

abbrev JakobczykQubit := Matrix (Fin 2) (Fin 2) ℂ
abbrev JakobczykTwoQubit := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

/-- The unread rank-one projective measurement on the first qubit in the columns of U. -/
noncomputable def jakobczykMeasuredState (U : JakobczykQubit)
    (ρ : JakobczykTwoQubit) : JakobczykTwoQubit :=
  let P (k : Fin 2) :=
    (U * Matrix.single k k 1 * Uᴴ) ⊗ₖ (1 : JakobczykQubit)
  ∑ k : Fin 2, P k * ρ * P k

/-- The trace norm of a two-qubit operator. -/
noncomputable def jakobczykTraceNorm (M : JakobczykTwoQubit) : ℝ :=
  open MatrixOrder in
  RCLike.re (CFC.sqrt (Mᴴ * M)).trace

/-- The one-sided trace-norm geometric discord with the measurement on subsystem A. -/
noncomputable def jakobczykTraceNormDiscord (ρ : JakobczykTwoQubit) : ℝ :=
  sInf ((fun U => jakobczykTraceNorm (ρ - jakobczykMeasuredState U ρ)) ''
    (Matrix.unitaryGroup (Fin 2) ℂ : Set JakobczykQubit))

noncomputable def jakobczykLocalCovariance (ρ : JakobczykTwoQubit)
    (a b : JakobczykQubit) : ℂ :=
  Matrix.trace (ρ * (a ⊗ₖ b)) -
    Matrix.trace (ρ * (a ⊗ₖ (1 : JakobczykQubit))) *
      Matrix.trace (ρ * ((1 : JakobczykQubit) ⊗ₖ b))

/-- Maximal mutual correlation over the two local operator-norm unit spheres. -/
noncomputable def jakobczykMaximalMutualCorrelation (ρ : JakobczykTwoQubit) : ℝ :=
  sSup {r | ∃ a b : JakobczykQubit, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧
    r = ‖jakobczykLocalCovariance ρ a b‖}

/-- The conjecture in the final paragraph of the introduction to arXiv:1607.06585v1. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : JakobczykTwoQubit, ρ.PosSemidef → Matrix.trace ρ = 1 →
    jakobczykTraceNormDiscord ρ ≤ jakobczykMaximalMutualCorrelation ρ

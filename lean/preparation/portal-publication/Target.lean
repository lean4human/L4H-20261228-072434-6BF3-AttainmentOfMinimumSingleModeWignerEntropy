import Mathlib.MeasureTheory.Function.LpSpace.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

abbrev WMEnsemble := ℕ → ℝ → ℂ

def wmNormalized (u : WMEnsemble) : Prop :=
  (∀ j, MeasureTheory.MemLp (u j) 2 MeasureTheory.volume) ∧
  HasSum (fun j => MeasureTheory.integral MeasureTheory.volume
    (fun t : ℝ => ‖u j t‖ ^ 2)) (1 : ℝ)

noncomputable def wmParity (f : ℝ → ℂ) (z : ℝ × ℝ) : ℝ :=
  Complex.re (MeasureTheory.integral MeasureTheory.volume (fun t : ℝ =>
    star (f t) * Complex.exp (Complex.I * ((2 * z.2 * (t - z.1) : ℝ) : ℂ)) *
      f (2 * z.1 - t)))

noncomputable def wmDensity (u : WMEnsemble) (z : ℝ × ℝ) : ℝ :=
  (∑' j, wmParity (u j) z) / Real.pi

def wmAdmissible (u : WMEnsemble) : Prop :=
  wmNormalized u ∧ ∀ z, 0 ≤ wmDensity u z

noncomputable def wmEntropy (u : WMEnsemble) : ENNReal :=
  MeasureTheory.lintegral MeasureTheory.volume (fun z : ℝ × ℝ =>
    ENNReal.ofReal (-(wmDensity u z) * Real.log (wmDensity u z)))

def wishpool_target_prop : Prop :=
  ∃ u : WMEnsemble, wmAdmissible u ∧
    ∀ v : WMEnsemble, wmAdmissible v → wmEntropy u ≤ wmEntropy v

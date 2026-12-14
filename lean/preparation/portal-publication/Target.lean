import Mathlib

def wishpool_target_prop : Prop := (
∃ C : ℝ, 0 < C ∧
  ∀ A : Set (EuclideanSpace ℝ (Fin 2)),
    MeasureTheory.NullMeasurableSet A MeasureTheory.MeasureSpace.volume →
    ENNReal.ofReal C < MeasureTheory.MeasureSpace.volume A →
    ∃ p q r : EuclideanSpace ℝ (Fin 2),
      p ∈ A ∧ q ∈ A ∧ r ∈ A ∧
        abs ((p 0 - r 0) * (q 1 - r 1) - (q 0 - r 0) * (p 1 - r 1)) / 2 = 1
)

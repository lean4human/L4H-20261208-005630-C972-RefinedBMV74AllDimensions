import Mathlib

open scoped Matrix.Norms.L2Operator

/-- Each Boolean list represents one word, with true for A and false for B. -/
def hagele74Words : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hagele74Words 0 b).map (false :: ·)
  | a + 1, 0 => (hagele74Words a 0).map (true :: ·)
  | a + 1, b + 1 =>
      (hagele74Words a (b + 1)).map (true :: ·) ++
        (hagele74Words (a + 1) b).map (false :: ·)

/-- Multiply the letters in order, with the identity for the empty word. -/
def hagele74WordProduct {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hagele74WordProduct A B w
  | false :: w => B * hagele74WordProduct A B w

/-- The left inequality in Hägele's (1) for seven A's and four B's. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (H K : Matrix (Fin d) (Fin d) ℂ), H.IsHermitian → K.IsHermitian →
    (Matrix.trace (NormedSpace.exp ((7 : ℝ) • H + (4 : ℝ) • K))).re ≤
      ((hagele74Words 7 4).map (fun w =>
        (Matrix.trace (hagele74WordProduct (NormedSpace.exp H) (NormedSpace.exp K) w)).re)).sum /
        330

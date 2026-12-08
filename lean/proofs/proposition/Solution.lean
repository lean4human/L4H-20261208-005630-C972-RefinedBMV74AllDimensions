-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Quantum.Analysis.RefinedBMV67

open Matrix NormedSpace
open scoped Matrix.Norms.L2Operator

private theorem words_eq (a b : ℕ) : hagele74Words a b = RefinedBMV.balancedWords a b := by
  fun_induction hagele74Words a b <;> simp_all only [RefinedBMV.balancedWords]

private theorem wordProduct_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ)
    (w : List Bool) : hagele74WordProduct A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp only [hagele74WordProduct, RefinedBMV.evalWord, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro d H K hH hK
  rw [words_eq]
  simp only [wordProduct_eq]
  apply (le_div_iff₀ (by norm_num : (0 : ℝ) < 330)).2
  rw [mul_comm]
  exact RefinedBMV.exponential_bound74 H K hH hK

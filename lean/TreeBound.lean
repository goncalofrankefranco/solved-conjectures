import Mathlib

namespace Conjectures

-- If e is the least parameter at which the eigenvalue condition holds,
-- these are exactly the two sufficient inequalities in the written proof.
theorem tree_crossing_bound (n δ b e₀ : ℝ) (hn : 0 < n) (hδ : 0 < δ)
    (hb : δ ≤ b) (P : ℝ → Prop) (he : 0 ≤ e₀) (hp : P e₀)
    (hmin : ∀ e, 0 ≤ e → P e → e₀ ≤ e)
    (upper : ∀ e, 0 ≤ e → e ≤ 1/4 → 2/n-b*e+4*e^2 ≤ 0 → P e)
    (lower : ∀ e, 0 ≤ e → e ≤ 1/4 → 8*e^2 < 2/n-b*e → ¬ P e)
    (large : 2/(n*b) + 64/(δ^3*n^2) ≤ 3/(n*δ))
    (small : 3/(n*δ) ≤ 1/4) :
    |e₀ - 2/(n*b)| ≤ 64/(δ^3*n^2) := by
  classical
  have bpos : 0 < b := lt_of_lt_of_le hδ hb
  let s := 2/(n*b)
  let t := 64/(δ^3*n^2)
  have hs : 0 < s := by dsimp [s]; positivity
  have ht : 0 < t := by dsimp [t]; positivity
  have heq : b*s = 2/n := by dsimp [s]; field_simp
                                          <;> ring
  have hrad : 64/(δ^2*n^2) ≤ b*t := by
    calc
      _ = δ*t := by dsimp [t]; field_simp; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hb ht.le
  have square (e : ℝ) (h : 0 ≤ e) (bound : e ≤ 3/(n*δ)) :
      e^2 ≤ 9/(δ^2*n^2) := by
    calc
      _ ≤ (3/(n*δ))^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr bound) (by linarith : 0 ≤ 3/(n*δ)+e)]
      _ = _ := by field_simp; ring
  have budget : 0 < 1/(δ^2*n^2) := by positivity
  have good : P (s+t) := by
    apply upper _ (by positivity) (large.trans small)
    have hsq := square (s+t) (by positivity) large
    rw [← heq]
    change b*s-b*(s+t)+4*(s+t)^2 ≤ 0
    simp only [div_eq_mul_inv] at hsq hrad budget
    nlinarith only [hsq,hrad,budget]
  change |e₀-s| ≤ t
  apply abs_le.mpr
  constructor
  · apply le_of_not_gt
    intro fail
    have hlt : e₀ < s-t := by linarith
    have bound : e₀ ≤ 2/(n*δ) := by
      have : s ≤ 2/(n*δ) := by dsimp [s]; apply div_le_div_of_nonneg_left (by norm_num) (by positivity); gcongr
      linarith
    have hsq : e₀^2 ≤ 4/(δ^2*n^2) := by
      calc
        _ ≤ (2/(n*δ))^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr bound) (by linarith : 0 ≤ 2/(n*δ)+e₀)]
        _ = _ := by field_simp; ring
    apply (lower e₀ he (by change s+t ≤ _ at large; linarith only [hlt,ht,large,small]) (by
      rw [← heq]
      simp only [div_eq_mul_inv] at hsq hrad budget
      nlinarith only [hsq,hrad,budget,mul_pos bpos (sub_pos.mpr hlt)])) hp
  · have := hmin (s+t) (by positivity) good
    change e₀ - s ≤ t
    linarith
end Conjectures

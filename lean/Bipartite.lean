import Mathlib.Tactic

namespace Bipartite
-- Domination polynomial of K_{a,b}: mixed subsets plus either entire part.
def D (a b : ℕ) (x : ℝ) := ((1+x)^a-1)*((1+x)^b-1)+x^a+x^b

theorem even_parts_no_negative_root {a b : ℕ} {t : ℝ} (ht : 0 < t) :
    0 < D (2*a) (2*b) (-t) := by
  have iden (x : ℝ) (k : ℕ) : x^(2*k) = (x^2)^k := pow_mul x 2 k
  simp only [D,iden]
  have pos : 0 < ((-t)^2)^a := pow_pos (sq_pos_of_ne_zero (neg_ne_zero.mpr ht.ne')) _
  have pos' : 0 < ((-t)^2)^b := pow_pos (sq_pos_of_ne_zero (neg_ne_zero.mpr ht.ne')) _
  by_cases h : (1 + -t)^2 ≤ 1
  · have f (k : ℕ) : ((1 + -t)^2)^k ≤ 1 := pow_le_one₀ (sq_nonneg _) h
    linarith [mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr (f a)) (sub_nonpos.mpr (f b))]
  · have f (k : ℕ) : 1 ≤ ((1 + -t)^2)^k := one_le_pow₀ (by linarith)
    linarith [mul_nonneg (sub_nonneg.mpr (f a)) (sub_nonneg.mpr (f b))]

theorem star_eq (a : ℕ) (x : ℝ) : D a 1 x = x*(1+x)^a+x^a := by
  simp [D]; ring

-- The sign-change argument for odd parts uses positivity of the coefficients
-- of L_m=(1+x)^m-1-x^m. Every coefficient in this middle sum is nonnegative.
theorem middle_nonneg {t : ℝ} (ht : 0 ≤ t) {m : ℕ} (hm : 0 < m) :
    0 ≤ (1+t)^m - 1 - t^m := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ (1+t) (k+1), pow_succ t (k+1)]
    have h := mul_nonneg (ih (Nat.succ_pos _)) ht
    have h' : 1 ≤ (1+t)^(k+1) := one_le_pow₀ (by linarith)
    change 0 ≤ ((1+t)^(k+1)-1-t^(k+1))*t at h
    nlinarith only [h,ht,h']
end Bipartite

import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

noncomputable section
namespace Bala

-- The rising product t(t+1)...(t+m-1).
def rising (t : ℝ) : ℕ → ℝ
  | 0 => 1
  | m+1 => rising t m * (t+m)

theorem rising_pos {t : ℝ} (ht : 0 < t) (m : ℕ) : 0 < rising t m := by
  induction m with
  | zero => simp [rising]
  | succ m ih => simp only [rising]; positivity

theorem shift (t : ℝ) (m : ℕ) : t * rising (t+1) m = rising t m * (t+m) := by
  induction m with
  | zero => simp [rising]
  | succ m ih =>
    simp only [rising,Nat.cast_succ]
    linear_combination (t+1+(m:ℝ))*ih

theorem telescope {t : ℝ} (ht : 0 < t) {m : ℕ} (hm : 0 < m) :
    1/rising t (m+1) = (1/rising t m - 1/rising (t+1) m)/m := by
  have a := (rising_pos ht m).ne'
  have b := (rising_pos (by linarith : 0 < t+1) m).ne'
  have c : t+(m:ℝ) ≠ 0 := by positivity
  have d : (m:ℝ) ≠ 0 := by positivity
  have f := shift t m
  simp only [rising]
  field_simp [a,b,c,d]
  nlinarith [congrArg (fun v : ℝ => v * rising t m) f,
             congrArg (fun v : ℝ => v * rising (t+1) m) f]

-- Finite algebra after the two tail recurrences in the written proof.
def H (m : ℕ) : ℝ := ∑ i ∈ Finset.range m, (1 : ℝ) / ((i:ℝ)+1)^2
def oddSum (k : ℕ) : ℝ := ∑ i ∈ Finset.range (k+1), (1 : ℝ)/(2*(i:ℝ)+1)^2

theorem odd_correction (A B : ℕ → ℝ) (z : ℝ) (a0 : A 0 = z) (b0 : B 0 = z)
    (ha : ∀ m : ℕ, A (m+1)+A m = 2/((m:ℝ)+1)^2)
    (hb : ∀ m : ℕ, B m-B (m+1) = 1/((m:ℝ)+1)^2) (k : ℕ) :
    H (2*k+1)+A (2*k+1)-B (2*k+1) = 4*oddSum k - 2*z := by
  induction k with
  | zero =>
    simp [H,oddSum] at *
    have h := ha 0
    have j := hb 0
    simp [a0,b0] at h j
    linarith
  | succ k ih =>
    have a := ha (2*k+1)
    have b := ha (2*k+2)
    have c := hb (2*k+1)
    have d := hb (2*k+2)
    simp only [H,oddSum] at ih ⊢
    rw [show 2*(k+1)+1 = (2*k+1)+1+1 by omega, Finset.sum_range_succ,
        Finset.sum_range_succ (n := 2*k+1), Finset.sum_range_succ (n := k+1)]
    push_cast at *
    ring_nf at *
    linarith
end Bala

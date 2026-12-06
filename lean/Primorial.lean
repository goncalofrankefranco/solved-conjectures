import Mathlib
import Mathlib.NumberTheory.Primorial

set_option maxRecDepth 20000
set_option maxHeartbeats 6000000
namespace PrimorialCounterexample

def p : ℕ := 43_054_087
def q : ℕ := 2_380_299_617
def N : ℕ := 9 * p * q

/-- The arithmetic derivative is the sum of `n / r` over prime factors `r`,
    with multiplicity. -/
def arithmeticDerivative (n : ℕ) : ℕ :=
  (n.primeFactorsList.map (n / ·)).sum

theorem p_prime : Nat.Prime p := by
  change Nat.Prime 43_054_087
  norm_num1

-- A balanced conjunction keeps kernel reduction shallow.
private def clearBlock (n : ℕ) : ℕ → ℕ → Bool
  | 0, lo => n % lo != 0
  | k+1, lo => clearBlock n k lo && clearBlock n k (lo + 2^k)

private theorem clear_sound {n k lo m : ℕ} (ok : clearBlock n k lo = true)
    (left : lo ≤ m) (right : m < lo + 2^k) : n % m ≠ 0 := by
  induction k generalizing lo with
  | zero =>
    simp at right
    have : m = lo := by omega
    simpa [this,clearBlock] using ok
  | succ k ih =>
    simp only [clearBlock,Bool.and_eq_true] at ok
    rw [pow_succ] at right
    by_cases h : m < lo+2^k
    · exact ih ok.1 left h
    · exact ih ok.2 (by omega) (by omega)

theorem q_prime : Nat.Prime q := by
  apply Nat.prime_def_le_sqrt.mpr
  refine ⟨by decide, ?_⟩
  intro m hm hmax
  have limit : Nat.sqrt q < 65536 := Nat.sqrt_lt.mpr (by decide)
  have ok : clearBlock q 16 2 = true := by decide +kernel
  have h := clear_sound (m := m) ok hm (by norm_num; omega)
  exact fun dv => h (Nat.mod_eq_zero_of_dvd dv)

theorem factors_N : List.Perm [3, 3, p, q] N.primeFactorsList := by
  apply Nat.primeFactorsList_unique
  · norm_num [N, p, q]
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · norm_num1
    · norm_num1
    · exact p_prime
    · exact q_prime

theorem primorial_47_value : primorial 47 = 614_889_782_588_491_410 := by
  decide +kernel

theorem derivative_N : arithmeticDerivative N = primorial 47 := by
  unfold arithmeticDerivative
  have hperm := factors_N.map (fun r : ℕ => N / r)
  rw [← hperm.sum_eq]
  rw [primorial_47_value]
  norm_num [N, p, q]

theorem witness : 9 < N ∧ 3 ∣ N ∧ arithmeticDerivative N = primorial 47 := by
  refine ⟨?_, ?_, derivative_N⟩
  · norm_num [N, p, q]
  · refine ⟨3 * p * q, ?_⟩
    simp only [N]
    ring

end PrimorialCounterexample

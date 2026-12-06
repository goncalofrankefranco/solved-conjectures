import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic

namespace Conjectures
open Polynomial

-- Undirected adjacency, indexed by the larger endpoint.
def earlier : Nat → List Nat
  | 5 => [0]
  | 6 => [0, 1]
  | 7 => [1, 2]
  | 8 => [0, 1, 2, 3, 4, 5, 7]
  | _ => []

def dominates (mask : Nat) : Bool :=
  (List.range 9).all fun v => (List.range 9).any fun w =>
    mask.testBit w && (v == w || (earlier (max v w)).contains (min v w))

def domCounts : List Nat := (List.range 10).map fun k =>
  ((List.range 512).filter fun m => dominates m &&
    ((List.range 9).countP (fun i => m.testBit i) == k)).length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 16000000 in
theorem nine_vertex_counts : domCounts = [0,0,3,18,47,75,68,34,9,1] := by decide +kernel

theorem alternating_quintic_factor (x : ℚ) :
    3*x^2+18*x^3+47*x^4+75*x^5+68*x^6+34*x^7+9*x^8+x^9 =
      x^2*(x^2+3*x+1)*(x^5+6*x^4+15*x^3+17*x^2+9*x+3) := by ring

-- Composition preserves the published factor of the base polynomial.
theorem clique_factor {D : ℤ[X]} (h : X + 4 ∣ D) (p : ℕ) :
    (1+X)^p + 3 ∣ D.comp ((1+X)^p-1) := by
  obtain ⟨q, rfl⟩ := h
  use q.comp ((1+X)^p-1)
  rw [mul_comp, add_comp, X_comp]
  have hc : (4 : ℤ[X]).comp ((1+X)^p-1) = 4 := by simp
  rw [hc]
  ring

-- If the splitting field has the two known subdegrees, its upper bound is sharp.
theorem affine_degree {p N : ℕ} (hp : p.Prime) (h₁ : p ∣ N)
    (h₂ : p-1 ∣ N) (h₃ : N ≤ p*(p-1)) (hN : 0 < N) : N = p*(p-1) := by
  have hc : Nat.Coprime p (p-1) := by
    exact hp.coprime_iff_not_dvd.mpr (fun h =>
      (Nat.not_dvd_of_pos_of_lt (by have := hp.two_le; omega) (by have := hp.two_le; omega)) h)
  exact le_antisymm h₃ (Nat.le_of_dvd hN (hc.mul_dvd_of_dvd_of_dvd h₁ h₂))
end Conjectures

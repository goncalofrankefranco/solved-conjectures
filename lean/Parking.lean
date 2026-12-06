import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Dist
import Mathlib.Tactic

namespace Parking
structure Street where
  occupied : Finset ℕ
  overflow : Finset ℕ
  seen : Finset ℕ
  mono : ℕ → ℕ
  back : ℕ → ℕ

def empty : Street := ⟨∅, ∅, ∅, id, id⟩

-- h is the new occupied spot. At a collision the parking schemes choose
-- the first empty spot; the theorem works for any fresh choice.
def step (s : Street) (p h : ℕ) : Street :=
  ⟨insert h s.occupied, if p = h then s.overflow else insert h s.overflow,
   insert p s.seen, Function.update s.mono h p,
   if p = h then Function.update s.back h p
   else Function.update (Function.update s.back h (s.back p)) p p⟩

structure Valid (s : Street) : Prop where
  overflow_sub : s.overflow ⊆ s.occupied
  seen_sub : s.seen ⊆ s.occupied
  origin : ∀ x ∈ s.occupied, s.back x ∈ s.occupied
  mono_bad : ∀ x ∈ s.occupied, (s.mono x ≠ x ↔ x ∈ s.overflow)
  back_good : ∀ x ∈ s.occupied, (s.back x = x ↔ x ∈ s.seen)
  covered : ∀ x ∈ s.occupied, x ∈ s.overflow ∨ x ∈ s.seen
  agree : Disjoint s.overflow s.seen → ∀ x ∈ s.occupied, s.mono x = s.back x

theorem empty_valid : Valid empty := by constructor <;> simp [empty]

theorem valid_step {s : Street} (v : Valid s) {p h : ℕ}
    (fresh : h ∉ s.occupied) (legal : p = h ∨ p ∈ s.occupied) :
    Valid (step s p h) := by
  classical
  have ho : h ∉ s.overflow := fun e => fresh (v.overflow_sub e)
  have hs : h ∉ s.seen := fun e => fresh (v.seen_sub e)
  rcases eq_or_ne p h with rfl | ne
  · constructor
    · intro x hx; exact Finset.mem_insert_of_mem (v.overflow_sub (by simpa [step] using hx))
    · simpa [step] using Finset.insert_subset_insert p v.seen_sub
    · intro x hx; by_cases e : x = p
      · simp [step,e]
      · simp [step,e] at hx ⊢; exact Or.inr (v.origin _ hx)
    · intro x hx; by_cases e : x = p
      · simp [step,e,ho]
      · simpa [step,e] using v.mono_bad x (by simpa [step,e] using hx)
    · intro x hx; by_cases e : x = p
      · simp [step,e]
      · simpa [step,e] using v.back_good x (by simpa [step,e] using hx)
    · intro x hx; by_cases e : x = p
      · simp [step,e]
      · simpa [step,e] using v.covered x (by simpa [step,e] using hx)
    · intro dis x hx; by_cases e : x = p
      · simp [step,e]
      · have old : Disjoint s.overflow s.seen := by
          exact Finset.disjoint_left.mpr fun a ha hb =>
            Finset.disjoint_left.mp dis (show a ∈ (step s p p).overflow by simpa [step] using ha) (by simp [step,hb])
        simpa [step,e] using v.agree old x (by simpa [step,e] using hx)
  · have inside := legal.resolve_left ne
    have bn : s.back p ≠ h := fun e => fresh (e ▸ v.origin p inside)
    constructor
    · simpa [step,ne] using Finset.insert_subset_insert h v.overflow_sub
    · intro x hx; simp [step,ne] at hx ⊢; rcases hx with rfl | hx
      · exact Or.inr inside
      · exact Or.inr (v.seen_sub hx)
    · intro x hx; by_cases ep : x = p
      · simp [step,ne,ep,inside]
      · by_cases eh : x = h
        · simp [step,ne,ep,eh,Ne.symm ne,v.origin p inside]
        · simp [step,ne,ep,eh] at hx ⊢; exact Or.inr (v.origin _ hx)
    · intro x hx; by_cases eh : x = h
      · simp [step,ne,eh]
      · simpa [step,ne,eh] using v.mono_bad x (by simpa [step,ne,eh] using hx)
    · intro x hx; by_cases ep : x = p
      · simp [step,ne,ep]
      · by_cases eh : x = h
        · simp [step,ne,eh,Ne.symm ne,bn,hs]
        · simpa [step,ne,ep,eh] using v.back_good x (by simpa [step,ne,eh] using hx)
    · intro x hx; by_cases eh : x = h
      · simp [step,ne,eh]
      · rcases v.covered x (by simpa [step,ne,eh] using hx) with a | a
        · simp [step,ne,a]
        · simp [step,ne,a]
    · intro dis x hx
      have old : Disjoint s.overflow s.seen := Finset.disjoint_left.mpr fun a ha hb =>
        Finset.disjoint_left.mp dis (show a ∈ (step s p h).overflow by simp [step,ne,ha]) (by simp [step,hb])
      have po : p ∉ s.overflow := fun e => Finset.disjoint_left.mp dis (show p ∈ (step s p h).overflow by simp [step,ne,e]) (by simp [step])
      have same : s.mono p = p := by by_contra e; exact po ((v.mono_bad _ inside).mp e)
      have bp : s.back p = p := (v.agree old _ inside).symm.trans same
      by_cases ep : x = p
      · simp [step,ne,ep,same]
      · by_cases eh : x = h
        · simp [step,ne,eh,Ne.symm ne,bp]
        · simpa [step,ne,ep,eh] using v.agree old x (by simpa [step,ne,eh] using hx)

def displaced (s : Street) (f : ℕ → ℕ) : Finset ℕ := s.occupied.filter (fun x => f x ≠ x)
def distances (s : Street) (f : ℕ → ℕ) : Multiset ℕ :=
  (displaced s f).val.map (fun x => Nat.dist x (f x))

theorem characterization (s : Street) (v : Valid s) :
    distances s s.mono = distances s s.back ↔ Disjoint s.overflow s.seen := by
  classical
  have incl : displaced s s.back ⊆ displaced s s.mono := by
    intro x hx; obtain ⟨mem,bad⟩ := Finset.mem_filter.mp hx
    exact Finset.mem_filter.mpr ⟨mem,(v.mono_bad x mem).mpr ((v.covered _ mem).resolve_right
      (fun e => bad ((v.back_good x mem).mpr e)))⟩
  constructor
  · intro eqd
    have eqc := congrArg Multiset.card eqd
    simp [distances] at eqc
    have eqs := Finset.eq_of_subset_of_card_le incl eqc.le
    apply Finset.disjoint_left.mpr
    intro x ho hs
    have h := v.overflow_sub ho
    have mem : x ∈ displaced s s.mono := Finset.mem_filter.mpr ⟨h,(v.mono_bad x h).mpr ho⟩
    rw [← eqs] at mem
    exact (Finset.mem_filter.mp mem).2 ((v.back_good x h).mpr hs)
  · intro h
    have eqf := v.agree h
    have sets : displaced s s.mono = displaced s s.back := by
      ext x; simp only [displaced,Finset.mem_filter]; by_cases hx : x ∈ s.occupied
      · simp [hx,eqf x hx]
      · simp [hx]
    unfold distances; rw [sets]
    apply Multiset.map_congr rfl
    intro x hx
    rw [eqf x (Finset.mem_filter.mp hx).1]

-- Zero-based labels; Nat.find selects the first empty spot.
private theorem free_exists (s : Finset ℕ) : ∃ h : ℕ, h ∉ s :=
  ⟨s.sup id + 1, fun mem => by have lim : s.sup id + 1 ≤ s.sup id := Finset.le_sup (f := id) mem; omega⟩

noncomputable def park (s : Street) (p : ℕ) : Street :=
  step s p (if p ∈ s.occupied then Nat.find (free_exists s.occupied) else p)

theorem park_valid (s : Street) (v : Valid s) (p : ℕ) : Valid (park s p) := by
  unfold park
  split_ifs with h
  · exact valid_step v (Nat.find_spec (free_exists s.occupied)) (Or.inr h)
  · exact valid_step v h (Or.inl rfl)

theorem run_valid (ps : List ℕ) (s : Street) (v : Valid s) : Valid (ps.foldl park s) := by
  induction ps generalizing s with
  | nil => exact v
  | cons p ps ih => exact ih _ (park_valid _ v p)

theorem final_distances (ps : List ℕ) :
    let s := ps.foldl park empty
    distances s s.mono = distances s s.back ↔ Disjoint s.overflow s.seen :=
  characterization _ (run_valid ps _ empty_valid)

-- Enumerate continuations directly, choosing the next preference. free is
-- precisely the set of still vacant spots, and seen the previously used preferences.
noncomputable def enumerate : ℕ → Finset ℕ → Finset ℕ → ℕ
  | 0, _, _ => 1
  | r+1, free, seen =>
    if h : free.Nonempty then
      (∑ p ∈ free, enumerate r (free.erase p) (insert p seen)) +
      ∑ _p ∈ seen, enumerate r (free.erase (free.min' h)) seen
    else 0

def ways : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 1
  | r+1, k, d => if k=0 then 0 else
      k * ways r (k-1) (d+1) + d * ways r (k-1) d

theorem enumerate_eq (r : ℕ) (free seen : Finset ℕ) (h : Disjoint free seen) :
    enumerate r free seen = ways r free.card seen.card := by
  induction r generalizing free seen with
  | zero => rfl
  | succ r ih =>
    simp only [enumerate,ways]
    split_ifs with f k k
    · exact (f.card_pos.ne' k).elim
    · congr 1
      · calc
          _ = ∑ _p ∈ free, ways r (free.card-1) (seen.card+1) := by
            apply Finset.sum_congr rfl
            intro p hp
            have np := Finset.disjoint_left.mp h hp
            have dis : Disjoint (free.erase p) (insert p seen) := by
              apply Finset.disjoint_left.mpr
              intro x hx hx'
              rcases Finset.mem_insert.mp hx' with rfl | hx'
              · exact (Finset.mem_erase.mp hx).1 rfl
              · exact Finset.disjoint_left.mp h (Finset.mem_of_mem_erase hx) hx'
            rw [ih _ _ dis,Finset.card_erase_of_mem hp,Finset.card_insert_of_not_mem np]
          _ = _ := by simp
      · have dis := h.mono_left (Finset.erase_subset (free.min' f) free)
        rw [ih _ _ dis,Finset.card_erase_of_mem (free.min'_mem f)]
        simp
    · rfl
    · exact (k (by simpa [Finset.not_nonempty_iff_eq_empty.mp f])).elim

end Parking

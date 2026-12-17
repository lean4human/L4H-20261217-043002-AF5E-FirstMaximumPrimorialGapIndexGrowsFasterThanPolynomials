import Mathlib

def wishpool_target_prop : Prop :=
  let primorial : ℕ → ℕ := fun k =>
    (Finset.range k).prod (Nat.nth Nat.Prime)
  let internalGaps : ℕ → List ℕ := fun k =>
    let n := primorial k
    let residues := ((Finset.range n).filter (fun a => 0 < a ∧ Nat.Coprime a n)).sort (· ≤ ·)
    List.zipWith (fun a b => b - a) residues residues.tail
  ∀ d : ℕ, ∃ K : ℕ, 3 ≤ K ∧ ∀ k : ℕ, K ≤ k →
    let gaps := internalGaps k
    match gaps.max? with
    | none => False
    | some maximum =>
      -- The prefix length is zero-based, so add one to obtain the gap index.
      let firstIndex := (gaps.takeWhile (fun gap => gap != maximum)).length + 1
      k ^ d < firstIndex

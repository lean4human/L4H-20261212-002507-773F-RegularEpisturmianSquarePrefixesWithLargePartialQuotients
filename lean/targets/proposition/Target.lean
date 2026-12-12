import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (blockLetter : ℕ → Fin d) (partialQuotient blockStart : ℕ → ℕ)
      (directive t : ℕ → Fin d) (central : ℕ → List (Fin d)),
    2 ≤ d →
    Function.Injective (fun i : Fin d => blockLetter i.val) →
    (∀ k : ℕ, blockLetter (k + d) = blockLetter k) →
    (∀ k : ℕ, 0 < partialQuotient k) →
    blockStart 0 = 0 →
    (∀ k : ℕ, blockStart (k + 1) = blockStart k + partialQuotient k) →
    (∀ k j : ℕ, j < partialQuotient k →
      directive (blockStart k + j) = blockLetter k) →
    central 0 = [] →
    (∀ k : ℕ,
      let seed := central k ++ [directive k]
      (∃ tailWord : List (Fin d), central (k + 1) = seed ++ tailWord) ∧
        (central (k + 1)).reverse = central (k + 1) ∧
        (∀ candidate : List (Fin d),
          candidate.reverse = candidate →
          (∃ tailWord : List (Fin d), candidate = seed ++ tailWord) →
          (central (k + 1)).length ≤ candidate.length)) →
    (∀ v : List (Fin d),
      (∃ pos : ℕ, v = List.ofFn (fun i : Fin v.length => t (pos + i.val))) ↔
        (∃ (k : ℕ) (beforeFactor afterFactor : List (Fin d)),
          central k = beforeFactor ++ v ++ afterFactor)) →
    (∀ threshold : ℕ, ∃ k : ℕ, threshold ≤ k ∧ 3 ≤ partialQuotient k) →
    ∀ bound : ℕ, ∃ halfLength : ℕ, bound < halfLength ∧
      ∀ i : ℕ, i < halfLength → t i = t (halfLength + i)

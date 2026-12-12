-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Arith.OeisA400168PrimorialGap

open D5.S3.Arith.OeisA400168PrimorialGap

theorem wishpool_solution : wishpool_target_prop := by
  classical
  change ∃ n : ℕ, 1 ≤ n ∧ M n + 1 < L (D n)
  by_contra h
  apply result
  intro n hn
  exact le_of_not_gt (fun hgt => h ⟨n, hn, hgt⟩)

-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.ArithSums.TakemuraFixedPointAlternatingPowerDifference

open D5.S3.ArithSums.TakemuraFixedPointAlternatingPowerDifference (resultDegree)

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  let nonzeroDegrees : Set ℕ := {m : ℕ | 1 ≤ m ∧ takemuraFixedPointAPD n m ≠ 0}
  change IsLeast nonzeroDegrees (n - 1)
  have hdegree : sInf nonzeroDegrees = n - 1 := resultDegree n hn
  have hpositive : 0 < sInf nonzeroDegrees := by
    rw [hdegree]
    exact Nat.sub_pos_of_lt (Nat.lt_of_succ_le hn)
  rw [← hdegree]
  exact ⟨Nat.sInf_mem (Nat.nonempty_of_pos_sInf hpositive), fun _ hm => Nat.sInf_le hm⟩

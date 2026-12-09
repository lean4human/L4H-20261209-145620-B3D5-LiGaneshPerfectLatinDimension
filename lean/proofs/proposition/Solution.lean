-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Latin.PerfectBalanceDimension

theorem wishpool_solution : wishpool_target_prop := by
  intro k n hk hkn L h
  exact D5.S3.Combinatorics.Latin.PerfectBalanceDimension.result (k := k) (n := n) hk hkn L h

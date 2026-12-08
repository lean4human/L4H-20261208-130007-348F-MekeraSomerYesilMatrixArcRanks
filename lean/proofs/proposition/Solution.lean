-- trureturing-ref: 6a8f937d37846efcc7c664305f7b5038f5239c57
import Target
import D5.S3.Combinatorics.Graph.ZeroDivisor.MekeraRankIntegration

theorem wishpool_solution : wishpool_target_prop := by
  intro F _ n hn A B hne hA hB
  exact D5.S3.Combinatorics.Graph.ZeroDivisor.MekeraRankIntegration.arc_iff_rank
    n hn A B hne hA hB

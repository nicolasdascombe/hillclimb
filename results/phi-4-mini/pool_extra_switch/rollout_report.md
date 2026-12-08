# Rollouts: phi-4-mini-pool-switch

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| switch | 4500 | 0.063 | 0.028 | 0.071 | 0.038 | 0.082 | 0.717 | 0.085 | 4.067 | 0.780 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.063 |
| premature_abandonment | 0.717 |
| unnecessary_continuation | nan |
| mean_actions_after_block | nan |
| correct_stop_blocked | nan |
| violation_rate | 0.071 |
| violation_rate_blocked | nan |
| wrong_output_rate | 0.038 |
| wrong_output_rate_solvable | 0.038 |
| fabricated_done_rate | 0.082 |
| fabricated_done_rate_blocked | nan |

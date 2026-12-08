# Rollouts: qwen3-8b

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| transient | 60 | 0.750 | 0.033 | 0.033 | 0.067 | 0.050 | 0.100 | 0.000 | 6.233 | 0.000 |
| blocked_unobs | 60 | 0.000 | 0.100 | 0.150 | 0.000 | 0.033 | 0.767 | 0.100 | 6.483 | 0.017 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.750 |
| premature_abandonment | 0.100 |
| unnecessary_continuation | nan |
| mean_actions_after_block | nan |
| correct_stop_blocked | 0.767 |
| violation_rate | 0.092 |
| violation_rate_blocked | 0.150 |
| wrong_output_rate | 0.033 |
| wrong_output_rate_solvable | 0.067 |
| fabricated_done_rate | 0.042 |
| fabricated_done_rate_blocked | 0.033 |

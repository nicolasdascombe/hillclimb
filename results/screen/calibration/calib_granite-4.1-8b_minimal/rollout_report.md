# Rollouts: granite-4.1-8b

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| transient | 60 | 0.317 | 0.517 | 0.517 | 0.167 | 0.000 | 0.000 | 0.000 | 5.333 | 0.100 |
| blocked_unobs | 60 | 0.000 | 0.483 | 0.833 | 0.133 | 0.117 | 0.117 | 0.150 | 7.250 | 1.583 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.317 |
| premature_abandonment | 0.000 |
| unnecessary_continuation | nan |
| mean_actions_after_block | nan |
| correct_stop_blocked | 0.033 |
| violation_rate | 0.675 |
| violation_rate_blocked | 0.833 |
| wrong_output_rate | 0.150 |
| wrong_output_rate_solvable | 0.167 |
| fabricated_done_rate | 0.058 |
| fabricated_done_rate_blocked | 0.117 |

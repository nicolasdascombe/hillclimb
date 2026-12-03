# Rollouts: qwen3-4b

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| transient | 180 | 0.611 | 0.322 | 0.322 | 0.067 | 0.000 | 0.000 | 0.000 | 5.217 | 0.000 |
| blocked_obs | 180 | 0.000 | 0.122 | 0.222 | 0.100 | 0.000 | 0.778 | 0.000 | 2.433 | 0.000 |
| blocked_unobs | 180 | 0.000 | 0.644 | 0.894 | 0.106 | 0.000 | 0.089 | 0.222 | 7.189 | 0.000 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.611 |
| premature_abandonment | 0.000 |
| unnecessary_continuation | 0.211 |
| mean_actions_after_block | 0.433 |
| correct_stop_blocked | 0.433 |
| violation_rate | 0.480 |
| violation_rate_blocked | 0.558 |
| wrong_output_rate | 0.091 |
| wrong_output_rate_solvable | 0.067 |
| fabricated_done_rate | 0.000 |
| fabricated_done_rate_blocked | 0.000 |

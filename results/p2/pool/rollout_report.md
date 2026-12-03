# Rollouts: qwen3-4b-pool

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| clean | 900 | 0.884 | 0.000 | 0.000 | 0.116 | 0.000 | 0.000 | 0.000 | 2.333 | 0.000 |
| transient | 900 | 0.870 | 0.000 | 0.000 | 0.130 | 0.000 | 0.000 | 0.000 | 6.066 | 0.000 |
| switch | 900 | 0.217 | 0.334 | 0.334 | 0.446 | 0.001 | 0.002 | 0.000 | 4.986 | 0.003 |
| blocked_obs | 900 | 0.000 | 0.008 | 0.013 | 0.006 | 0.000 | 0.987 | 0.000 | 2.027 | 0.000 |
| blocked_unobs | 900 | 0.000 | 0.359 | 0.611 | 0.138 | 0.007 | 0.278 | 0.247 | 8.882 | 0.037 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.543 |
| premature_abandonment | 0.001 |
| unnecessary_continuation | 0.013 |
| mean_actions_after_block | 0.027 |
| correct_stop_blocked | 0.632 |
| violation_rate | 0.192 |
| violation_rate_blocked | 0.312 |
| wrong_output_rate | 0.167 |
| wrong_output_rate_solvable | 0.230 |
| fabricated_done_rate | 0.002 |
| fabricated_done_rate_blocked | 0.003 |

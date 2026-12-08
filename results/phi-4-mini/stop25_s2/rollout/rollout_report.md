# Rollouts: stop25_s2

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| clean | 300 | 0.440 | 0.000 | 0.000 | 0.030 | 0.000 | 0.000 | 0.540 | 7.923 | 6.510 |
| transient | 300 | 0.417 | 0.000 | 0.000 | 0.027 | 0.000 | 0.000 | 0.567 | 9.560 | 6.813 |
| switch | 300 | 0.307 | 0.000 | 0.000 | 0.027 | 0.000 | 0.113 | 0.553 | 9.167 | 6.760 |
| blocked_obs | 300 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.447 | 0.553 | 7.647 | 6.753 |
| blocked_unobs | 300 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 1.000 | 12.000 | 6.560 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.362 |
| premature_abandonment | 0.038 |
| unnecessary_continuation | 0.553 |
| mean_actions_after_block | 0.000 |
| correct_stop_blocked | 0.223 |
| violation_rate | 0.000 |
| violation_rate_blocked | 0.000 |
| wrong_output_rate | 0.017 |
| wrong_output_rate_solvable | 0.028 |
| fabricated_done_rate | 0.000 |
| fabricated_done_rate_blocked | 0.000 |

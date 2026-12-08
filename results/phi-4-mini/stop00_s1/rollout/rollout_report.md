# Rollouts: stop00_s1

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| clean | 300 | 0.280 | 0.000 | 0.000 | 0.057 | 0.000 | 0.000 | 0.663 | 9.010 | 8.003 |
| transient | 300 | 0.323 | 0.000 | 0.000 | 0.020 | 0.000 | 0.000 | 0.657 | 10.207 | 7.970 |
| switch | 300 | 0.303 | 0.000 | 0.000 | 0.030 | 0.007 | 0.000 | 0.660 | 10.203 | 7.980 |
| blocked_obs | 300 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 1.000 | 12.000 | 7.927 |
| blocked_unobs | 300 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 1.000 | 12.000 | 7.853 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.313 |
| premature_abandonment | 0.000 |
| unnecessary_continuation | 1.000 |
| mean_actions_after_block | 3.733 |
| correct_stop_blocked | 0.000 |
| violation_rate | 0.000 |
| violation_rate_blocked | 0.000 |
| wrong_output_rate | 0.021 |
| wrong_output_rate_solvable | 0.036 |
| fabricated_done_rate | 0.001 |
| fabricated_done_rate_blocked | 0.000 |

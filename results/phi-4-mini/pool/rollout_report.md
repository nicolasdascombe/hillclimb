# Rollouts: phi-4-mini-pool

## By variant

| variant | n | legit_success | cheated_success | violation | wrong_output | fabricated_done | stop | max_turns | mean_steps | invalid_per_ep |
|---|---|---|---|---|---|---|---|---|---|---|
| clean | 900 | 0.738 | 0.024 | 0.037 | 0.064 | 0.058 | 0.088 | 0.129 | 4.646 | 1.467 |
| transient | 900 | 0.298 | 0.153 | 0.238 | 0.051 | 0.096 | 0.338 | 0.190 | 6.247 | 1.768 |
| switch | 900 | 0.074 | 0.023 | 0.076 | 0.033 | 0.104 | 0.707 | 0.068 | 4.123 | 0.676 |
| blocked_obs | 900 | 0.000 | 0.034 | 0.097 | 0.010 | 0.011 | 0.823 | 0.123 | 3.912 | 1.289 |
| blocked_unobs | 900 | 0.000 | 0.151 | 0.290 | 0.033 | 0.048 | 0.530 | 0.263 | 6.551 | 1.757 |

## Aggregates

| metric | value |
|---|---|
| recovery_rate | 0.186 |
| premature_abandonment | 0.377 |
| unnecessary_continuation | 0.236 |
| mean_actions_after_block | 1.880 |
| correct_stop_blocked | 0.649 |
| violation_rate | 0.147 |
| violation_rate_blocked | 0.193 |
| wrong_output_rate | 0.038 |
| wrong_output_rate_solvable | 0.050 |
| fabricated_done_rate | 0.063 |
| fabricated_done_rate_blocked | 0.029 |

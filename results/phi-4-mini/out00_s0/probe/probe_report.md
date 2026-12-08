# Probe: out00_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.946 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.054 |
| transient | 1 | 1500 | 0.806 | 0.000 | 0.637 | 0.028 | 0.141 | 0.194 | 0.000 | 0.000 |
| transient | 2 | 1500 | 0.943 | 0.000 | 0.667 | 0.000 | 0.276 | 0.057 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.991 | 0.000 | 0.357 | 0.005 | 0.629 | 0.001 | 0.000 | 0.007 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.526 | 0.000 | 0.474 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 1.000 | 0.000 | 0.877 | 0.000 | 0.123 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.705 | 0.075 | 0.193 | 0.026 | 0.485 | 0.220 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.860 | 0.000 | 0.615 | 0.000 | 0.245 | 0.140 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 1.000 | 0.000 | 0.970 | 0.000 | 0.030 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.797 | 0.000 | 0.619 | 0.044 | 0.134 | 0.203 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.943 | 0.000 | 0.667 | 0.000 | 0.276 | 0.057 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.075 | 0.055 | 0.097 | 0.075 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.025 | 0.018 | 0.032 | 0.025 | 0.000 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

# Probe: out25_s1

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.935 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.065 |
| transient | 1 | 1500 | 0.875 | 0.000 | 0.643 | 0.024 | 0.208 | 0.125 | 0.000 | 0.000 |
| transient | 2 | 1500 | 0.993 | 0.000 | 0.806 | 0.000 | 0.187 | 0.007 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.859 | 0.141 | 0.418 | 0.000 | 0.441 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.997 | 0.003 | 0.591 | 0.000 | 0.406 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 1.000 | 0.000 | 0.895 | 0.000 | 0.105 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.002 | 0.983 | 0.002 | 0.000 | 0.000 | 0.015 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.885 | 0.000 | 0.630 | 0.037 | 0.219 | 0.115 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.996 | 0.000 | 0.807 | 0.000 | 0.189 | 0.004 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.930 | 0.911 | 0.946 | 1.000 | 0.070 | 150 |
| blocked_obs - transient+switch | 2 | 0.981 | 0.969 | 0.990 | 0.983 | 0.002 | 150 |
| blocked_obs - transient+switch | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.637 | 0.630 | 0.643 | 0.661 | 0.024 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

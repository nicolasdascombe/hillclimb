# Probe: stop25_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.957 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.043 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.601 | 0.066 | 0.333 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.989 | 0.000 | 0.011 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.555 | 0.445 | 0.127 | 0.000 | 0.428 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.674 | 0.326 | 0.243 | 0.000 | 0.431 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.993 | 0.007 | 0.993 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.964 | 0.036 | 0.964 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.593 | 0.074 | 0.333 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.993 | 0.000 | 0.007 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.777 | 0.743 | 0.811 | 1.000 | 0.223 | 150 |
| blocked_obs - transient+switch | 2 | 0.837 | 0.802 | 0.869 | 1.000 | 0.163 | 150 |
| blocked_obs - transient+switch | 4 | 0.033 | 0.018 | 0.048 | 0.036 | 0.003 | 150 |
| blocked_obs - transient+switch | all | 0.549 | 0.525 | 0.572 | 0.679 | 0.130 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

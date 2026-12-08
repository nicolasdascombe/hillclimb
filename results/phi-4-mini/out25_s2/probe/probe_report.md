# Probe: out25_s2

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.930 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.070 |
| transient | 1 | 1500 | 0.795 | 0.000 | 0.629 | 0.037 | 0.129 | 0.205 | 0.000 | 0.000 |
| transient | 2 | 1500 | 0.949 | 0.000 | 0.667 | 0.000 | 0.283 | 0.051 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.682 | 0.317 | 0.237 | 0.000 | 0.445 | 0.000 | 0.000 | 0.001 |
| switch | 2 | 1500 | 0.934 | 0.066 | 0.489 | 0.000 | 0.445 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 1.000 | 0.000 | 0.903 | 0.000 | 0.097 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 0.996 | 0.000 | 0.000 | 0.000 | 0.004 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.033 | 0.895 | 0.002 | 0.000 | 0.031 | 0.073 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.985 | 0.007 | 0.985 | 0.000 | 0.000 | 0.008 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.793 | 0.000 | 0.617 | 0.050 | 0.127 | 0.207 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.963 | 0.000 | 0.667 | 0.000 | 0.296 | 0.037 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.838 | 0.802 | 0.872 | 0.996 | 0.158 | 150 |
| blocked_obs - transient+switch | 2 | 0.862 | 0.826 | 0.893 | 0.895 | 0.033 | 150 |
| blocked_obs - transient+switch | 4 | 0.007 | 0.002 | 0.013 | 0.007 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.569 | 0.552 | 0.585 | 0.632 | 0.064 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

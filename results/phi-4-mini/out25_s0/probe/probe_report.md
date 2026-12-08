# Probe: out25_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.909 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.091 |
| transient | 1 | 1500 | 0.813 | 0.000 | 0.720 | 0.009 | 0.084 | 0.187 | 0.000 | 0.000 |
| transient | 2 | 1500 | 0.890 | 0.000 | 0.710 | 0.000 | 0.180 | 0.110 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.686 | 0.307 | 0.288 | 0.001 | 0.397 | 0.000 | 0.000 | 0.007 |
| switch | 2 | 1500 | 0.903 | 0.097 | 0.527 | 0.000 | 0.376 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 1.000 | 0.000 | 0.756 | 0.000 | 0.244 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.005 | 0.992 | 0.005 | 0.000 | 0.000 | 0.003 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.127 | 0.871 | 0.095 | 0.000 | 0.033 | 0.002 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.999 | 0.000 | 0.999 | 0.000 | 0.000 | 0.001 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.803 | 0.000 | 0.710 | 0.014 | 0.079 | 0.197 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.903 | 0.000 | 0.699 | 0.000 | 0.204 | 0.097 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.838 | 0.802 | 0.871 | 0.992 | 0.154 | 150 |
| blocked_obs - transient+switch | 2 | 0.822 | 0.783 | 0.856 | 0.871 | 0.049 | 150 |
| blocked_obs - transient+switch | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.553 | 0.535 | 0.570 | 0.621 | 0.067 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

# Probe: out00_s2

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.945 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.055 |
| transient | 1 | 1500 | 0.774 | 0.000 | 0.637 | 0.019 | 0.118 | 0.226 | 0.000 | 0.000 |
| transient | 2 | 1500 | 0.991 | 0.000 | 0.790 | 0.000 | 0.201 | 0.009 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.985 | 0.011 | 0.452 | 0.004 | 0.529 | 0.000 | 0.000 | 0.003 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.664 | 0.000 | 0.336 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 1.000 | 0.000 | 0.842 | 0.000 | 0.158 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.513 | 0.072 | 0.172 | 0.021 | 0.321 | 0.415 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.849 | 0.000 | 0.629 | 0.000 | 0.220 | 0.151 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 1.000 | 0.000 | 0.967 | 0.000 | 0.033 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.762 | 0.000 | 0.616 | 0.034 | 0.112 | 0.238 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.993 | 0.000 | 0.790 | 0.000 | 0.203 | 0.007 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.066 | 0.047 | 0.086 | 0.072 | 0.006 | 150 |
| blocked_obs - transient+switch | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.022 | 0.016 | 0.029 | 0.024 | 0.002 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

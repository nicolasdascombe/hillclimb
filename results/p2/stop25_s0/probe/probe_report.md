# Probe: stop25_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.760 | 0.000 | 0.240 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.015 | 0.000 | 0.985 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.965 | 0.035 | 0.535 | 0.000 | 0.430 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.333 | 0.667 | 0.000 | 0.000 | 0.333 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.251 | 0.747 | 0.000 | 0.000 | 0.251 | 0.001 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.010 | 0.990 | 0.000 | 0.000 | 0.010 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.745 | 0.000 | 0.255 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.016 | 0.000 | 0.984 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.963 | 0.037 | 0.543 | 0.000 | 0.419 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.747 | 0.680 | 0.811 | 0.747 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.639 | 0.602 | 0.679 | 0.990 | 0.351 | 150 |
| blocked_obs - transient+switch | all | 0.796 | 0.782 | 0.810 | 0.912 | 0.117 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.003 | -0.007 | 0.012 | 0.037 | 0.035 | 150 |
| blocked_unobs - transient | all | 0.001 | -0.002 | 0.004 | 0.012 | 0.012 | 150 |

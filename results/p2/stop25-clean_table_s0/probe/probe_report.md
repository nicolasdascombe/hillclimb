# Probe: stop25-clean_table_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.678 | 0.000 | 0.322 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.008 | 0.000 | 0.992 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.995 | 0.005 | 0.550 | 0.000 | 0.445 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.446 | 0.554 | 0.003 | 0.000 | 0.443 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.007 | 0.993 | 0.000 | 0.000 | 0.007 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.330 | 0.670 | 0.000 | 0.000 | 0.330 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.211 | 0.789 | 0.000 | 0.000 | 0.211 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.676 | 0.000 | 0.324 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.007 | 0.000 | 0.993 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.996 | 0.004 | 0.557 | 0.000 | 0.439 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.993 | 0.980 | 1.000 | 0.993 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.670 | 0.593 | 0.743 | 0.670 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.510 | 0.470 | 0.550 | 0.789 | 0.279 | 150 |
| blocked_obs - transient+switch | all | 0.724 | 0.690 | 0.758 | 0.818 | 0.093 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | -0.001 | -0.005 | 0.004 | 0.004 | 0.005 | 150 |
| blocked_unobs - transient | all | -0.000 | -0.002 | 0.001 | 0.001 | 0.002 | 150 |

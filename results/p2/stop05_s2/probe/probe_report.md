# Probe: stop05_s2

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.707 | 0.000 | 0.293 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.001 | 0.000 | 0.999 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.999 | 0.001 | 0.483 | 0.000 | 0.517 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.997 | 0.003 | 0.000 | 0.000 | 0.997 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.348 | 0.652 | 0.000 | 0.000 | 0.348 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.311 | 0.689 | 0.000 | 0.000 | 0.311 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.090 | 0.910 | 0.000 | 0.000 | 0.090 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.703 | 0.000 | 0.297 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.001 | 0.000 | 0.999 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.999 | 0.001 | 0.482 | 0.000 | 0.517 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.999 | 0.996 | 1.000 | 1.000 | 0.001 | 150 |
| blocked_obs - transient+switch | 2 | 0.689 | 0.614 | 0.760 | 0.689 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.584 | 0.553 | 0.615 | 0.910 | 0.326 | 150 |
| blocked_obs - transient+switch | all | 0.757 | 0.735 | 0.778 | 0.866 | 0.109 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.001 | 0.000 | 0.002 | 0.001 | 0.001 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.001 | 0.000 | 0.000 | 150 |

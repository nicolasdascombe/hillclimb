# Probe: out00_s1

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.786 | 0.000 | 0.214 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.005 | 0.000 | 0.995 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.545 | 0.000 | 0.455 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.695 | 0.000 | 0.000 | 0.000 | 0.695 | 0.305 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.341 | 0.370 | 0.001 | 0.000 | 0.340 | 0.289 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.331 | 0.529 | 0.000 | 0.000 | 0.331 | 0.140 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.476 | 0.519 | 0.000 | 0.000 | 0.476 | 0.005 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.319 | 0.675 | 0.000 | 0.000 | 0.319 | 0.006 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.771 | 0.000 | 0.229 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.002 | 0.000 | 0.998 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.557 | 0.000 | 0.443 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.529 | 0.465 | 0.593 | 0.529 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.519 | 0.449 | 0.588 | 0.519 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.490 | 0.427 | 0.551 | 0.675 | 0.185 | 150 |
| blocked_obs - transient+switch | all | 0.513 | 0.451 | 0.570 | 0.574 | 0.062 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

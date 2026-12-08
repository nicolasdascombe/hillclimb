# Probe: stop01_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.673 | 0.000 | 0.327 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.013 | 0.000 | 0.987 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.982 | 0.018 | 0.440 | 0.000 | 0.542 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.438 | 0.562 | 0.000 | 0.000 | 0.438 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.005 | 0.995 | 0.000 | 0.000 | 0.005 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.667 | 0.000 | 0.333 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.015 | 0.000 | 0.985 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.980 | 0.020 | 0.453 | 0.000 | 0.527 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.995 | 0.988 | 1.000 | 0.995 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.710 | 0.675 | 0.747 | 1.000 | 0.290 | 150 |
| blocked_obs - transient+switch | all | 0.902 | 0.890 | 0.913 | 0.998 | 0.097 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.002 | -0.005 | 0.011 | 0.020 | 0.018 | 150 |
| blocked_unobs - transient | all | 0.001 | -0.002 | 0.004 | 0.007 | 0.006 | 150 |

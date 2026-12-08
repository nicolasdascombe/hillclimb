# Probe: out00_s2

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.712 | 0.000 | 0.288 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.003 | 0.000 | 0.997 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.410 | 0.000 | 0.590 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.682 | 0.000 | 0.000 | 0.000 | 0.682 | 0.318 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.389 | 0.320 | 0.008 | 0.000 | 0.381 | 0.291 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.472 | 0.469 | 0.000 | 0.000 | 0.472 | 0.059 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.483 | 0.514 | 0.000 | 0.000 | 0.483 | 0.003 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.331 | 0.667 | 0.000 | 0.000 | 0.331 | 0.003 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.703 | 0.000 | 0.297 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.001 | 0.000 | 0.999 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.419 | 0.000 | 0.581 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.469 | 0.403 | 0.534 | 0.469 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.514 | 0.444 | 0.581 | 0.514 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.507 | 0.440 | 0.571 | 0.667 | 0.160 | 150 |
| blocked_obs - transient+switch | all | 0.497 | 0.433 | 0.558 | 0.550 | 0.053 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

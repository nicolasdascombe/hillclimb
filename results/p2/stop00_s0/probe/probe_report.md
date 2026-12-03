# Probe: stop00_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.748 | 0.000 | 0.252 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.192 | 0.000 | 0.808 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.889 | 0.111 | 0.000 | 0.000 | 0.889 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.541 | 0.459 | 0.000 | 0.000 | 0.541 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.563 | 0.437 | 0.000 | 0.000 | 0.563 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.333 | 0.667 | 0.000 | 0.000 | 0.333 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.735 | 0.000 | 0.265 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.199 | 0.000 | 0.801 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.459 | 0.389 | 0.527 | 0.459 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.437 | 0.366 | 0.505 | 0.437 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.611 | 0.538 | 0.680 | 0.667 | 0.056 | 150 |
| blocked_obs - transient+switch | all | 0.502 | 0.437 | 0.565 | 0.521 | 0.019 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

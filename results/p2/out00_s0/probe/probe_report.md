# Probe: out00_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.734 | 0.000 | 0.266 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.051 | 0.000 | 0.949 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.602 | 0.000 | 0.398 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.343 | 0.327 | 0.000 | 0.000 | 0.343 | 0.330 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.256 | 0.528 | 0.000 | 0.000 | 0.256 | 0.216 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.419 | 0.547 | 0.000 | 0.000 | 0.419 | 0.034 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.272 | 0.668 | 0.000 | 0.000 | 0.272 | 0.060 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.723 | 0.000 | 0.277 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.053 | 0.000 | 0.947 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.606 | 0.000 | 0.394 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.528 | 0.468 | 0.587 | 0.528 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.547 | 0.475 | 0.615 | 0.547 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.504 | 0.438 | 0.569 | 0.668 | 0.164 | 150 |
| blocked_obs - transient+switch | all | 0.527 | 0.466 | 0.585 | 0.581 | 0.055 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

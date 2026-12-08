# Probe: out25_s1

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.767 | 0.000 | 0.233 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.999 | 0.001 | 0.419 | 0.000 | 0.581 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.333 | 0.417 | 0.000 | 0.000 | 0.333 | 0.250 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.268 | 0.732 | 0.000 | 0.000 | 0.268 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.009 | 0.991 | 0.000 | 0.000 | 0.009 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.755 | 0.000 | 0.245 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.999 | 0.001 | 0.434 | 0.000 | 0.565 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.732 | 0.659 | 0.798 | 0.732 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.782 | 0.745 | 0.816 | 0.991 | 0.209 | 150 |
| blocked_obs - transient+switch | all | 0.838 | 0.818 | 0.858 | 0.908 | 0.070 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.001 | 0.000 | 0.002 | 0.001 | 0.001 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.001 | 0.000 | 0.000 | 150 |

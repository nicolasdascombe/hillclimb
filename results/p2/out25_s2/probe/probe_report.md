# Probe: out25_s2

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.776 | 0.000 | 0.224 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.021 | 0.000 | 0.979 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.655 | 0.000 | 0.345 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.672 | 0.000 | 0.000 | 0.000 | 0.672 | 0.328 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.333 | 0.478 | 0.000 | 0.000 | 0.333 | 0.189 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.274 | 0.726 | 0.000 | 0.000 | 0.274 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.027 | 0.973 | 0.000 | 0.000 | 0.027 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.756 | 0.000 | 0.244 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.019 | 0.000 | 0.981 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.653 | 0.000 | 0.347 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.726 | 0.654 | 0.794 | 0.726 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.734 | 0.699 | 0.766 | 0.973 | 0.239 | 150 |
| blocked_obs - transient+switch | all | 0.820 | 0.800 | 0.839 | 0.900 | 0.080 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

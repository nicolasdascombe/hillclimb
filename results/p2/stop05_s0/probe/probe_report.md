# Probe: stop05_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.745 | 0.000 | 0.255 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.230 | 0.000 | 0.770 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.450 | 0.550 | 0.000 | 0.000 | 0.450 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.288 | 0.712 | 0.000 | 0.000 | 0.288 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.026 | 0.974 | 0.000 | 0.000 | 0.026 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.732 | 0.000 | 0.268 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.234 | 0.000 | 0.766 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.712 | 0.642 | 0.780 | 0.712 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.699 | 0.665 | 0.733 | 0.974 | 0.275 | 150 |
| blocked_obs - transient+switch | all | 0.804 | 0.785 | 0.821 | 0.895 | 0.092 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

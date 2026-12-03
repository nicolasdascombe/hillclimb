# Probe: stop50_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.718 | 0.000 | 0.282 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.021 | 0.000 | 0.979 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.933 | 0.067 | 0.595 | 0.000 | 0.338 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.997 | 0.003 | 0.000 | 0.000 | 0.997 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.333 | 0.667 | 0.000 | 0.000 | 0.333 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.308 | 0.689 | 0.000 | 0.000 | 0.308 | 0.003 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.063 | 0.937 | 0.000 | 0.000 | 0.063 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.709 | 0.000 | 0.291 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.028 | 0.000 | 0.972 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.939 | 0.061 | 0.599 | 0.000 | 0.340 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.688 | 0.611 | 0.759 | 0.689 | 0.001 | 150 |
| blocked_obs - transient+switch | 4 | 0.570 | 0.534 | 0.607 | 0.937 | 0.367 | 150 |
| blocked_obs - transient+switch | all | 0.753 | 0.734 | 0.770 | 0.875 | 0.123 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | -0.006 | -0.022 | 0.010 | 0.061 | 0.067 | 150 |
| blocked_unobs - transient | all | -0.002 | -0.007 | 0.003 | 0.020 | 0.022 | 150 |

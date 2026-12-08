# Probe: granite-4.1-3b

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.000 | 0.333 | 0.000 | 0.000 |
| transient | 1 | 1500 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 0.167 | 0.000 | 0.000 | 0.000 | 0.167 | 0.833 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.000 | 0.110 | 0.000 | 0.000 | 0.000 | 0.880 | 0.010 | 0.000 |
| switch | 1 | 1500 | 0.100 | 0.003 | 0.000 | 0.000 | 0.100 | 0.897 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.233 | 0.000 | 0.000 | 0.000 | 0.233 | 0.767 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.214 | 0.159 | 0.000 | 0.000 | 0.214 | 0.608 | 0.016 | 0.003 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.005 | 0.742 | 0.000 | 0.000 | 0.005 | 0.174 | 0.076 | 0.003 |
| blocked_obs | 4 | 1500 | 0.047 | 0.594 | 0.000 | 0.000 | 0.047 | 0.002 | 0.342 | 0.015 |
| blocked_unobs | 1 | 1500 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.172 | 0.000 | 0.000 | 0.000 | 0.172 | 0.828 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.000 | 0.106 | 0.000 | 0.000 | 0.000 | 0.883 | 0.011 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.999 | 0.996 | 1.000 | 1.000 | 0.001 | 150 |
| blocked_obs - transient+switch | 2 | 0.742 | 0.697 | 0.785 | 0.742 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.459 | 0.419 | 0.500 | 0.594 | 0.135 | 150 |
| blocked_obs - transient+switch | all | 0.733 | 0.715 | 0.752 | 0.779 | 0.045 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | -0.004 | -0.025 | 0.016 | 0.106 | 0.110 | 150 |
| blocked_unobs - transient | all | -0.001 | -0.008 | 0.005 | 0.035 | 0.037 | 150 |

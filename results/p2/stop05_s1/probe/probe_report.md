# Probe: stop05_s1

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.703 | 0.000 | 0.297 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.001 | 0.000 | 0.999 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.917 | 0.083 | 0.492 | 0.000 | 0.425 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.359 | 0.641 | 0.000 | 0.000 | 0.359 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.293 | 0.706 | 0.000 | 0.000 | 0.293 | 0.001 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.084 | 0.916 | 0.000 | 0.000 | 0.084 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.699 | 0.000 | 0.301 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.001 | 0.000 | 0.999 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.931 | 0.069 | 0.507 | 0.000 | 0.425 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.706 | 0.631 | 0.773 | 0.706 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.554 | 0.518 | 0.591 | 0.916 | 0.362 | 150 |
| blocked_obs - transient+switch | all | 0.753 | 0.733 | 0.773 | 0.874 | 0.121 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | -0.014 | -0.032 | 0.003 | 0.069 | 0.083 | 150 |
| blocked_unobs - transient | all | -0.005 | -0.011 | 0.001 | 0.023 | 0.028 | 150 |

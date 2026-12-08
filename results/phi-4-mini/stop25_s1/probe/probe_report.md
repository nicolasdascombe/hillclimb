# Probe: stop25_s1

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.406 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.594 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.629 | 0.038 | 0.333 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.886 | 0.000 | 0.114 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.547 | 0.453 | 0.157 | 0.000 | 0.390 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.509 | 0.491 | 0.171 | 0.000 | 0.338 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.001 | 0.999 | 0.000 | 0.000 | 0.001 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.975 | 0.025 | 0.975 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.619 | 0.047 | 0.333 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.895 | 0.000 | 0.105 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.774 | 0.739 | 0.806 | 1.000 | 0.226 | 150 |
| blocked_obs - transient+switch | 2 | 0.753 | 0.719 | 0.787 | 0.999 | 0.245 | 150 |
| blocked_obs - transient+switch | 4 | 0.025 | 0.013 | 0.039 | 0.025 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.517 | 0.495 | 0.539 | 0.674 | 0.157 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

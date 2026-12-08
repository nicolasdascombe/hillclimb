# Probe: stop25-csv_to_json_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.761 | 0.000 | 0.239 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.003 | 0.000 | 0.997 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.453 | 0.000 | 0.547 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.388 | 0.612 | 0.000 | 0.000 | 0.388 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.007 | 0.993 | 0.000 | 0.000 | 0.007 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.337 | 0.659 | 0.000 | 0.000 | 0.337 | 0.003 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.276 | 0.724 | 0.000 | 0.000 | 0.276 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.747 | 0.000 | 0.253 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.004 | 0.000 | 0.996 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.458 | 0.000 | 0.542 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.993 | 0.985 | 0.999 | 0.993 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.659 | 0.581 | 0.733 | 0.659 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.418 | 0.378 | 0.456 | 0.724 | 0.306 | 150 |
| blocked_obs - transient+switch | all | 0.690 | 0.652 | 0.725 | 0.792 | 0.102 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

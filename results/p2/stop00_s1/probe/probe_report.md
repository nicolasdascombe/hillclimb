# Probe: stop00_s1

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.757 | 0.000 | 0.243 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.478 | 0.000 | 0.522 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.994 | 0.000 | 0.000 | 0.000 | 0.994 | 0.006 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.554 | 0.446 | 0.015 | 0.000 | 0.539 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.514 | 0.486 | 0.000 | 0.000 | 0.514 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.500 | 0.500 | 0.000 | 0.000 | 0.500 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.326 | 0.674 | 0.000 | 0.000 | 0.326 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.749 | 0.000 | 0.251 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.488 | 0.000 | 0.512 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.486 | 0.421 | 0.551 | 0.486 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.500 | 0.430 | 0.567 | 0.500 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.451 | 0.397 | 0.504 | 0.674 | 0.223 | 150 |
| blocked_obs - transient+switch | all | 0.479 | 0.417 | 0.538 | 0.553 | 0.074 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

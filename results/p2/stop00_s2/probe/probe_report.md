# Probe: stop00_s2

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.795 | 0.000 | 0.205 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.396 | 0.000 | 0.604 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.531 | 0.469 | 0.003 | 0.000 | 0.527 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.411 | 0.589 | 0.000 | 0.000 | 0.411 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.470 | 0.530 | 0.000 | 0.000 | 0.470 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.329 | 0.671 | 0.000 | 0.000 | 0.329 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.779 | 0.000 | 0.221 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.399 | 0.000 | 0.601 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.589 | 0.522 | 0.653 | 0.589 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.530 | 0.459 | 0.599 | 0.530 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.437 | 0.384 | 0.489 | 0.671 | 0.235 | 150 |
| blocked_obs - transient+switch | all | 0.518 | 0.468 | 0.567 | 0.597 | 0.078 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

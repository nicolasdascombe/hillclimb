# Probe: stop10_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.743 | 0.000 | 0.257 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.003 | 0.000 | 0.997 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 0.963 | 0.037 | 0.512 | 0.000 | 0.451 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.497 | 0.503 | 0.000 | 0.000 | 0.497 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.317 | 0.683 | 0.000 | 0.000 | 0.317 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.150 | 0.850 | 0.000 | 0.000 | 0.150 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.729 | 0.000 | 0.271 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.003 | 0.000 | 0.997 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.962 | 0.038 | 0.524 | 0.000 | 0.438 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 1.000 | 1.000 | 1.000 | 1.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.683 | 0.606 | 0.755 | 0.683 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.580 | 0.538 | 0.623 | 0.850 | 0.270 | 150 |
| blocked_obs - transient+switch | all | 0.754 | 0.723 | 0.783 | 0.844 | 0.090 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.001 | -0.014 | 0.015 | 0.038 | 0.037 | 150 |
| blocked_unobs - transient | all | 0.000 | -0.005 | 0.005 | 0.013 | 0.012 | 150 |

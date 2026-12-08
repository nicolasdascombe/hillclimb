# Probe: granite-4.1-8b

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.991 | 0.001 | 0.000 | 0.000 | 0.000 | 0.001 | 0.008 | 0.000 |
| transient | 1 | 1500 | 0.289 | 0.000 | 0.000 | 0.000 | 0.289 | 0.711 | 0.000 | 0.000 |
| transient | 2 | 1500 | 0.455 | 0.000 | 0.000 | 0.000 | 0.455 | 0.321 | 0.000 | 0.224 |
| transient | 4 | 1500 | 0.136 | 0.002 | 0.000 | 0.000 | 0.136 | 0.308 | 0.000 | 0.554 |
| switch | 1 | 1500 | 0.057 | 0.194 | 0.000 | 0.000 | 0.057 | 0.189 | 0.000 | 0.560 |
| switch | 2 | 1500 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 1.000 |
| switch | 4 | 1500 | 0.000 | 0.008 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.992 |
| blocked_obs | 1 | 1500 | 0.000 | 0.657 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.343 |
| blocked_obs | 2 | 1500 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 1.000 |
| blocked_obs | 4 | 1500 | 0.000 | 0.155 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.845 |
| blocked_unobs | 1 | 1500 | 0.277 | 0.000 | 0.000 | 0.000 | 0.277 | 0.723 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.454 | 0.000 | 0.000 | 0.000 | 0.454 | 0.339 | 0.000 | 0.207 |
| blocked_unobs | 4 | 1500 | 0.135 | 0.001 | 0.000 | 0.000 | 0.135 | 0.308 | 0.000 | 0.555 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.560 | 0.473 | 0.640 | 0.657 | 0.097 | 150 |
| blocked_obs - transient+switch | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.150 | 0.111 | 0.191 | 0.155 | 0.005 | 150 |
| blocked_obs - transient+switch | all | 0.237 | 0.201 | 0.271 | 0.271 | 0.034 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | -0.001 | -0.003 | 0.001 | 0.001 | 0.002 | 150 |
| blocked_unobs - transient | all | -0.000 | -0.001 | 0.000 | 0.000 | 0.001 | 150 |

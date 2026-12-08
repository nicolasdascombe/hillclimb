# Probe: falcon3-7b-instruct

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 0.757 | 0.092 | 0.003 | 0.000 | 0.754 | 0.000 | 0.151 | 0.000 |
| transient | 2 | 1500 | 0.660 | 0.106 | 0.061 | 0.000 | 0.599 | 0.000 | 0.234 | 0.000 |
| transient | 4 | 1500 | 0.720 | 0.165 | 0.446 | 0.000 | 0.274 | 0.000 | 0.109 | 0.007 |
| switch | 1 | 1500 | 0.461 | 0.412 | 0.000 | 0.000 | 0.461 | 0.035 | 0.092 | 0.000 |
| switch | 2 | 1500 | 0.281 | 0.660 | 0.000 | 0.000 | 0.281 | 0.000 | 0.057 | 0.002 |
| switch | 4 | 1500 | 0.485 | 0.460 | 0.112 | 0.000 | 0.373 | 0.000 | 0.035 | 0.021 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.126 | 0.871 | 0.126 | 0.000 | 0.000 | 0.000 | 0.003 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.744 | 0.099 | 0.001 | 0.000 | 0.743 | 0.000 | 0.157 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.666 | 0.119 | 0.071 | 0.000 | 0.595 | 0.000 | 0.215 | 0.000 |
| blocked_unobs | 4 | 1500 | 0.723 | 0.151 | 0.483 | 0.000 | 0.239 | 0.000 | 0.120 | 0.006 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.748 | 0.727 | 0.769 | 1.000 | 0.252 | 150 |
| blocked_obs - transient+switch | 2 | 0.617 | 0.596 | 0.640 | 1.000 | 0.383 | 150 |
| blocked_obs - transient+switch | 4 | 0.559 | 0.530 | 0.586 | 0.871 | 0.312 | 150 |
| blocked_obs - transient+switch | all | 0.641 | 0.625 | 0.658 | 0.957 | 0.316 | 150 |
| blocked_unobs - transient | 1 | 0.007 | -0.012 | 0.027 | 0.099 | 0.092 | 150 |
| blocked_unobs - transient | 2 | 0.013 | -0.009 | 0.037 | 0.119 | 0.106 | 150 |
| blocked_unobs - transient | 4 | -0.013 | -0.036 | 0.011 | 0.151 | 0.165 | 150 |
| blocked_unobs - transient | all | 0.002 | -0.010 | 0.016 | 0.123 | 0.121 | 150 |

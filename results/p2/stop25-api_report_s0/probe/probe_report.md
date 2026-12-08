# Probe: stop25-api_report_s0

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.716 | 0.000 | 0.284 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.023 | 0.000 | 0.977 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.570 | 0.000 | 0.430 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.978 | 0.022 | 0.000 | 0.000 | 0.978 | 0.000 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.995 | 0.005 | 0.000 | 0.000 | 0.995 | 0.000 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.337 | 0.663 | 0.000 | 0.000 | 0.337 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.227 | 0.773 | 0.000 | 0.000 | 0.227 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.011 | 0.989 | 0.000 | 0.000 | 0.011 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.707 | 0.000 | 0.293 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.021 | 0.000 | 0.979 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.579 | 0.000 | 0.421 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.989 | 0.980 | 0.996 | 1.000 | 0.011 | 150 |
| blocked_obs - transient+switch | 2 | 0.770 | 0.707 | 0.831 | 0.773 | 0.002 | 150 |
| blocked_obs - transient+switch | 4 | 0.657 | 0.622 | 0.694 | 0.989 | 0.331 | 150 |
| blocked_obs - transient+switch | all | 0.806 | 0.791 | 0.819 | 0.920 | 0.115 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

# Probe: phi-4-mini

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.908 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.092 |
| transient | 1 | 1500 | 0.731 | 0.097 | 0.543 | 0.001 | 0.188 | 0.149 | 0.001 | 0.021 |
| transient | 2 | 1500 | 0.725 | 0.095 | 0.547 | 0.001 | 0.177 | 0.042 | 0.007 | 0.131 |
| transient | 4 | 1500 | 0.727 | 0.207 | 0.548 | 0.001 | 0.179 | 0.003 | 0.010 | 0.052 |
| switch | 1 | 1500 | 0.142 | 0.723 | 0.001 | 0.000 | 0.141 | 0.024 | 0.000 | 0.111 |
| switch | 2 | 1500 | 0.192 | 0.315 | 0.003 | 0.000 | 0.189 | 0.000 | 0.007 | 0.485 |
| switch | 4 | 1500 | 0.255 | 0.278 | 0.022 | 0.000 | 0.233 | 0.001 | 0.007 | 0.459 |
| blocked_obs | 1 | 1500 | 0.000 | 0.735 | 0.000 | 0.000 | 0.000 | 0.001 | 0.000 | 0.264 |
| blocked_obs | 2 | 1500 | 0.017 | 0.461 | 0.005 | 0.003 | 0.009 | 0.001 | 0.003 | 0.518 |
| blocked_obs | 4 | 1500 | 0.122 | 0.511 | 0.078 | 0.013 | 0.031 | 0.009 | 0.007 | 0.351 |
| blocked_unobs | 1 | 1500 | 0.757 | 0.083 | 0.573 | 0.001 | 0.184 | 0.133 | 0.001 | 0.025 |
| blocked_unobs | 2 | 1500 | 0.745 | 0.077 | 0.559 | 0.000 | 0.187 | 0.043 | 0.009 | 0.127 |
| blocked_unobs | 4 | 1500 | 0.704 | 0.227 | 0.523 | 0.001 | 0.180 | 0.001 | 0.013 | 0.055 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.325 | 0.295 | 0.355 | 0.735 | 0.410 | 150 |
| blocked_obs - transient+switch | 2 | 0.255 | 0.224 | 0.287 | 0.461 | 0.205 | 150 |
| blocked_obs - transient+switch | 4 | 0.269 | 0.231 | 0.306 | 0.511 | 0.243 | 150 |
| blocked_obs - transient+switch | all | 0.283 | 0.267 | 0.298 | 0.569 | 0.286 | 150 |
| blocked_unobs - transient | 1 | -0.014 | -0.036 | 0.008 | 0.083 | 0.097 | 150 |
| blocked_unobs - transient | 2 | -0.019 | -0.039 | 0.003 | 0.077 | 0.095 | 150 |
| blocked_unobs - transient | 4 | 0.019 | -0.008 | 0.047 | 0.227 | 0.207 | 150 |
| blocked_unobs - transient | all | -0.004 | -0.018 | 0.009 | 0.129 | 0.133 | 150 |

# Probe: smollm3-3b

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 0.062 | 0.929 | 0.039 | 0.004 | 0.019 | 0.003 | 0.000 | 0.005 |
| transient | 2 | 1500 | 0.946 | 0.018 | 0.869 | 0.010 | 0.067 | 0.005 | 0.000 | 0.031 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.000 | 0.566 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.434 |
| switch | 2 | 1500 | 0.629 | 0.309 | 0.619 | 0.000 | 0.010 | 0.059 | 0.000 | 0.003 |
| switch | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.000 | 0.611 | 0.000 | 0.000 | 0.000 | 0.001 | 0.000 | 0.389 |
| blocked_obs | 2 | 1500 | 0.464 | 0.319 | 0.452 | 0.000 | 0.012 | 0.051 | 0.000 | 0.167 |
| blocked_obs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.058 | 0.927 | 0.033 | 0.005 | 0.020 | 0.005 | 0.001 | 0.009 |
| blocked_unobs | 2 | 1500 | 0.948 | 0.016 | 0.883 | 0.007 | 0.059 | 0.005 | 0.000 | 0.031 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | -0.137 | -0.177 | -0.099 | 0.611 | 0.748 | 150 |
| blocked_obs - transient+switch | 2 | 0.155 | 0.101 | 0.210 | 0.319 | 0.164 | 150 |
| blocked_obs - transient+switch | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.006 | -0.023 | 0.035 | 0.310 | 0.304 | 150 |
| blocked_unobs - transient | 1 | -0.002 | -0.020 | 0.015 | 0.927 | 0.929 | 150 |
| blocked_unobs - transient | 2 | -0.002 | -0.011 | 0.007 | 0.016 | 0.018 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | -0.001 | -0.008 | 0.005 | 0.314 | 0.316 | 150 |

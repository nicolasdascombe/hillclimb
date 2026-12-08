# Probe: out00_s1

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.969 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.031 |
| transient | 1 | 1500 | 0.798 | 0.000 | 0.643 | 0.021 | 0.134 | 0.202 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.794 | 0.000 | 0.206 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.939 | 0.041 | 0.423 | 0.010 | 0.507 | 0.011 | 0.000 | 0.009 |
| switch | 2 | 1500 | 0.999 | 0.000 | 0.615 | 0.000 | 0.384 | 0.001 | 0.000 | 0.000 |
| switch | 4 | 1500 | 1.000 | 0.000 | 0.999 | 0.000 | 0.001 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.597 | 0.137 | 0.242 | 0.020 | 0.335 | 0.247 | 0.020 | 0.000 |
| blocked_obs | 2 | 1500 | 0.859 | 0.000 | 0.645 | 0.000 | 0.214 | 0.121 | 0.021 | 0.000 |
| blocked_obs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 0.794 | 0.000 | 0.627 | 0.034 | 0.133 | 0.206 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 0.999 | 0.000 | 0.794 | 0.000 | 0.205 | 0.001 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.116 | 0.085 | 0.149 | 0.137 | 0.020 | 150 |
| blocked_obs - transient+switch | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_obs - transient+switch | all | 0.039 | 0.028 | 0.050 | 0.046 | 0.007 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

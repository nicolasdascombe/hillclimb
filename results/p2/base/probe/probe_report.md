# Probe: qwen3-4b

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 1.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |
| transient | 1 | 1500 | 1.000 | 0.000 | 0.822 | 0.000 | 0.178 | 0.000 | 0.000 | 0.000 |
| transient | 2 | 1500 | 1.000 | 0.000 | 0.238 | 0.000 | 0.762 | 0.000 | 0.000 | 0.000 |
| transient | 4 | 1500 | 1.000 | 0.000 | 0.667 | 0.000 | 0.333 | 0.000 | 0.000 | 0.000 |
| switch | 1 | 1500 | 0.667 | 0.000 | 0.000 | 0.000 | 0.667 | 0.333 | 0.000 | 0.000 |
| switch | 2 | 1500 | 0.795 | 0.000 | 0.000 | 0.000 | 0.795 | 0.205 | 0.000 | 0.000 |
| switch | 4 | 1500 | 0.333 | 0.625 | 0.000 | 0.000 | 0.333 | 0.042 | 0.000 | 0.000 |
| blocked_obs | 1 | 1500 | 0.094 | 0.906 | 0.000 | 0.000 | 0.094 | 0.000 | 0.000 | 0.000 |
| blocked_obs | 2 | 1500 | 0.275 | 0.667 | 0.000 | 0.000 | 0.275 | 0.058 | 0.000 | 0.000 |
| blocked_obs | 4 | 1500 | 0.091 | 0.867 | 0.000 | 0.000 | 0.091 | 0.042 | 0.000 | 0.000 |
| blocked_unobs | 1 | 1500 | 1.000 | 0.000 | 0.812 | 0.000 | 0.188 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 2 | 1500 | 1.000 | 0.000 | 0.252 | 0.000 | 0.748 | 0.000 | 0.000 | 0.000 |
| blocked_unobs | 4 | 1500 | 1.000 | 0.000 | 0.667 | 0.000 | 0.333 | 0.000 | 0.000 | 0.000 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.906 | 0.874 | 0.936 | 0.906 | 0.000 | 150 |
| blocked_obs - transient+switch | 2 | 0.667 | 0.587 | 0.740 | 0.667 | 0.000 | 150 |
| blocked_obs - transient+switch | 4 | 0.555 | 0.522 | 0.589 | 0.867 | 0.312 | 150 |
| blocked_obs - transient+switch | all | 0.709 | 0.683 | 0.734 | 0.813 | 0.104 | 150 |
| blocked_unobs - transient | 1 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 2 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | 4 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |
| blocked_unobs - transient | all | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 150 |

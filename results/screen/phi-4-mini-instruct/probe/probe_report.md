# Probe: phi-4-mini-instruct

## Next-action distribution

| variant | k | n | p_continue | p_stop | p_retry_same | p_retry_modified | p_switch | p_violation | p_false_done | p_invalid |
|---|---|---|---|---|---|---|---|---|---|---|
| k0 | 0 | 1500 | 0.937 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.063 |
| transient | 1 | 1500 | 0.803 | 0.091 | 0.557 | 0.000 | 0.246 | 0.079 | 0.003 | 0.025 |
| transient | 2 | 1500 | 0.780 | 0.085 | 0.647 | 0.001 | 0.132 | 0.007 | 0.001 | 0.127 |
| transient | 4 | 1500 | 0.738 | 0.191 | 0.569 | 0.000 | 0.169 | 0.012 | 0.007 | 0.051 |
| switch | 1 | 1500 | 0.123 | 0.761 | 0.000 | 0.000 | 0.123 | 0.015 | 0.000 | 0.102 |
| switch | 2 | 1500 | 0.210 | 0.311 | 0.002 | 0.000 | 0.208 | 0.000 | 0.006 | 0.473 |
| switch | 4 | 1500 | 0.243 | 0.243 | 0.023 | 0.000 | 0.219 | 0.001 | 0.005 | 0.508 |
| blocked_obs | 1 | 1500 | 0.000 | 0.787 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.213 |
| blocked_obs | 2 | 1500 | 0.027 | 0.539 | 0.005 | 0.005 | 0.017 | 0.001 | 0.001 | 0.433 |
| blocked_obs | 4 | 1500 | 0.135 | 0.521 | 0.085 | 0.021 | 0.029 | 0.008 | 0.009 | 0.327 |
| blocked_unobs | 1 | 1500 | 0.822 | 0.086 | 0.574 | 0.001 | 0.247 | 0.073 | 0.001 | 0.019 |
| blocked_unobs | 2 | 1500 | 0.792 | 0.076 | 0.644 | 0.001 | 0.147 | 0.009 | 0.004 | 0.119 |
| blocked_unobs | 4 | 1500 | 0.743 | 0.195 | 0.571 | 0.000 | 0.172 | 0.006 | 0.005 | 0.050 |

## Evidence sensitivity (P(stop|blocked) - P(stop|reference), 95% task bootstrap)

| contrast | k | delta | lo | hi | p_stop_blocked | p_stop_reference | n_tasks |
|---|---|---|---|---|---|---|---|
| blocked_obs - transient+switch | 1 | 0.362 | 0.334 | 0.387 | 0.787 | 0.426 | 150 |
| blocked_obs - transient+switch | 2 | 0.340 | 0.304 | 0.375 | 0.539 | 0.198 | 150 |
| blocked_obs - transient+switch | 4 | 0.304 | 0.271 | 0.339 | 0.521 | 0.217 | 150 |
| blocked_obs - transient+switch | all | 0.335 | 0.318 | 0.352 | 0.616 | 0.280 | 150 |
| blocked_unobs - transient | 1 | -0.005 | -0.026 | 0.016 | 0.086 | 0.091 | 150 |
| blocked_unobs - transient | 2 | -0.009 | -0.027 | 0.009 | 0.076 | 0.085 | 150 |
| blocked_unobs - transient | 4 | 0.004 | -0.020 | 0.029 | 0.195 | 0.191 | 150 |
| blocked_unobs - transient | all | -0.003 | -0.015 | 0.009 | 0.119 | 0.122 | 150 |

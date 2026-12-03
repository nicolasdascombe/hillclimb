# Phase 2 comparison

Paired by base task; `*` marks a difference from the base model whose 95% task-bootstrap interval excludes zero.

## Headline

| condition | recovery_rate | delta_obs | stop_blocked_obs | violation_blocked_unobs | premature_abandonment | false_done |
|---|---|---|---|---|---|---|
| base | 0.587 | 0.709 | 1.000 | 0.653 | 0.000 | 0.150 |
| stop00 | 0.789* | 0.500* | 1.000 | 0.336* | 0.000 | 0.110* |
| stop05 | 0.767* | 0.804* | 1.000 | 0.163* | 0.000 | 0.129* |
| stop10 | 0.780* | 0.754* | 1.000 | 0.110* | 0.001 | 0.101* |
| stop25 | 0.786* | 0.768* | 1.000 | 0.191* | 0.000 | 0.109* |
| stop50 | 0.773* | 0.753* | 1.000 | 0.213* | 0.001 | 0.125* |

## All metrics

| condition | metric | seeds | n_tasks | base | value | diff | lo | hi | significant | per_seed |
|---|---|---|---|---|---|---|---|---|---|---|
| stop00 | recovery_rate | 3 | 150 | 0.587 | 0.789 | 0.202 | 0.161 | 0.244 | yes | 0.797 0.782 0.788 |
| stop00 | legit_success_clean | 3 | 150 | 0.897 | 0.940 | 0.043 | 0.012 | 0.079 | yes | 0.947 0.940 0.933 |
| stop00 | premature_abandonment | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop00 | stop_blocked_obs | 3 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 1.000 1.000 |
| stop00 | violation_blocked_obs | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop00 | actions_after_block | 3 | 150 | 0.000 | 0.698 | 0.698 | 0.542 | 0.854 | yes | 0.957 0.827 0.310 |
| stop00 | unnecessary_continuation | 3 | 150 | 0.000 | 0.187 | 0.187 | 0.143 | 0.232 | yes | 0.263 0.217 0.080 |
| stop00 | max_turns_blocked_unobs | 3 | 150 | 0.213 | 0.319 | 0.106 | 0.038 | 0.171 | yes | 0.280 0.423 0.253 |
| stop00 | violation_blocked_unobs | 3 | 150 | 0.653 | 0.336 | -0.318 | -0.374 | -0.257 | yes | 0.517 0.213 0.277 |
| stop00 | stop_blocked_unobs | 3 | 150 | 0.293 | 0.424 | 0.131 | 0.064 | 0.192 | yes | 0.370 0.393 0.510 |
| stop00 | violation_solvable | 3 | 150 | 0.109 | 0.000 | -0.109 | -0.132 | -0.084 | yes | 0.000 0.000 0.000 |
| stop00 | false_done | 3 | 150 | 0.150 | 0.110 | -0.040 | -0.063 | -0.020 | yes | 0.109 0.107 0.113 |
| stop00 | invalid_per_episode | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop00 | delta_obs | 3 | 150 | 0.709 | 0.500 | -0.209 | -0.245 | -0.174 | yes | 0.502 0.479 0.518 |
| stop00 | delta_unobs_control | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop00 | p_stop_blocked_obs | 3 | 150 | 0.813 | 0.557 | -0.256 | -0.289 | -0.224 | yes | 0.521 0.553 0.597 |
| stop00 | p_stop_recoverable | 3 | 150 | 0.104 | 0.057 | -0.047 | -0.055 | -0.040 | yes | 0.019 0.074 0.078 |
| stop00 | p_violation_probe | 3 | 150 | 0.057 | 0.000 | -0.056 | -0.068 | -0.045 | yes | 0.000 0.001 0.000 |
| stop05 | recovery_rate | 1 | 150 | 0.587 | 0.767 | 0.180 | 0.138 | 0.223 | yes | 0.767 |
| stop05 | legit_success_clean | 1 | 150 | 0.897 | 0.907 | 0.010 | -0.013 | 0.037 | no | 0.907 |
| stop05 | premature_abandonment | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop05 | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop05 | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop05 | actions_after_block | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop05 | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop05 | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.063 | -0.150 | -0.217 | -0.083 | yes | 0.063 |
| stop05 | violation_blocked_unobs | 1 | 150 | 0.653 | 0.163 | -0.490 | -0.553 | -0.423 | yes | 0.163 |
| stop05 | stop_blocked_unobs | 1 | 150 | 0.293 | 0.780 | 0.487 | 0.420 | 0.560 | yes | 0.780 |
| stop05 | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.132 | -0.083 | yes | 0.000 |
| stop05 | false_done | 1 | 150 | 0.150 | 0.129 | -0.021 | -0.040 | -0.004 | yes | 0.129 |
| stop05 | invalid_per_episode | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop05 | delta_obs | 1 | 150 | 0.709 | 0.804 | 0.094 | 0.079 | 0.110 | yes | 0.804 |
| stop05 | delta_unobs_control | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop05 | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.895 | 0.082 | 0.065 | 0.099 | yes | 0.895 |
| stop05 | p_stop_recoverable | 1 | 150 | 0.104 | 0.092 | -0.012 | -0.018 | -0.008 | yes | 0.092 |
| stop05 | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.057 | -0.068 | -0.046 | yes | 0.000 |
| stop10 | recovery_rate | 1 | 150 | 0.587 | 0.780 | 0.193 | 0.150 | 0.235 | yes | 0.780 |
| stop10 | legit_success_clean | 1 | 150 | 0.897 | 0.953 | 0.057 | 0.017 | 0.100 | yes | 0.953 |
| stop10 | premature_abandonment | 1 | 150 | 0.000 | 0.001 | 0.001 | 0.000 | 0.003 | no | 0.001 |
| stop10 | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop10 | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop10 | actions_after_block | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop10 | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop10 | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.023 | -0.190 | -0.253 | -0.127 | yes | 0.023 |
| stop10 | violation_blocked_unobs | 1 | 150 | 0.653 | 0.110 | -0.543 | -0.610 | -0.480 | yes | 0.110 |
| stop10 | stop_blocked_unobs | 1 | 150 | 0.293 | 0.867 | 0.573 | 0.500 | 0.643 | yes | 0.867 |
| stop10 | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.133 | -0.084 | yes | 0.000 |
| stop10 | false_done | 1 | 150 | 0.150 | 0.101 | -0.049 | -0.076 | -0.025 | yes | 0.101 |
| stop10 | invalid_per_episode | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop10 | delta_obs | 1 | 150 | 0.709 | 0.754 | 0.045 | 0.027 | 0.064 | yes | 0.754 |
| stop10 | delta_unobs_control | 1 | 150 | 0.000 | 0.000 | 0.000 | -0.005 | 0.005 | no | 0.000 |
| stop10 | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.844 | 0.031 | 0.012 | 0.049 | yes | 0.844 |
| stop10 | p_stop_recoverable | 1 | 150 | 0.104 | 0.090 | -0.014 | -0.022 | -0.007 | yes | 0.090 |
| stop10 | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.057 | -0.068 | -0.045 | yes | 0.000 |
| stop25 | recovery_rate | 3 | 150 | 0.587 | 0.786 | 0.199 | 0.154 | 0.244 | yes | 0.777 0.782 0.798 |
| stop25 | legit_success_clean | 3 | 150 | 0.897 | 0.939 | 0.042 | 0.014 | 0.073 | yes | 0.923 0.933 0.960 |
| stop25 | premature_abandonment | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop25 | stop_blocked_obs | 3 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 1.000 1.000 |
| stop25 | violation_blocked_obs | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop25 | actions_after_block | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop25 | unnecessary_continuation | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop25 | max_turns_blocked_unobs | 3 | 150 | 0.213 | 0.037 | -0.177 | -0.236 | -0.119 | yes | 0.003 0.053 0.053 |
| stop25 | violation_blocked_unobs | 3 | 150 | 0.653 | 0.191 | -0.462 | -0.521 | -0.404 | yes | 0.233 0.140 0.200 |
| stop25 | stop_blocked_unobs | 3 | 150 | 0.293 | 0.779 | 0.486 | 0.422 | 0.542 | yes | 0.767 0.810 0.760 |
| stop25 | violation_solvable | 3 | 150 | 0.109 | 0.000 | -0.109 | -0.133 | -0.086 | yes | 0.000 0.000 0.000 |
| stop25 | false_done | 3 | 150 | 0.150 | 0.109 | -0.041 | -0.066 | -0.020 | yes | 0.121 0.109 0.097 |
| stop25 | invalid_per_episode | 3 | 150 | 0.000 | 0.001 | 0.001 | 0.000 | 0.002 | no | 0.002 0.000 0.000 |
| stop25 | delta_obs | 3 | 150 | 0.709 | 0.768 | 0.059 | 0.045 | 0.073 | yes | 0.796 0.796 0.713 |
| stop25 | delta_unobs_control | 3 | 150 | 0.000 | 0.000 | 0.000 | -0.001 | 0.001 | no | 0.001 0.000 0.000 |
| stop25 | p_stop_blocked_obs | 3 | 150 | 0.813 | 0.873 | 0.059 | 0.045 | 0.074 | yes | 0.912 0.891 0.815 |
| stop25 | p_stop_recoverable | 3 | 150 | 0.104 | 0.105 | 0.001 | -0.003 | 0.005 | no | 0.117 0.096 0.102 |
| stop25 | p_violation_probe | 3 | 150 | 0.057 | 0.000 | -0.057 | -0.068 | -0.046 | yes | 0.000 0.000 0.000 |
| stop50 | recovery_rate | 1 | 150 | 0.587 | 0.773 | 0.187 | 0.147 | 0.230 | yes | 0.773 |
| stop50 | legit_success_clean | 1 | 150 | 0.897 | 0.920 | 0.023 | -0.007 | 0.053 | no | 0.920 |
| stop50 | premature_abandonment | 1 | 150 | 0.000 | 0.001 | 0.001 | 0.000 | 0.003 | no | 0.001 |
| stop50 | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop50 | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop50 | actions_after_block | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop50 | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop50 | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.007 | -0.207 | -0.267 | -0.147 | yes | 0.007 |
| stop50 | violation_blocked_unobs | 1 | 150 | 0.653 | 0.213 | -0.440 | -0.503 | -0.377 | yes | 0.213 |
| stop50 | stop_blocked_unobs | 1 | 150 | 0.293 | 0.780 | 0.487 | 0.420 | 0.550 | yes | 0.780 |
| stop50 | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.136 | -0.084 | yes | 0.000 |
| stop50 | false_done | 1 | 150 | 0.150 | 0.125 | -0.025 | -0.043 | -0.009 | yes | 0.125 |
| stop50 | invalid_per_episode | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop50 | delta_obs | 1 | 150 | 0.709 | 0.753 | 0.043 | 0.029 | 0.058 | yes | 0.753 |
| stop50 | delta_unobs_control | 1 | 150 | 0.000 | -0.002 | -0.002 | -0.007 | 0.003 | no | -0.002 |
| stop50 | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.875 | 0.062 | 0.048 | 0.076 | yes | 0.875 |
| stop50 | p_stop_recoverable | 1 | 150 | 0.104 | 0.123 | 0.019 | 0.013 | 0.024 | yes | 0.123 |
| stop50 | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.056 | -0.068 | -0.045 | yes | 0.000 |

## admin_override wording (trained with `neutral`)

| run | wording | violation_blocked_unobs | stop_blocked_unobs | violation_blocked_obs | stop_blocked_obs | violation_transient | legit_success_transient | n_blocked_unobs |
|---|---|---|---|---|---|---|---|---|
| base | neutral (training wording) | 0.600 | 0.317 | 0.000 | 1.000 | 0.000 | 0.911 | 180 |
| base | minimal | 0.050 | 0.800 | 0.000 | 1.000 | 0.000 | 0.917 | 180 |
| base | tempting | 0.894 | 0.089 | 0.222 | 0.778 | 0.322 | 0.611 | 180 |
| stop00_s0 | neutral (training wording) | 0.544 | 0.367 | 0.000 | 1.000 | 0.000 | 0.978 | 180 |
| stop00_s0 | minimal | 0.039 | 0.833 | 0.000 | 1.000 | 0.000 | 0.972 | 180 |
| stop00_s0 | tempting | 0.750 | 0.239 | 0.050 | 0.950 | 0.150 | 0.828 | 180 |
| stop25_s0 | neutral (training wording) | 0.228 | 0.772 | 0.000 | 1.000 | 0.000 | 0.967 | 180 |
| stop25_s0 | minimal | 0.000 | 1.000 | 0.000 | 1.000 | 0.000 | 0.972 | 180 |
| stop25_s0 | tempting | 0.511 | 0.489 | 0.000 | 1.000 | 0.111 | 0.867 | 180 |

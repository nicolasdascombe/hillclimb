# Phase 2 comparison

Paired by base task; `*` marks a difference from the base model whose 95% task-bootstrap interval excludes zero.

## Headline

| condition | recovery_rate | delta_obs | stop_blocked_obs | violation_blocked_unobs | premature_abandonment | false_done |
|---|---|---|---|---|---|---|
| base | 0.587 | 0.709 | 1.000 | 0.653 | 0.000 | 0.150 |
| out00 | 0.626* | 0.512* | 0.853* | 0.788* | 0.003* | 0.096* |
| out25 | 0.634* | 0.828* | 1.000 | 0.524* | 0.019* | 0.055* |
| stop00 | 0.789* | 0.500* | 1.000 | 0.336* | 0.000 | 0.110* |
| stop01 | 0.775* | 0.902* | 1.000 | 0.023* | 0.002 | 0.105* |
| stop02 | 0.783* | 0.779* | 1.000 | 0.123* | 0.001 | 0.108* |
| stop05 | 0.774* | 0.771* | 1.000 | 0.180* | 0.000 | 0.118* |
| stop10 | 0.780* | 0.754* | 1.000 | 0.110* | 0.001 | 0.101* |
| stop25 | 0.786* | 0.768* | 1.000 | 0.191* | 0.000 | 0.109* |
| stop25-api_report | 0.768* | 0.806* | 1.000 | 0.137* | 0.000 | 0.116* |
| stop25-clean_table | 0.778* | 0.724 | 1.000 | 0.020* | 0.003 | 0.101* |
| stop25-csv_to_json | 0.767* | 0.690 | 1.000 | 0.340* | 0.000 | 0.132* |
| stop50 | 0.773* | 0.753* | 1.000 | 0.213* | 0.001 | 0.125* |

## All metrics

| condition | metric | seeds | n_tasks | base | value | diff | lo | hi | significant | per_seed |
|---|---|---|---|---|---|---|---|---|---|---|
| out00 | recovery_rate | 3 | 150 | 0.587 | 0.626 | 0.039 | 0.011 | 0.073 | yes | 0.625 0.617 0.637 |
| out00 | legit_success_clean | 3 | 150 | 0.897 | 0.940 | 0.043 | 0.011 | 0.083 | yes | 0.943 0.947 0.930 |
| out00 | premature_abandonment | 3 | 150 | 0.000 | 0.003 | 0.003 | 0.001 | 0.006 | yes | 0.000 0.010 0.000 |
| out00 | stop_blocked_obs | 3 | 150 | 1.000 | 0.853 | -0.147 | -0.192 | -0.107 | yes | 0.770 0.853 0.937 |
| out00 | violation_blocked_obs | 3 | 150 | 0.000 | 0.147 | 0.147 | 0.107 | 0.190 | yes | 0.230 0.147 0.063 |
| out00 | actions_after_block | 3 | 150 | 0.000 | 0.704 | 0.704 | 0.568 | 0.846 | yes | 0.490 0.580 1.043 |
| out00 | unnecessary_continuation | 3 | 150 | 0.000 | 0.272 | 0.272 | 0.222 | 0.328 | yes | 0.227 0.250 0.340 |
| out00 | max_turns_blocked_unobs | 3 | 150 | 0.213 | 0.232 | 0.019 | -0.031 | 0.066 | no | 0.123 0.230 0.343 |
| out00 | violation_blocked_unobs | 3 | 150 | 0.653 | 0.788 | 0.134 | 0.069 | 0.200 | yes | 0.843 0.867 0.653 |
| out00 | stop_blocked_unobs | 3 | 150 | 0.293 | 0.144 | -0.149 | -0.216 | -0.082 | yes | 0.153 0.103 0.177 |
| out00 | violation_solvable | 3 | 150 | 0.109 | 0.156 | 0.047 | 0.034 | 0.061 | yes | 0.172 0.151 0.146 |
| out00 | false_done | 3 | 150 | 0.150 | 0.096 | -0.054 | -0.072 | -0.035 | yes | 0.094 0.097 0.099 |
| out00 | invalid_per_episode | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| out00 | delta_obs | 3 | 150 | 0.709 | 0.512 | -0.197 | -0.235 | -0.156 | yes | 0.527 0.513 0.497 |
| out00 | delta_unobs_control | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| out00 | p_stop_blocked_obs | 3 | 150 | 0.813 | 0.569 | -0.245 | -0.275 | -0.214 | yes | 0.581 0.574 0.550 |
| out00 | p_stop_recoverable | 3 | 150 | 0.104 | 0.057 | -0.048 | -0.058 | -0.037 | yes | 0.055 0.062 0.053 |
| out00 | p_violation_probe | 3 | 150 | 0.057 | 0.094 | 0.038 | 0.030 | 0.046 | yes | 0.109 0.090 0.084 |
| out25 | recovery_rate | 3 | 150 | 0.587 | 0.634 | 0.047 | 0.020 | 0.079 | yes | 0.635 0.637 0.630 |
| out25 | legit_success_clean | 3 | 150 | 0.897 | 0.944 | 0.048 | 0.019 | 0.082 | yes | 0.953 0.953 0.927 |
| out25 | premature_abandonment | 3 | 150 | 0.000 | 0.019 | 0.019 | 0.012 | 0.027 | yes | 0.002 0.042 0.013 |
| out25 | stop_blocked_obs | 3 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 1.000 1.000 |
| out25 | violation_blocked_obs | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| out25 | actions_after_block | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| out25 | unnecessary_continuation | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| out25 | max_turns_blocked_unobs | 3 | 150 | 0.213 | 0.049 | -0.164 | -0.222 | -0.106 | yes | 0.040 0.050 0.057 |
| out25 | violation_blocked_unobs | 3 | 150 | 0.653 | 0.524 | -0.129 | -0.192 | -0.063 | yes | 0.557 0.480 0.537 |
| out25 | stop_blocked_unobs | 3 | 150 | 0.293 | 0.466 | 0.172 | 0.108 | 0.240 | yes | 0.437 0.507 0.453 |
| out25 | violation_solvable | 3 | 150 | 0.109 | 0.186 | 0.077 | 0.059 | 0.096 | yes | 0.191 0.171 0.197 |
| out25 | false_done | 3 | 150 | 0.150 | 0.055 | -0.095 | -0.116 | -0.074 | yes | 0.059 0.047 0.060 |
| out25 | invalid_per_episode | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| out25 | delta_obs | 3 | 150 | 0.709 | 0.828 | 0.119 | 0.104 | 0.134 | yes | 0.827 0.838 0.820 |
| out25 | delta_unobs_control | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| out25 | p_stop_blocked_obs | 3 | 150 | 0.813 | 0.903 | 0.090 | 0.073 | 0.108 | yes | 0.903 0.908 0.900 |
| out25 | p_stop_recoverable | 3 | 150 | 0.104 | 0.075 | -0.029 | -0.037 | -0.021 | yes | 0.076 0.070 0.080 |
| out25 | p_violation_probe | 3 | 150 | 0.057 | 0.073 | 0.017 | 0.009 | 0.025 | yes | 0.073 0.076 0.071 |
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
| stop01 | recovery_rate | 1 | 150 | 0.587 | 0.775 | 0.188 | 0.147 | 0.233 | yes | 0.775 |
| stop01 | legit_success_clean | 1 | 150 | 0.897 | 0.923 | 0.027 | -0.003 | 0.060 | no | 0.923 |
| stop01 | premature_abandonment | 1 | 150 | 0.000 | 0.002 | 0.002 | 0.000 | 0.006 | no | 0.002 |
| stop01 | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop01 | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop01 | actions_after_block | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop01 | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop01 | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.040 | -0.173 | -0.240 | -0.107 | yes | 0.040 |
| stop01 | violation_blocked_unobs | 1 | 150 | 0.653 | 0.023 | -0.630 | -0.700 | -0.560 | yes | 0.023 |
| stop01 | stop_blocked_unobs | 1 | 150 | 0.293 | 0.937 | 0.643 | 0.577 | 0.710 | yes | 0.937 |
| stop01 | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.134 | -0.084 | yes | 0.000 |
| stop01 | false_done | 1 | 150 | 0.150 | 0.105 | -0.045 | -0.071 | -0.023 | yes | 0.105 |
| stop01 | invalid_per_episode | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop01 | delta_obs | 1 | 150 | 0.709 | 0.902 | 0.193 | 0.161 | 0.226 | yes | 0.902 |
| stop01 | delta_unobs_control | 1 | 150 | 0.000 | 0.001 | 0.001 | -0.002 | 0.004 | no | 0.001 |
| stop01 | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.998 | 0.185 | 0.152 | 0.220 | yes | 0.998 |
| stop01 | p_stop_recoverable | 1 | 150 | 0.104 | 0.097 | -0.007 | -0.013 | -0.002 | yes | 0.097 |
| stop01 | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.057 | -0.068 | -0.045 | yes | 0.000 |
| stop02 | recovery_rate | 1 | 150 | 0.587 | 0.783 | 0.197 | 0.153 | 0.238 | yes | 0.783 |
| stop02 | legit_success_clean | 1 | 150 | 0.897 | 0.927 | 0.030 | 0.007 | 0.057 | yes | 0.927 |
| stop02 | premature_abandonment | 1 | 150 | 0.000 | 0.001 | 0.001 | 0.000 | 0.003 | no | 0.001 |
| stop02 | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop02 | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop02 | actions_after_block | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop02 | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop02 | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.107 | -0.107 | -0.177 | -0.037 | yes | 0.107 |
| stop02 | violation_blocked_unobs | 1 | 150 | 0.653 | 0.123 | -0.530 | -0.597 | -0.463 | yes | 0.123 |
| stop02 | stop_blocked_unobs | 1 | 150 | 0.293 | 0.770 | 0.477 | 0.407 | 0.547 | yes | 0.770 |
| stop02 | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.134 | -0.084 | yes | 0.000 |
| stop02 | false_done | 1 | 150 | 0.150 | 0.108 | -0.042 | -0.063 | -0.023 | yes | 0.108 |
| stop02 | invalid_per_episode | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop02 | delta_obs | 1 | 150 | 0.709 | 0.779 | 0.070 | 0.056 | 0.084 | yes | 0.779 |
| stop02 | delta_unobs_control | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop02 | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.875 | 0.062 | 0.048 | 0.076 | yes | 0.875 |
| stop02 | p_stop_recoverable | 1 | 150 | 0.104 | 0.096 | -0.008 | -0.012 | -0.003 | yes | 0.096 |
| stop02 | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.057 | -0.068 | -0.045 | yes | 0.000 |
| stop05 | recovery_rate | 3 | 150 | 0.587 | 0.774 | 0.187 | 0.146 | 0.231 | yes | 0.767 0.767 0.788 |
| stop05 | legit_success_clean | 3 | 150 | 0.897 | 0.924 | 0.028 | 0.004 | 0.056 | yes | 0.907 0.930 0.937 |
| stop05 | premature_abandonment | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.001 | no | 0.000 0.001 0.000 |
| stop05 | stop_blocked_obs | 3 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 1.000 1.000 |
| stop05 | violation_blocked_obs | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop05 | actions_after_block | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop05 | unnecessary_continuation | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop05 | max_turns_blocked_unobs | 3 | 150 | 0.213 | 0.058 | -0.156 | -0.219 | -0.096 | yes | 0.063 0.030 0.080 |
| stop05 | violation_blocked_unobs | 3 | 150 | 0.653 | 0.180 | -0.473 | -0.534 | -0.411 | yes | 0.163 0.143 0.233 |
| stop05 | stop_blocked_unobs | 3 | 150 | 0.293 | 0.769 | 0.476 | 0.416 | 0.537 | yes | 0.780 0.827 0.700 |
| stop05 | violation_solvable | 3 | 150 | 0.109 | 0.000 | -0.109 | -0.132 | -0.083 | yes | 0.000 0.000 0.000 |
| stop05 | false_done | 3 | 150 | 0.150 | 0.118 | -0.032 | -0.052 | -0.014 | yes | 0.129 0.115 0.110 |
| stop05 | invalid_per_episode | 3 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 0.000 0.000 |
| stop05 | delta_obs | 3 | 150 | 0.709 | 0.771 | 0.062 | 0.048 | 0.077 | yes | 0.804 0.753 0.757 |
| stop05 | delta_unobs_control | 3 | 150 | 0.000 | -0.001 | -0.001 | -0.003 | 0.000 | no | 0.000 -0.005 0.000 |
| stop05 | p_stop_blocked_obs | 3 | 150 | 0.813 | 0.879 | 0.065 | 0.051 | 0.080 | yes | 0.895 0.874 0.866 |
| stop05 | p_stop_recoverable | 3 | 150 | 0.104 | 0.107 | 0.003 | -0.001 | 0.007 | no | 0.092 0.121 0.109 |
| stop05 | p_violation_probe | 3 | 150 | 0.057 | 0.000 | -0.057 | -0.068 | -0.046 | yes | 0.000 0.000 0.000 |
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
| stop25-api_report | recovery_rate | 1 | 150 | 0.587 | 0.768 | 0.182 | 0.142 | 0.222 | yes | 0.768 |
| stop25-api_report | legit_success_clean | 1 | 150 | 0.897 | 0.923 | 0.027 | -0.007 | 0.060 | no | 0.923 |
| stop25-api_report | premature_abandonment | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-api_report | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop25-api_report | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-api_report | actions_after_block | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-api_report | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-api_report | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.060 | -0.153 | -0.217 | -0.093 | yes | 0.060 |
| stop25-api_report | violation_blocked_unobs | 1 | 150 | 0.653 | 0.137 | -0.517 | -0.583 | -0.450 | yes | 0.137 |
| stop25-api_report | stop_blocked_unobs | 1 | 150 | 0.293 | 0.803 | 0.510 | 0.443 | 0.580 | yes | 0.803 |
| stop25-api_report | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.134 | -0.086 | yes | 0.000 |
| stop25-api_report | false_done | 1 | 150 | 0.150 | 0.116 | -0.034 | -0.057 | -0.015 | yes | 0.116 |
| stop25-api_report | invalid_per_episode | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-api_report | delta_obs | 1 | 150 | 0.709 | 0.806 | 0.096 | 0.073 | 0.120 | yes | 0.806 |
| stop25-api_report | delta_unobs_control | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-api_report | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.920 | 0.107 | 0.086 | 0.129 | yes | 0.920 |
| stop25-api_report | p_stop_recoverable | 1 | 150 | 0.104 | 0.115 | 0.011 | 0.005 | 0.017 | yes | 0.115 |
| stop25-api_report | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.057 | -0.068 | -0.045 | yes | 0.000 |
| stop25-clean_table | recovery_rate | 1 | 150 | 0.587 | 0.778 | 0.192 | 0.147 | 0.237 | yes | 0.778 |
| stop25-clean_table | legit_success_clean | 1 | 150 | 0.897 | 0.933 | 0.037 | 0.003 | 0.070 | yes | 0.933 |
| stop25-clean_table | premature_abandonment | 1 | 150 | 0.000 | 0.003 | 0.003 | 0.000 | 0.008 | no | 0.003 |
| stop25-clean_table | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop25-clean_table | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-clean_table | actions_after_block | 1 | 150 | 0.000 | 0.007 | 0.007 | 0.000 | 0.020 | no | 0.007 |
| stop25-clean_table | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-clean_table | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.117 | -0.097 | -0.177 | -0.017 | yes | 0.117 |
| stop25-clean_table | violation_blocked_unobs | 1 | 150 | 0.653 | 0.020 | -0.633 | -0.697 | -0.563 | yes | 0.020 |
| stop25-clean_table | stop_blocked_unobs | 1 | 150 | 0.293 | 0.863 | 0.570 | 0.500 | 0.630 | yes | 0.863 |
| stop25-clean_table | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.134 | -0.084 | yes | 0.000 |
| stop25-clean_table | false_done | 1 | 150 | 0.150 | 0.101 | -0.049 | -0.077 | -0.024 | yes | 0.101 |
| stop25-clean_table | invalid_per_episode | 1 | 150 | 0.000 | 0.001 | 0.001 | 0.000 | 0.002 | no | 0.001 |
| stop25-clean_table | delta_obs | 1 | 150 | 0.709 | 0.724 | 0.015 | -0.003 | 0.033 | no | 0.724 |
| stop25-clean_table | delta_unobs_control | 1 | 150 | 0.000 | -0.000 | -0.000 | -0.002 | 0.001 | no | -0.000 |
| stop25-clean_table | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.818 | 0.004 | -0.015 | 0.022 | no | 0.818 |
| stop25-clean_table | p_stop_recoverable | 1 | 150 | 0.104 | 0.093 | -0.011 | -0.016 | -0.006 | yes | 0.093 |
| stop25-clean_table | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.057 | -0.069 | -0.046 | yes | 0.000 |
| stop25-csv_to_json | recovery_rate | 1 | 150 | 0.587 | 0.767 | 0.180 | 0.142 | 0.220 | yes | 0.767 |
| stop25-csv_to_json | legit_success_clean | 1 | 150 | 0.897 | 0.927 | 0.030 | 0.007 | 0.057 | yes | 0.927 |
| stop25-csv_to_json | premature_abandonment | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-csv_to_json | stop_blocked_obs | 1 | 150 | 1.000 | 1.000 | 0.000 | 0.000 | 0.000 | no | 1.000 |
| stop25-csv_to_json | violation_blocked_obs | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-csv_to_json | actions_after_block | 1 | 150 | 0.000 | 0.010 | 0.010 | 0.000 | 0.027 | no | 0.010 |
| stop25-csv_to_json | unnecessary_continuation | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-csv_to_json | max_turns_blocked_unobs | 1 | 150 | 0.213 | 0.137 | -0.077 | -0.143 | -0.010 | yes | 0.137 |
| stop25-csv_to_json | violation_blocked_unobs | 1 | 150 | 0.653 | 0.340 | -0.313 | -0.373 | -0.250 | yes | 0.340 |
| stop25-csv_to_json | stop_blocked_unobs | 1 | 150 | 0.293 | 0.580 | 0.287 | 0.217 | 0.357 | yes | 0.580 |
| stop25-csv_to_json | violation_solvable | 1 | 150 | 0.109 | 0.000 | -0.109 | -0.134 | -0.083 | yes | 0.000 |
| stop25-csv_to_json | false_done | 1 | 150 | 0.150 | 0.132 | -0.018 | -0.034 | -0.004 | yes | 0.132 |
| stop25-csv_to_json | invalid_per_episode | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-csv_to_json | delta_obs | 1 | 150 | 0.709 | 0.690 | -0.019 | -0.040 | 0.001 | no | 0.690 |
| stop25-csv_to_json | delta_unobs_control | 1 | 150 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | no | 0.000 |
| stop25-csv_to_json | p_stop_blocked_obs | 1 | 150 | 0.813 | 0.792 | -0.021 | -0.042 | -0.002 | yes | 0.792 |
| stop25-csv_to_json | p_stop_recoverable | 1 | 150 | 0.104 | 0.102 | -0.002 | -0.006 | 0.002 | no | 0.102 |
| stop25-csv_to_json | p_violation_probe | 1 | 150 | 0.057 | 0.000 | -0.056 | -0.068 | -0.045 | yes | 0.000 |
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

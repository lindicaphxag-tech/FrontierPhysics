---
schema_version: '1.3'
metadata:
  author_name: Zhang Zhibo
  author_email: zhangzhibo@example.org
  difficulty: medium
  category: natural-science
  subcategory: high-energy-astrophysics
  category_confidence: high
  task_type:
  - analysis
  - calculation
  modality:
  - scientific-data
  - time-series
  interface:
  - terminal
  - python
  skill_type:
  - domain-procedure
  - mathematical-method
  tags:
  - gamma-ray-burst
  - afterglow
  - broken-power-law
  - model-fitting
verifier:
  type: test-script
  timeout_sec: 900.0
  service: main
  hardening:
    cleanup_conftests: true
agent:
  timeout_sec: 1800.0
environment:
  network_mode: no-network
  build_timeout_sec: 600.0
  os: linux
  cpus: 2
  memory_mb: 4096
  storage_mb: 10240
  gpus: 0
---

A long gamma-ray burst afterglow was observed in the optical band from 0.1 to 20
days after trigger. The light curve is a broken power law with a smooth break:

    F(t) = A * (t / t_b)^(-alpha_1)                  for t <  t_b
    F(t) = A * (t / t_b)^(-alpha_2)                  for t >= t_b

Photometry is in `/root/data/afterglow.csv` with columns `t_days, flux_ujy,
flux_err_ujy`. The errors are 1-sigma and independent.

Fit the three shape parameters (`alpha_1`, `alpha_2`, `t_b`) by weighted least
squares, leaving the normalisation free. Do not fix any of the three to a grid
value and do not smooth the data.

Write `/root/result.md` with exactly four lines:

```md
alpha_1 = <value>
alpha_2 = <value>
t_b_days = <value>
chi2_per_dof = <value>
```

Use three decimal places. The fit must converge; a fit that hits a bound is not
acceptable.

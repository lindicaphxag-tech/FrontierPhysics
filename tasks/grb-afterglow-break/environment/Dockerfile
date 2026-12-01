FROM python:3.12-slim
RUN pip install --no-cache-dir numpy==2.1.1 scipy==1.14.1 pytest==8.4.1
RUN mkdir -p /root/data && python3 - <<'PY'
import numpy as np, csv, pathlib
rng = np.random.default_rng(11)
true = dict(alpha1=0.50, alpha2=1.20, tb=1.50, A=1000.0)
t = np.concatenate([np.geomspace(0.1, 1.4, 22), np.geomspace(1.6, 20.0, 22)])
f = np.where(t < true['tb'],
             true['A'] * (t / true['tb']) ** (-true['alpha1']),
             true['A'] * (t / true['tb']) ** (-true['alpha2']))
err = 0.05 * f
obs = f + rng.normal(0, err)
rows = list(zip(t, obs, err))
with pathlib.Path('/root/data/afterglow.csv').open('w', newline='') as fh:
    w = csv.writer(fh)
    w.writerow(['t_days', 'flux_ujy', 'flux_err_ujy'])
    for r in rows:
        w.writerow([f'{r[0]:.6f}', f'{r[1]:.4f}', f'{r[2]:.4f}'])
PY
WORKDIR /root

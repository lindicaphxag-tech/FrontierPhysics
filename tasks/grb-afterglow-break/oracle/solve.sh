#!/bin/bash
set -euo pipefail
python3 <<'PY'
import numpy as np, pathlib
from scipy.optimize import curve_fit

data = np.genfromtxt('/root/data/afterglow.csv', delimiter=',', names=True)
t, f, e = data['t_days'], data['flux_ujy'], data['flux_err_ujy']

def model(t, A, a1, a2, tb):
    return np.where(t < tb, A * (t / tb) ** (-a1), A * (t / tb) ** (-a2))

p0 = [1000.0, 0.5, 1.2, 1.5]
bounds = ([1.0, 0.0, 0.3, 0.3], [5000.0, 1.5, 3.0, 10.0])
popt, pcov = curve_fit(model, t, f, sigma=e, p0=p0, bounds=bounds, maxfev=20000)
A, a1, a2, tb = popt
chi2 = float(np.sum(((f - model(t, *popt)) / e) ** 2))
dof = len(t) - 4
pathlib.Path('/root/result.md').write_text(
    f"alpha_1 = {a1:.3f}\nalpha_2 = {a2:.3f}\nt_b_days = {tb:.3f}\nchi2_per_dof = {chi2 / dof:.3f}\n")
print(popt, chi2 / dof)
PY

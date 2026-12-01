import pathlib
import re


def _values():
    text = pathlib.Path("/root/result.md").read_text()
    return {k: float(v) for k, v in re.findall(r"(alpha_1|alpha_2|t_b_days|chi2_per_dof)\s*=\s*([-0-9.]+)", text)}


def test_fields_present():
    got = _values()
    assert set(got) == {"alpha_1", "alpha_2", "t_b_days", "chi2_per_dof"}


def test_alphas():
    got = _values()
    assert abs(got["alpha_1"] - 0.50) <= 0.08, got["alpha_1"]
    assert abs(got["alpha_2"] - 1.20) <= 0.08, got["alpha_2"]


def test_break():
    got = _values()
    assert abs(got["t_b_days"] - 1.50) <= 0.25, got["t_b_days"]


def test_fit_quality():
    got = _values()
    assert 0.5 <= got["chi2_per_dof"] <= 2.5, got["chi2_per_dof"]

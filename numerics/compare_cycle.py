"""Independent check of the Section 3 orbit using periodic collocation."""
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from scipy.integrate import solve_bvp, solve_ivp

R = 20.95  # sigma = 3, b = 1
OMEGA = 2 * np.sqrt(6)


def approximation(s):
    """Second-order expansion from Section 3 on a normalized period."""
    mu = R - 21
    rho = 11 / 1087 * np.sqrt(-10870 * mu)
    theta = 2 * np.pi * s
    c, d = np.cos(theta), np.sin(theta)
    c2, d2 = np.cos(2 * theta), np.sin(2 * theta)
    a = np.sqrt(5)
    base = 2 * a + mu / (4 * a) - rho**2 * 7 * a / 200
    x = base + rho*c + rho**2 * (
        371*a/14520*c2 + 29*np.sqrt(30)/10890*d2)
    y = base + rho*(c - OMEGA/3*d) + rho**2 * (
        2041*a/43560*c2 - 19*np.sqrt(30)/605*d2)
    z = R - 1 + rho/a*(4*c + 2*OMEGA/3*d) + rho**2 * (
        -1/5 + 181/1089*c2 + 16*np.sqrt(6)/363*d2)
    return np.array([x, y, z])


def lorenz(t, u):
    x, y, z = u
    return np.array([3*(y-x), x*(R-z)-y, x*y-z])


def compute_cycle():
    mesh = np.linspace(0, 1, 129)
    guess = approximation(mesh)
    # Remove time-translation freedom with a transverse plane at the guess.
    tangent = lorenz(0, guess[:, 0])

    def boundary(left, right, period):
        return np.r_[left-right, tangent @ (left-guess[:, 0])]

    result = solve_bvp(lambda s, u, p: p[0]*lorenz(s, u), boundary,
                       mesh, guess, p=[2*np.pi/OMEGA], tol=1e-9, max_nodes=5000)
    if not result.success:
        raise RuntimeError(result.message)
    period = result.p[0]
    if not 1.2 < period < 1.4 or np.ptp(result.y[0]) < 0.1:
        raise RuntimeError("Unexpected period or collapse to equilibrium")
    # Validate periodicity by independent forward integration for one turn.
    u0 = result.y[:, 0]
    check = solve_ivp(lorenz, (0, period), u0, method="DOP853",
                      rtol=1e-12, atol=1e-13)
    closure = np.linalg.norm(check.y[:, -1]-u0)
    if not check.success or closure > 1e-8:
        raise RuntimeError("Orbit failed the one-period return test")
    print(f"Period = {period:.9f}, return error = {closure:.2e}")
    return result


def main():
    orbit = compute_cycle()
    s = np.linspace(0, 1, 1001)
    numerical, analytic = orbit.sol(s), approximation(s)
    fig, axes = plt.subplots(1, 2, figsize=(10, 4.4))
    for ax, j in zip(axes, (1, 2)):
        ax.plot(numerical[0], numerical[j], color="#173F65", lw=3,
                label="Periodic collocation")
        ax.plot(analytic[0], analytic[j], color="#D05125", lw=1.8,
                ls=(0, (4, 3)), label="Second-order approximation")
        ax.scatter(np.sqrt(R-1), np.sqrt(R-1) if j == 1 else R-1,
                   color="#173F65", s=20, label="Equilibrium")
        ax.set(xlabel="x", ylabel="yz"[j-1])
        ax.spines[["top", "right"]].set_visible(False)
        ax.grid(alpha=0.17)
    fig.suptitle("Unstable Lorenz cycle at r = 20.95   ·   σ = 3, b = 1",
                 fontsize=15, weight="semibold", color="#173F65")
    fig.legend(*axes[0].get_legend_handles_labels(), loc="lower center",
               ncol=3, frameon=False)
    fig.tight_layout(rect=(0, 0.08, 1, 0.98))
    fig.savefig(Path(__file__).with_name("cycle.png"), dpi=180)


if __name__ == "__main__":
    main()

# Subcritical Hopf bifurcation in the Lorenz equations by perturbation analysis

**Prakash Pant** · University of Vermont · December 2026

[Read the paper and MATLAB supplement](paper/lorenz-hopf.pdf) · [arXiv:2612.49826](https://arxiv.org/abs/2612.49826) · [DOI](https://doi.org/10.48550/arXiv.2612.49826)

What happens to the periodic orbit near the Hopf bifurcation of the Lorenz equations? For $b>0$ and $\sigma>b+1$, the two nonzero equilibria undergo a subcritical Hopf bifurcation at

$$
r_H = \frac{\sigma(\sigma+b+3)}{\sigma-b-1}.
$$

The paper uses multiple scales to derive the radial amplitude equation and establish the sign of its cubic coefficient. A second-order expansion predicts the unstable periodic orbit just below $r_H$.

## A numerical comparison

At $b=1$ and $\sigma=3$, the Hopf point is $r_H=21$. The two projections below compare the approximation in Section 3 with an independent numerical solution at $r=20.95$. The curves nearly coincide.

![The numerical cycle and the second-order approximation in the x-y and x-z planes](numerics/cycle.png)

### Reproduce the comparison

Run these commands from the repository root with Python 3.10 or later.

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r numerics/requirements.txt
python numerics/compare_cycle.py
```

The [Python example](numerics/compare_cycle.py) solves a periodic boundary value problem by collocation with an unknown period. It checks the result by integrating forward for one period and writes the plot to `numerics/cycle.png`. Expect a period near **1.285072292** and a return error below **10⁻⁸**. This is an additional check developed for the repository. The paper uses the Newton–CG method for its numerical comparisons.

### Explore the two sides of the bifurcation in MATLAB

With the repository root as the current folder in MATLAB, run

```matlab
addpath('numerics')
lorenz_qualitative_check
```

The [MATLAB example](numerics/lorenz_qualitative_check.m) integrates from the same initial condition at $r=20.95$ and $r=21.05$. Compare the first and last 20 time units to see how small oscillations decay or grow. Direct time integration illustrates stability, while the periodic boundary value problem locates the unstable orbit.

## Manuscript and supplement

The [combined PDF](paper/lorenz-hopf.pdf) contains the 37-page manuscript and the 10-page MATLAB supplement. The supplement contains code listings as images. The standalone examples above cover selected calculations from Section 3. The original Newton–CG solver is credited to Professor Jianke Yang in the manuscript.

To compile the [manuscript](manuscript/main.tex) and [supplement](manuscript/supplement.tex) separately with TeX Live or MacTeX, run

```sh
cd manuscript
latexmk -pdf main.tex supplement.tex
```

## Citation

```bibtex
@misc{pant2026lorenz,
  author        = {Prakash Pant},
  title         = {Subcritical {Hopf} bifurcation in the {Lorenz} equations by perturbation analysis},
  year          = {2026},
  eprint        = {2612.49826},
  archivePrefix = {arXiv},
  primaryClass  = {math.DS},
  doi           = {10.48550/arXiv.2612.49826},
  url           = {https://arxiv.org/abs/2612.49826}
}
```

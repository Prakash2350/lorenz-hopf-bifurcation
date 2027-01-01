# Subcritical Hopf bifurcation in the Lorenz equations by perturbation analysis

**Prakash Pant** · University of Vermont · December 2026

[Paper and MATLAB supplement](paper/lorenz-hopf.pdf) · [arXiv:2612.49826v1](https://arxiv.org/abs/2612.49826v1) · [DOI](https://doi.org/10.48550/arXiv.2612.49826)

## Abstract

We use perturbation analysis to derive the normal form of the subcritical Hopf bifurcation in the Lorenz equations. Taking $r$ as the bifurcation parameter, we first fix $b=1$ and $\sigma=3$ and show that the fixed point $(2\sqrt{5},2\sqrt{5},20)$ undergoes a subcritical Hopf bifurcation at $r=21$.

We then carry out the same analysis for general $b$ and $\sigma$ and show that the coefficient of the cubic term in the radial amplitude equation is positive whenever $b>0$ and $\sigma>b+1$.

Using the leading-order and second-order solutions, we obtain an analytical approximation of the unstable limit cycle. We compare this approximation with the numerically computed limit cycle for $b=1$, $\sigma=3$ and for the classical Lorenz parameters $b=8/3$, $\sigma=10$.

## Repository contents

| Path | Contents |
|---|---|
| [paper/lorenz-hopf.pdf](paper/lorenz-hopf.pdf) | arXiv v1, including the manuscript (pp. 1–37) and MATLAB supplement (pp. 38–47) |
| [manuscript/](manuscript/) | LaTeX sources for the [paper](manuscript/main.tex) and [supplement](manuscript/supplement.tex) |
| [manuscript/figures/](manuscript/figures/) | Original plots and images of the MATLAB listings |
| [matlab/](matlab/) | Four time-evolution scripts transcribed from the supplement |

## Run the MATLAB scripts

Use MATLAB R2018b or later. The scripts use `ode45`, [`yline`](https://www.mathworks.com/help/matlab/ref/yline.html) and [`sgtitle`](https://www.mathworks.com/help/matlab/ref/sgtitle.html).

| Parameters | Time evolution | Unstable limit cycle | Orbit code (image) |
|---|---|---|---|
| $b=1$, $\sigma=3$ | [Figure 2 script](matlab/figure02.m) | [Figure 3 panel](manuscript/figures/p3-29b.png) | [Supplement, p. 2](manuscript/figures/p3-28a.png) |
| $b=8/3$, $\sigma=10$ | [Figure 4 script](matlab/figure04.m) | [Figure 5 panel](manuscript/figures/p4-38b.png) | [Supplement, p. 4](manuscript/figures/p4-37a.png) |

Download or clone the repository and set the MATLAB current folder to its root. Save your work first. Each script clears the workspace and closes all figures.

To reproduce Figure 2, run

```matlab
run('matlab/figure02.m')
```

The script opens two figure windows, one for each value of $r$. Each shows the three time series and the trajectory in phase space. For Figure 4, replace `figure02.m` with `figure04.m`.

The `.m` files generate the time-evolution plots only. The periodic-orbit code for the analytical and numerical comparisons is available as images in the supplement.

## Build the PDFs

Use a TeX distribution such as TeX Live or MacTeX with `pdflatex` and `latexmk`. From the repository root, run

```sh
cd manuscript
latexmk -pdf main.tex supplement.tex
```

This produces `manuscript/main.pdf` and `manuscript/supplement.pdf`. The build uses the supplied figures and does not require MATLAB.

## Citation

Prakash Pant (2026). *Subcritical Hopf bifurcation in the Lorenz equations by perturbation analysis*. [arXiv:2612.49826](https://arxiv.org/abs/2612.49826) · [Citation metadata](CITATION.cff)

<details>
<summary>BibTeX</summary>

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

</details>

## Questions and corrections

[Open an issue](https://github.com/Prakash2350/lorenz-hopf-bifurcation/issues) with the relevant equation, figure or filename. For a script error, include your MATLAB version and the error message.

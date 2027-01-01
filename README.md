# Subcritical Hopf bifurcation in the Lorenz equations by perturbation analysis

**Prakash Pant** · University of Vermont · December 2026

[Paper and MATLAB supplement](paper/lorenz-hopf.pdf) · [arXiv:2612.49826v1](https://arxiv.org/abs/2612.49826v1) · [DOI](https://doi.org/10.48550/arXiv.2612.49826)

Consider the Lorenz equations

$$
\frac{dx}{dt}=\sigma(y-x),\qquad
\frac{dy}{dt}=x(r-z)-y,\qquad
\frac{dz}{dt}=xy-bz,
$$

where $\sigma$, $r$ and $b$ are real parameters. We use perturbation analysis to derive the normal form of the Hopf bifurcation of the nontrivial fixed point

$$
C_1=\left(\sqrt{b(r-1)},\sqrt{b(r-1)},r-1\right),\qquad b(r-1)>0.
$$

We show that for $b>0$ and $\sigma>b+1$, the fixed point $C_1$ undergoes a **subcritical Hopf bifurcation** at

$$
r=r_H=\frac{\sigma(\sigma+b+3)}{\sigma-b-1}.
$$

## Perturbation analysis

We first take $b=1$ and $\sigma=3$. Then $r_H=21$ and $C_1=(2\sqrt{5},2\sqrt{5},20)$ at $r=r_H$. In [Section 2](manuscript/02-special-case.tex), we use the method of multiple scales to obtain the following equation for the amplitude $\bar r$ of the oscillations about $C_1$.

$$
\frac{d\bar r}{dt}=\frac{\mu}{98}\bar r+\frac{1087}{118580}\bar r^3,\qquad \mu=r-21.
$$

Carrying out the same analysis for general $b$ and $\sigma$ in [Section 4](manuscript/04-general-parameters.tex) and [Section 5](manuscript/05-cubic-coefficient.tex), we obtain

$$
\frac{d\bar r}{dt}=\mu\alpha\bar r+\beta\bar r^3,\qquad \mu=r-r_H,
$$

where

$$
\alpha=\frac{b(\sigma-b-1)}{2\left[b(r_H+\sigma)+(\sigma+b+1)^2\right]}.
$$

For $b>0$ and $\sigma>b+1$, we have $\alpha>0$. To determine the sign of $\beta$, we substitute $\sigma=d+b+1$, where $d>0$. In equation (5.3), every term in the numerator of $\beta$ is then positive, and so is the denominator. Hence $\beta>0$.

Thus, for $r<r_H$ sufficiently close to $r_H$, the stable fixed point $C_1$ is surrounded by an unstable limit cycle of leading-order amplitude

$$
\bar r^*=\sqrt{-\frac{\mu\alpha}{\beta}}.
$$

## Numerical verification

Using the leading and second-order solutions, we obtain an analytical approximation of the unstable limit cycle. We compare this approximation with the periodic orbit computed by Yang’s Newton–CG method for $b=1$, $\sigma=3$ in [Section 3](manuscript/03-numerical-checks.tex) and for $b=8/3$, $\sigma=10$ in [Section 6](manuscript/06-lorenz-parameters.tex).

![Figure 5, lower panel. The analytical prediction in dashed red closely follows the Newton–CG orbit in blue.](manuscript/figures/p4-38b.png)

*Figure 5, lower panel.* For the classical Lorenz parameters $b=8/3$ and $\sigma=10$, the Hopf point is $r_H=470/19$. At $r=24.735$, the analytical prediction (dashed red) and the numerical orbit (blue) nearly coincide.

In [Section 7](manuscript/07-explorations.tex), we compare the analytical and numerical values of the period as well. For $b=(1+\sqrt{5})/2$, the Hopf bifurcation is subcritical for both $\sigma=e$ and $\sigma=\pi$. Above the Hopf point, the trajectory in [Figure 6](manuscript/figures/p5-06b.png) approaches a large stable periodic orbit for $\sigma=e$, whereas the trajectory in [Figure 9](manuscript/figures/p5-13b.png) approaches a strange attractor for $\sigma=\pi$.

## A supercritical Hopf bifurcation

In [Section 8](manuscript/08-supercritical.tex), we take $b=-1/2$ and $\sigma=1/10$. In this case,

$$
r_H=-0.65,\qquad \alpha=\frac{20}{127}>0,\qquad \beta=-\frac{7475}{18542}<0.
$$

Hence the Hopf bifurcation is **supercritical**, and a [stable limit cycle](manuscript/figures/p5-20b.png) exists for $r>r_H$ sufficiently close to $r_H$.

Section 9 leaves the sign of $\beta$ in the full region $-1<b<0$, $0<\sigma<b+1$ undetermined. The remark on page 37 discusses the earlier results of Pade, Rauh and Tsarouhas and of Algaba et al.

## MATLAB supplement

The [PDF](paper/lorenz-hopf.pdf) contains the manuscript on pages 1–37 and the MATLAB supplement on pages 38–47. The four time-evolution scripts below are transcriptions of the original listings. The last column links to the original screenshots of the periodic-orbit code.

| Paper | Parameters | Time evolution | Periodic orbit listings |
|---|---|---|---|
| [§3](manuscript/03-numerical-checks.tex) | $b=1$, $\sigma=3$ | [Figure 2](matlab/figure02.m) | [Figure 3](manuscript/figures/p3-28a.png) |
| [§6](manuscript/06-lorenz-parameters.tex) | $b=8/3$, $\sigma=10$ | [Figure 4](matlab/figure04.m) | [Figure 5](manuscript/figures/p4-37a.png) |
| §7 | $b=(1+\sqrt{5})/2$, $\sigma=e$ | [Figure 6](matlab/figure06.m) | [Figure 7](manuscript/figures/p5-08a.png) |
| §7 | $b=(1+\sqrt{5})/2$, $\sigma=\pi$ | [Figure 9](matlab/figure09.m) | [Figure 10](manuscript/figures/p5-14a.png) |
| §8 | $b=-1/2$, $\sigma=1/10$ | [Figure 12, below](manuscript/figures/p5-17a.png) · [above](manuscript/figures/p5-18a.png) | [Figure 13, part 1](manuscript/figures/p5-19a.png) · [part 2](manuscript/figures/p5-20a.png) |

Save your workspace and open figures first. Each script clears the workspace and closes all figures.

To reproduce Figure 2, enter `run('matlab/figure02.m')` from the repository root in MATLAB. The script integrates the Lorenz equations with initial condition $(4.47,4.47,20)$ for $r=20.95$ and $r=21.05$. The fourth panel shows the trajectory over the last 150 time units. The scripts for Figures 4 and 6 use longer integration intervals and may require substantial memory.

## LaTeX source

To build the [paper](manuscript/main.tex) and [supplement](manuscript/supplement.tex) separately, run the following from the repository root.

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

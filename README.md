# Subcritical Hopf bifurcation in the Lorenz equations by perturbation analysis

**Prakash Pant** · University of Vermont · December 2026

[Paper and MATLAB supplement](paper/lorenz-hopf.pdf) · [arXiv:2612.49826v1](https://arxiv.org/abs/2612.49826v1) · [DOI](https://doi.org/10.48550/arXiv.2612.49826)

A solution of the Lorenz equations can spiral toward an equilibrium, with each oscillation smaller than the last. As we vary one parameter, those oscillations can start to grow. Can a small, stable oscillation emerge as the equilibrium loses stability?

For the nonzero equilibria of the Lorenz equations with positive parameters, the answer is no. We use perturbation analysis to show that a small **unstable** periodic orbit exists just before the transition and shrinks to the equilibrium at the transition.

## The Lorenz equations

The Lorenz equations describe how three variables $x$, $y$, and $z$ change with time $t$.

$$
\frac{dx}{dt}=\sigma(y-x),\qquad
\frac{dy}{dt}=x(r-z)-y,\qquad
\frac{dz}{dt}=xy-bz.
$$

We hold the parameters $b$ and $\sigma$ fixed and vary $r$. An equilibrium, or fixed point, is a solution that stays constant in time, so all three derivatives vanish. Setting the right-hand sides to zero gives the origin and, when $b(r-1)>0$, two more fixed points related by symmetry. We study the one with positive $x$ and $y$,

$$
C_1(r)=\left(\sqrt{b(r-1)},\sqrt{b(r-1)},r-1\right).
$$

## The first example

This project began in Professor Jianke Yang’s Advanced Differential Equations course at the University of Vermont. We first take $b=1$ and $\sigma=3$. Linearizing the equations about $C_1(r)$ shows that it loses stability at $r=21$. Substituting $r=21$ into the formula above gives $C_1(21)=(2\sqrt{5},2\sqrt{5},20)$.

To find the nearby periodic orbit, we need the nonlinear terms. In [Section 2](manuscript/02-special-case.tex), we use the method of multiple scales to derive an equation for the amplitude $\bar r$ of small oscillations about the fixed point. Writing $\mu=r-21$, we obtain

$$
\frac{d\bar r}{dt}=\frac{\mu}{98}\bar r+\frac{1087}{118580}\bar r^3.
$$

For $r$ just below $21$, the linear term damps small oscillations while the cubic term amplifies them. The two terms balance at a positive amplitude. Slightly smaller oscillations decay, and slightly larger ones grow. The balance therefore corresponds to an **unstable periodic orbit**. As $r$ increases to $21$, the orbit shrinks to the fixed point. This is a **subcritical Hopf bifurcation**.

## The general result

Does the cubic coefficient remain positive when we change $b$ and $\sigma$? In [Section 4](manuscript/04-general-parameters.tex), we repeat the calculation for general parameters and denote the cubic coefficient by $\beta$. The key step in [Section 5](manuscript/05-cubic-coefficient.tex) is to write $d=\sigma-b-1$. In equation (5.3), every term in the numerator of $\beta$ is then positive for $b>0$ and $d>0$, and so is the denominator. Thus the Hopf bifurcation at

$$
r_H=\frac{\sigma(\sigma+b+3)}{\sigma-b-1}
$$

is **subcritical whenever $b>0$ and $\sigma>b+1$**. Substituting $b=1$ and $\sigma=3$ recovers both coefficients of the special case.

## Comparing the predicted and computed cycles

The leading and second-order terms give an approximation to the shape of the limit cycle. The phase equation gives its period. Since nearby trajectories move away from an unstable cycle, we use Professor Jianke Yang’s Newton–CG method to compute the orbit directly.

![Figure 5, lower panel. The analytical prediction in dashed red closely follows the Newton–CG orbit in blue.](manuscript/figures/p4-38b.png)

*Figure 5, lower panel.* For the classical Lorenz parameters $b=8/3$ and $\sigma=10$, the Hopf point is $r_H=470/19$. At $r=24.735$, the analytical prediction (dashed red) and the numerical orbit (blue) nearly coincide.

[Section 7](manuscript/07-explorations.tex) illustrates how much the dynamics can differ once a trajectory leaves the neighborhood of the fixed point. With $b$ fixed at the golden ratio, the trajectory just above the Hopf point approaches a [large stable periodic orbit for $\sigma=e$](manuscript/figures/p5-06b.png) and a [strange attractor for $\sigma=\pi$](manuscript/figures/p5-13b.png). Both local bifurcations are subcritical.

## What changes when $b<0$?

In [Section 8](manuscript/08-supercritical.tex), $b=-1/2$ and $\sigma=1/10$ give $r_H=-0.65$ and $\beta=-7475/18542$. The bifurcation is **supercritical**. A [stable limit cycle](manuscript/figures/p5-20b.png) appears just above the Hopf point.

Section 9 asks how the sign of $\beta$ varies throughout $-1<b<0$ and $0<\sigma<b+1$, and what happens when $\beta=0$. The paper leaves this classification for future work. The remark on page 37 discusses earlier results by Pade, Rauh and Tsarouhas and by Algaba et al.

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

To explore Figure 2, set the MATLAB current folder to the repository root and enter `run('matlab/figure02.m')`. The script starts at $(4.47,4.47,20)$ for both values of $r$. Look at the last 150 time units in the fourth panel of each plot. At $r=20.95$ the trajectory spirals toward the equilibrium. At $r=21.05$ it moves away.

The integration intervals are long because growth and decay near the Hopf point can be slow. The scripts for Figures 4 and 6 in particular can use substantial memory.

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

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does a single-mode state attain the least entropy of a nonnegative Wigner function?

## Original statement

    Among all single-mode density operators with everywhere nonnegative Wigner function, is the infimum of the Wigner differential Shannon entropy attained? In other words, does there exist $\rho\in\mathcal W_+$ such that $h(W_\rho)\le h(W_\sigma)$ for every $\sigma\in\mathcal W_+$?

## Source or original work

    Van Herstraeten, Cerf and Chabaud ask whether the optimal lower bound is attained. Zixuan He gives explicit states below the vacuum entropy. Liang proves attainment with a fixed rank bound. Maley narrows the interval for the infimum and records unrestricted existence as open.

## Definitions and assumptions

    Work on $L^2(\mathbb R,\mathbb C)$ with $\hbar=1$. For $z=(x,p)\in\mathbb R^2$ define the Wigner function using displaced parity.
    $$W_\rho(z)=\pi^{-1}\operatorname{Tr}(\rho D_z\Pi D_z^*),\qquad (D_z f)(t)=e^{ip(t-x/2)}f(t-x),\qquad (\Pi f)(t)=f(-t).$$
    Let $\mathcal W_+$ consist of all positive trace-class operators $\rho$ of trace one with $W_\rho(z)\ge 0$ at every point. There are no rank, energy or symmetry restrictions. Use natural logarithms, $0\ln 0=0$ and allow $+\infty$ in
    $$h(W_\rho)=-\int_{\mathbb R^2}W_\rho(x,p)\ln W_\rho(x,p)\,dx\,dp.$$

# Does a single-mode state attain the least entropy of a nonnegative Wigner function?

## Original statement

Among all single-mode density operators with everywhere nonnegative Wigner function, is the infimum of the Wigner differential Shannon entropy attained? In other words, does there exist $\rho\in\mathcal W_+$ such that $h(W_\rho)\le h(W_\sigma)$ for every $\sigma\in\mathcal W_+$?

## Source or original work

Van Herstraeten, Cerf and Chabaud ask whether the optimal lower bound is attained. Zixuan He gives explicit states below the vacuum entropy. Liang proves attainment with a fixed rank bound. Maley narrows the interval for the infimum and records unrestricted existence as open.

## Definitions and assumptions

Work on $L^2(\mathbb R,\mathbb C)$ with $\hbar=1$. For $z=(x,p)\in\mathbb R^2$ define the Wigner function using displaced parity.
$$W_\rho(z)=\pi^{-1}\operatorname{Tr}(\rho D_z\Pi D_z^*),\qquad (D_z f)(t)=e^{ip(t-x/2)}f(t-x),\qquad (\Pi f)(t)=f(-t).$$
Let $\mathcal W_+$ consist of all positive trace-class operators $\rho$ of trace one with $W_\rho(z)\ge 0$ at every point. There are no rank, energy or symmetry restrictions. Use natural logarithms, $0\ln 0=0$ and allow $+\infty$ in
$$h(W_\rho)=-\int_{\mathbb R^2}W_\rho(x,p)\ln W_\rho(x,p)\,dx\,dp.$$

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 13. Existence of a minimizing state

https://zenodo.org/records/25404870/files/Certified%20Bounds%20and%20Near-Minimizer%20Structure%20forWigner%E2%80%93Shannon%20Entropy.pdf

Paper 6b31965ec7d3ca8cc5de5d2e / 3 / attainment

SHA-256: f88615be210d8405db80ceb3f255f22923bd790f3d18b02e35ef007d0a138e73

Section 13, page 27, closing two sentences on the physical class and attainment

The upper construction gives explicit admissible states but supplies no exhaustion of the physical class. Neither endpoint is identified as sharp, and the existence of a minimizing state remains open.

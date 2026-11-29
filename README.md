# Sharp Finite-Field Kakeya Bound (Bukh–Chao 2021) in Lean 4

Standalone Lean 4 (`v4.35.0-rc2`) formalization of the Bukh–Chao sharp lower bound for finite-field Kakeya sets, matching the exact universe-polymorphic statement `Kakeya.kakeya_finite` from `google-deepmind/formal-conjectures`:

$$|K| \ge \frac{q^n}{(2 - 1/q)^{n-1}}$$

for every finite field $\mathbb{F}_q$, every $n > 0$, and every Kakeya set $K \subseteq \mathbb{F}_q^n$.

## Proof Overview

Following Boris Bukh and Ting-Wei Chao (*Discrete Analysis* 2021:26), the proof is carried out completely algebraically without measure theory:
1. **Truncated monomial space & horizontal Hasse jets:** Polynomials supported on monomials with total degree `< (2 - 1/q) r q` and horizontal degree `< r q` are tested along one chosen non-horizontal line per direction.
2. **Grid recovery & zero-polynomial lemma:** Univariate root-multiplicity bounds force all line jets to vanish identically, allowing recovery of the top homogeneous component on the direction grid and yielding a contradiction by inductive multiplicity Schwartz–Zippel.
3. **Injective jet map & exact binomial counting:** Low-order constraints factor through line-independent Taylor coefficients at each point `p ∈ K`, while high-order constraints are bounded via exact hockey-stick binomial sums; taking `m → ∞` yields $|K| \ge q^n / (2 - 1/q)^{n-1}$.

## References

- Boris Bukh and Ting-Wei Chao (2021), *Sharp density bounds on the finite field Kakeya problem*, Discrete Analysis 2021:26, 9 pp., DOI: `10.19086/da.30707`, `arXiv:2108.00074`.
- Zeev Dvir (2009), *On the size of Kakeya sets in finite fields*, J. Amer. Math. Soc. 22(4), 1093–1097.
- Statement source: `google-deepmind/formal-conjectures`, `FormalConjectures/Wikipedia/Kakeya.lean`.

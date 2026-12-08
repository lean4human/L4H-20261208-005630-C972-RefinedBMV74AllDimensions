# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani conjecture at (7,4) in all finite dimensions

## Original statement

    Let $H,K$ be complex Hermitian $d\times d$ matrices. Let $\mathcal W_{7,4}$ consist of the $\binom{11}{4}=330$ ordered words with seven letters $A$ and four letters $B$. For a word $w$, let $w(e^H,e^K)$ be its matrix product in order, with $A=e^H$ and $B=e^K$. Does
    $$
    \operatorname{Tr}\exp(7H+4K)\ \le\ \frac{1}{330}\sum_{w\in\mathcal W_{7,4}}\operatorname{Tr}\bigl(w(e^H,e^K)\bigr)
    $$
    hold for all such $H,K$ in every finite dimension? Here $\operatorname{Tr}$ is the ordinary unnormalized trace. The left matrix is Hermitian, and reversing a word sends its trace to its complex conjugate and permutes the word set. Both sides are therefore real.

## Source or original work

    Daniel Hägele, arXiv:2611.00129v1, §1, equation (1), lower inequality (L₇,₄). The text following (1) states the general lower bound as open. In Theorem 1 (Theorem 1.1 in HTML), the dimension-independent condition is min(n,m) ≤ 2, and the three-dimensional statement requires n + m ≤ 7. At (7,4) the theorem covers d ≤ 2. Section 7(iii) discusses other specific pairs. Lemma 2 gives the implication from the spectral-power product bound (E₇,₄) to (L₇,₄).

## Definitions and assumptions

    H and K are Hermitian matrices of the same finite size over ℂ. The Lean statement uses Fin d for rows and columns and includes the 0 × 0 case, where both traces are zero.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Allouche, Campbell, Li, Shallit and Stipulanti’s Conjecture 28 on bounded reflection complexity differences

## Original statement

    Let $x=(x_i)_{i\ge 0}$ be a one-sided infinite word over a finite alphabet. Write $\rho_x(n)$ for the number of distinct contiguous length-$n$ factors of $x$. Write $r_x(n)$ for the number of classes of these factors under reflection equivalence, where $u$ and $v$ are equivalent if $v=u$ or $v=u^R$, with $u^R$ obtained by reversing the order of the letters of $u$. At length zero the sole factor is the empty word.
    
    The conjecture asserts that if $\rho_x(n)=O(n)$ as $n\to\infty$, then the signed first differences of $r_x$ are bounded. Equivalently, there exists $B\in\mathbb{N}$ such that
    $$|r_x(n+1)-r_x(n)|\le B\qquad\text{for all }n\ge 0.$$
    The bound may depend on $x$.

## Source or original work

    Jean-Paul Allouche, John M. Campbell, Shuo Li, Jeffrey Shallit, Manon Stipulanti. The reflection complexity of sequences over finite alphabets, arXiv:2406.09302v4 (2025). DOI 10.1007/s00224-025-10234-x. §3, Conjecture 28 (p. 15), the boundedness assertion. Definitions 1 and 3 and §2 give the conventions.

## Definitions and assumptions

    The alphabet is finite and $x$ is indexed by the natural numbers. The growth assumption is represented by the existence of $C\in\mathbb{N}$ with $\rho_x(n)\le C(n+1)$ for every $n\ge0$.

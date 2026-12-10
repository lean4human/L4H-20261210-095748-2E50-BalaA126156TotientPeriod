# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s eventual totient-period conjecture for OEIS A126156

## Original statement

    Let $A(x)=\sqrt{\sec(\sqrt{2}\,x)}$ be the formal power series over $\mathbb{Q}$ with $A(0)=1$, and write 
    $$A(x)=\sum_{n\ge 0}a(n)\frac{x^{2n}}{(2n)!}.$$
    
    Bala conjectured that for every positive integer $k$, the sequence $a(n)$ modulo $k$ is eventually periodic with a positive period dividing Euler’s totient $\varphi(k)$. In other words, there are $N\ge 0$ and $p\ge 1$ with $p\mid\varphi(k)$ such that $a(n+p)\equiv a(n)\pmod{k}$ for every $n\ge N$.

## Source or original work

    Peter Bala, OEIS A126156, third COMMENTS entry (March 1, 2026). The TrureTuring archive cites OEIS entry revision 110. The defining exponential generating function is in NAME and David Callan’s FORMULA entry (January 3, 2011).

## Definitions and assumptions

    The series is specified by $A(0)=1$ and $A(x)^2\cos(\sqrt{2}\,x)=1$. The Lean target asserts existence of such an $A$ and requires periodicity for every $A$ satisfying these equations. It takes $a(n)=(2n)![x^{2n}]A(x)$ and expresses congruence as $a(n+p)-a(n)=kz$ for some integer $z$.

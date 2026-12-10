# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker's generating-function conjecture for the three-column six-colour strip (OEIS A233251)

## Original statement

    For each integer $n\ge 1$, let $a(n)$ count the $n\times 3$ arrays with entries in $\{0,1,2,3,4,5\}$ satisfying all of the following rules. Index rows and columns from $0$.
    
    - The top-left entry is $0$.
    - For each row $0\le i<n$ and each $j\in\{0,1\}$, the entries in $(i,j)$ and $(i,j+1)$ differ and do not sum to $5$. Impose the same rule on $(i,j+1)$ and $(i+1,j)$ whenever $i+1<n$.
    - In row-major order, reading each row from left to right, every occurrence of $2$, $3$ or $4$ is preceded by a $1$, and every occurrence of $3$ is preceded by a $2$.
    
    Set $a(0)=0$ and let $F(x)=\sum_{n\ge 0}a(n)x^n$. Prove Barker's conjecture that
    $$
    F(x)=\frac{x(3-64x)}{(1-8x)(1-48x)}.
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233251 (December 6, 2013), with Colin Barker's conjectures (October 10, 2018). Bibkey hardin2013a233251. OEIS A233251, revision 9, FORMULA, first line of the conjecture block attributed to Colin Barker on October 10, 2018 (the G.f. line). NAME and OFFSET specify the count and its indexing.

## Definitions and assumptions

    Only the horizontal and antidiagonal pairs specified above are constrained. The order rules apply to colours that occur. The equality is in $\mathbb{Z}[[x]]$. The denominator has degree-zero coefficient $1$, so the Lean target states the equivalent identity $(1-8x)(1-48x)F(x)=x(3-64x)$.

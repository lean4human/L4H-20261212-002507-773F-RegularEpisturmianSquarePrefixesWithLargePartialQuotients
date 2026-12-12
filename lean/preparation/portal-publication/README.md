# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Square prefixes of regular episturmian words with partial quotients at least three infinitely often

## Original statement

    Let $t$ be any regular episturmian word with directive word $\Delta=x_1^{a_1}x_2^{a_2}\cdots$. Suppose that $\limsup_{k\to\infty} a_k\ge 3$, allowing an infinite limit superior. Must $t$ have infinitely many square prefixes? Equivalently, must there be, for every $N\ge 1$, a nonempty finite word $v$ with $|v|\ge N$ for which $vv$ is a prefix of $t$?

## Source or original work

    Jarkko Peltomäki, Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents, European Journal of Combinatorics, 2024. First conjectural assertion immediately after Corollary Six dot Thirteen, page forty of the cited preprint.

## Definitions and assumptions

    All words are over a common finite alphabet. The partial quotients $a_k$ are the positive lengths of the maximal constant-letter blocks of $\Delta$. Regularity means that $x_1x_2\cdots=(x_1\cdots x_d)^\omega$ for some $d\ge 2$, with $x_1,\ldots,x_d$ pairwise distinct. Thus the block letters cycle from the first block. Because the $a_k$ are integers, the limit superior hypothesis means that $a_k\ge 3$ for infinitely many $k$.
    
    A word with directive $\Delta=y_1y_2\cdots$ is episturmian if it has the same set of finite contiguous factors as the standard word $c_\Delta$. To form $c_\Delta$, start with the empty word $u_1$ and take the limit of $u_{j+1}=(u_jy_j)^{(+)}$, where $w^{(+)}$ is the shortest palindrome with prefix $w$.

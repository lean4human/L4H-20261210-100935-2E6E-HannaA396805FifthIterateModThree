# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo 3 coefficient conjecture for OEIS A396805

## Original statement

    Let $A(x)\in\mathbb{Q}[[x]]$ be the unique formal series with $A(0)=0$ satisfying
    $$A(x)=x\exp\bigl(A^{\circ 5}(x)\bigr),$$
    where $A^{\circ 5}$ denotes five successive compositions of $A$. Write $A(x)=\sum_{n\ge 1}a(n)x^n/n!$. Prove that for every integer $n\ge 3$,
    $$a(n)\equiv\begin{cases}1 & n\equiv 1\pmod{3},\\0 & n\equiv 0\text{ or }2\pmod{3}\end{cases}\pmod{3}.$$
    The repeating block is $0,1,0$, starting at $n=3$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396805 (author line dated June 9, 2026). A396805, COMMENTS, second conjecture, “Conjecture: a(n) == [0,1,0] repeating (mod 3) for n >= 3.” FORMULA, opening paragraph and (1.b), defines the coefficients and the iterate.

## Definitions and assumptions

    The exponential and composition are formal. The ordinary coefficient extractor is $[x^n]$, and $a(n)=n!\,[x^n]A(x)$ is a nonnegative integer. The sequence starts at $n=1$. Lean includes $a(0)=0$ through the coefficient identity.

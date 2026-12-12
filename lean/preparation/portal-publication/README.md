# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can every orthonormal LDOI basis be unambiguously distinguished by PPT measurements?

## Original statement

    Let $n\ge 2$ be any integer, let $X=Y=\mathbb C^n$, and let $L_n=\{1,\ldots,n\}^2$. For every orthonormal locally diagonal orthogonally invariant (LDOI) basis $(|\phi_s\rangle)_{s\in L_n}$ of $X\otimes Y$ as specified below, does there exist a positive operator-valued measure $(M_o)_{o\in L_n\cup\{\bot\}}$ satisfying
    
    $$
    \begin{gathered}
    M_\bot+\sum_{s\in L_n}M_s=I_{X\otimes Y},\\
    M_o\succeq0,\qquad T_X(M_o)\succeq0
    \qquad (o\in L_n\cup\{\bot\}),\\
    \langle\phi_s|M_s|\phi_s\rangle>0
    \qquad (s\in L_n),\\
    \langle\phi_t|M_s|\phi_t\rangle=0
    \qquad (s,t\in L_n,\ s\ne t).
    \end{gathered}
    $$
    
    Here $\bot$ is the inconclusive outcome and $T_X$ is partial transpose on the first subsystem.

## Source or original work

    Nathaniel Johnston and Vincent Russo, Distinguishability of locally diagonal orthogonally invariant quantum states, arXiv version one, April 14, 2026. Section Four, Conjecture One, page twenty. The basis is defined in Definition Six and Equation Twenty-One on page nine. The partial transpose and the PPT measurement conditions appear on pages three and four.

## Definitions and assumptions

    Write $|i,j\rangle=|i\rangle\otimes|j\rangle$ for the standard product basis. Take any unitary $n\times n$ matrix $U=(u_{i,k})$ and any complex $n\times n$ matrix $A=(a_{i,j})$ satisfying $|a_{i,j}|^2+|a_{j,i}|^2=1$ for all distinct $i,j$. The basis states are
    
    $$
    \begin{aligned}
    |\phi_{i,i}\rangle &= \sum_{k=1}^n u_{i,k}|k,k\rangle &&(1\le i\le n),\\
    |\phi_{i,j}\rangle &= a_{i,j}|i,j\rangle+\overline{a_{j,i}}|j,i\rangle &&(1\le i<j\le n),\\
    |\phi_{j,i}\rangle &= a_{j,i}|i,j\rangle-\overline{a_{i,j}}|j,i\rangle &&(1\le i<j\le n).
    \end{aligned}
    $$
    
    The diagonal entries of $A$ are arbitrary. In the standard product basis, $(T_X(M))_{(i,j),(k,\ell)}=M_{(k,j),(i,\ell)}$. The notation $M\succeq 0$ means that $M$ is Hermitian positive semidefinite.

## Source attribution

Authors: Nathaniel Johnston, Vincent Russo

Location: Section Four, Conjecture One, page twenty. The basis is defined in Definition Six and Equation Twenty-One on page nine. The partial transpose and the PPT measurement conditions appear on pages three and four.

Nathaniel Johnston and Vincent Russo proposed this conjecture in the conclusion of their paper.

Previous manuscript commit: `2c3fed132bb0fef3b8edb75330f718a9078b5e1b`

## 中文题面

设 $n\ge 2$ 为任意整数，$X=Y=\mathbb C^n$，$L_n=\{1,\ldots,n\}^2$。对 $X\otimes Y$ 的每一组按下文定义的局部对角正交不变（LDOI）正交归一基 $(|\phi_s\rangle)_{s\in L_n}$，是否存在正算子值测量 $(M_o)_{o\in L_n\cup\{\bot\}}$，满足

$$
\begin{gathered}
M_\bot+\sum_{s\in L_n}M_s=I_{X\otimes Y},\\
M_o\succeq0,\qquad T_X(M_o)\succeq0
\qquad (o\in L_n\cup\{\bot\}),\\
\langle\phi_s|M_s|\phi_s\rangle>0
\qquad (s\in L_n),\\
\langle\phi_t|M_s|\phi_t\rangle=0
\qquad (s,t\in L_n,\ s\ne t).
\end{gathered}
$$

其中 $\bot$ 表示无结论结果，$T_X$ 表示对第一子系统取偏转置。

## 中文假设

记 $|i,j\rangle=|i\rangle\otimes|j\rangle$ 为标准积基。任取 $n\times n$ 酉矩阵 $U=(u_{i,k})$ 和 $n\times n$ 复矩阵 $A=(a_{i,j})$，满足对任意不同的 $i,j$ 均有 $|a_{i,j}|^2+|a_{j,i}|^2=1$。基态为

$$
\begin{aligned}
|\phi_{i,i}\rangle &= \sum_{k=1}^n u_{i,k}|k,k\rangle &&(1\le i\le n),\\
|\phi_{i,j}\rangle &= a_{i,j}|i,j\rangle+\overline{a_{j,i}}|j,i\rangle &&(1\le i<j\le n),\\
|\phi_{j,i}\rangle &= a_{j,i}|i,j\rangle-\overline{a_{i,j}}|j,i\rangle &&(1\le i<j\le n).
\end{aligned}
$$

$A$ 的对角元可任意取值。在标准积基下，$(T_X(M))_{(i,j),(k,\ell)}=M_{(k,j),(i,\ell)}$。$M\succeq 0$ 表示 $M$ 是半正定厄米算子。

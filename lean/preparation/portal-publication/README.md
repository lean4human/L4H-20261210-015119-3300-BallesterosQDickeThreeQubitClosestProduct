# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ballesteros et al.’s q-Dicke closest-product conjecture for three qubits and one excitation

## Original statement

    In the three-qubit Hilbert space $(\mathbb C^2)^{\otimes 3}$, write $|0\rangle=|\downarrow\rangle$ and $|1\rangle=|\uparrow\rangle$. For each real $q>0$, define the one- and two-excitation q-Dicke vectors
    
    $$
    \begin{aligned}
    D_1(q)&=\frac{\sqrt q\,|001\rangle+|010\rangle+q^{-1/2}|100\rangle}{\sqrt{q+1+q^{-1}}},\\
    D_2(q)&=\frac{\sqrt q\,|011\rangle+|101\rangle+q^{-1/2}|110\rangle}{\sqrt{q+1+q^{-1}}}.
    \end{aligned}
    $$
    
    The q-symmetric subspace is
    
    $$
    S_q=\operatorname{span}_{\mathbb C}\{|000\rangle,D_1(q),D_2(q),|111\rangle\}.
    $$
    
    For every real $q>0$, do there exist unit vectors $a,b,c$ in $\mathbb C^2$ such that $a\otimes b\otimes c\in S_q$ and the following inequality holds for every triple of unit vectors $a',b',c'$ in $\mathbb C^2$?
    
    $$
    \big|\langle D_1(q),a'\otimes b'\otimes c'\rangle\big|
    \le \big|\langle D_1(q),a\otimes b\otimes c\rangle\big|.
    $$

## Source or original work

    Angel Ballesteros, Ivan Gutierrez-Sagredo, Jose de Ramón, and J. Javier Relancio, “Deformations of the symmetric subspace of qubit chains,” arXiv:2503.23554v3 (11 March 2026). Journal reference J. Phys. A: Math. Theor. 58, 405301 (2025), DOI 10.1088/1751-8121/ae05da. §VIII.A, “Entanglement of q-symmetric states,” p. 29, the paragraph following Eq. (128), starting at “If we conjecture that a similar relation holds for arbitrary q-Dicke states”. This target is its three-qubit, one-excitation instance. The maximization is defined on p. 28 in Eqs. (124)–(125). The vectors and their span are in §IV, Example 5, p. 15, Eqs. (61)–(63) and the following sentence.

## Definitions and assumptions

    All local factors use the standard complex Euclidean norm, and the overlap uses the ordinary Hermitian inner product on $(\mathbb C^2)^{\otimes 3}$. The same formulas cover the undeformed value $q=1$.

## Source attribution

Authors: Angel Ballesteros, Ivan Gutierrez-Sagredo, Jose de Ramón, J. Javier Relancio

Location: arXiv:2503.23554v3, §VIII.A, “Entanglement of q-symmetric states,” p. 29, the paragraph following Eq. (128), starting at “If we conjecture that a similar relation holds for arbitrary q-Dicke states”. This target is its three-qubit, one-excitation instance.

Ballesteros, Gutierrez-Sagredo, de Ramón, and Relancio pose the general conjecture in the cited v3 preprint. TrureTuring issue #21970 records the three-qubit, one-excitation formulation. The cited Lean declaration refutes that instance at q=4.

Previous manuscript commit: `3ed9fd00b7d1f5d48f7e5cc569e8dcd26ded23eb`

## 中文题面

在三量子比特希尔伯特空间 $(\mathbb C^2)^{\otimes 3}$ 中，记 $|0\rangle=|\downarrow\rangle$、$|1\rangle=|\uparrow\rangle$。对每个正实数 $q$，定义单激发和双激发 q-Dicke 向量

$$
\begin{aligned}
D_1(q)&=\frac{\sqrt q\,|001\rangle+|010\rangle+q^{-1/2}|100\rangle}{\sqrt{q+1+q^{-1}}},\\
D_2(q)&=\frac{\sqrt q\,|011\rangle+|101\rangle+q^{-1/2}|110\rangle}{\sqrt{q+1+q^{-1}}}.
\end{aligned}
$$

记 q-对称子空间为

$$
S_q=\operatorname{span}_{\mathbb C}\{|000\rangle,D_1(q),D_2(q),|111\rangle\}.
$$

是否对每个正实数 $q$，都存在 $\mathbb C^2$ 中的单位向量 $a,b,c$，使得 $a\otimes b\otimes c\in S_q$，且对 $\mathbb C^2$ 中任意三个单位向量 $a',b',c'$ 都有下列不等式？

$$
\big|\langle D_1(q),a'\otimes b'\otimes c'\rangle\big|
\le \big|\langle D_1(q),a\otimes b\otimes c\rangle\big|.
$$

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Classify the square roots of a non-signalling box under a fixed wiring

## Original statement

    Let \(P\) be any bipartite binary-input, binary-output non-signalling box. Fix any mixed two-box wiring \(W\) as defined below. Determine the entire set
    \[
    \{Q\in\mathrm{NS}:(Q\boxtimes_W Q)(a,b\mid x,y)=P(a,b\mid x,y)
      \text{ for all }a,b,x,y\in\{0,1\}\}.
    \]
    The classification must cover every pair of a target box and a fixed wiring, including pairs with empty root sets.
    
    For the Lean target, give the classification by a finite list of cylindrical cells. Use the thirty-two wiring entries in the order \(f_1,f_2,g_1,g_2,f_3,g_3\), then the sixteen entries of \(P\), then the sixteen entries of \(Q\). Within each block use lexicographic order on the arguments shown below. Describe each successive coordinate by either one real root or an open interval whose finite bounds are real roots. Allow unbounded intervals. Specify each root by its zero-based index among the distinct real roots in increasing order of a nonzero polynomial in that coordinate. Its coefficients are rational polynomials in the preceding coordinates. At every step the condition must admit a value for each prefix satisfying the earlier conditions. The union of the cells must equal the full set of admissible wiring, target, and root triples. Fixing the wiring and target coordinates then gives exactly the requested square roots.

## Source or original work

    Pierre Botteron, Anne Broadbent, Reda Chhaibi, Ion Nechita and Clément Pellegrini. Algebra of Nonlocal Boxes and the Collapse of Communication Complexity. Quantum, 2024. Conclusion, page thirty, paragraph on square roots of a box.

## Definitions and assumptions

    All input and output letters denote bits. A real table \(R(a,b\mid x,y)\) belongs to \(\mathrm{NS}\) exactly when
    \[
    \begin{gathered}
    R(a,b\mid x,y)\ge 0\quad\text{for all }a,b,x,y,\qquad
    \sum_{a,b}R(a,b\mid x,y)=1\quad\text{for all }x,y,\\
    \sum_b R(a,b\mid x,0)=\sum_b R(a,b\mid x,1)\quad\text{for all }a,x,\\
    \sum_a R(a,b\mid 0,y)=\sum_a R(a,b\mid 1,y)\quad\text{for all }b,y.
    \end{gathered}
    \]
    A mixed wiring consists of \(f_1,f_2,g_1,g_2:\{0,1\}^2\to[0,1]\) and \(f_3,g_3:\{0,1\}^3\to[0,1]\), with
    \[
    \begin{aligned}
    (f_1(x,0)-f_1(x,1))(f_2(x,0)-f_2(x,1))&=0 &&\text{for all }x,\\
    (g_1(y,0)-g_1(y,1))(g_2(y,0)-g_2(y,1))&=0 &&\text{for all }y.
    \end{aligned}
    \]
    For \(t\in[0,1]\) put \(w_t(0)=1-t\) and \(w_t(1)=t\). At random input parameters \(u,v\in[0,1]\), write
    \[
    R(a,b\mid u,v)=\sum_{i,j\in\{0,1\}}R(a,b\mid i,j)\,w_u(i)\,w_v(j).
    \]
    The self-product for this wiring is
    \[
    \begin{aligned}
    (Q\boxtimes_W Q)(a,b\mid x,y)=\sum_{a_1,a_2,b_1,b_2\in\{0,1\}}&
     Q(a_1,b_1\mid f_1(x,a_2),g_1(y,b_2))\\
    {}\times{}&
     Q(a_2,b_2\mid f_2(x,a_1),g_2(y,b_1))\\
    {}\times{}&
     w_{f_3(x,a_1,a_2)}(a)\,w_{g_3(y,b_1,b_2)}(b).
    \end{aligned}
    \]

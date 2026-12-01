# The uniform first-order law for the midrange tree eigenvalue

**Theorem.** Conjecture 7.3 of Barturén, Oliveira and Trevisan holds, with an error of order $O_\delta(n^{-2})$. [Version 1, Sections 7 and 8](https://arxiv.org/html/2611.36281v1#S7)

For a tree on $n$ vertices write $p$ for its number of leaves, $k=\lceil n/2\rceil$, $j=k-p$ and $F$ for the forest induced by vertices of degree two. Write $\theta_j$ for the $j$th smallest eigenvalue of the adjacency matrix of $F$. Let $\alpha_0$ be the largest $\alpha\in[1/2,1]$ for which the $k$th smallest eigenvalue of $\alpha D+(1-\alpha)A$ is at most $2\alpha(1-1/n)$, where $D$ is the diagonal matrix of degrees and $A$ the adjacency matrix of the tree. For every fixed $\delta>0$, uniformly over $p<k$ and $\theta_j\le-\delta$,

$$
\left|1-\alpha_0-\frac{2}{2-n\theta_j}\right|\le\frac{64}{\delta^3 n^2}
$$

for all sufficiently large $n$ depending only on $\delta$.

**Proof.** Put $e=1-\alpha$, $h(e)=2(1-e)/n+e\theta_j$, and subtract the threshold $2\alpha(1-1/n)I$ from the tree matrix. The desired eigenvalue condition is that this centered matrix have at least $k$ nonpositive eigenvalues.

First, for $n\ge6$ and $0\le e\le1/4$, the condition **holds** whenever $h(e)+4e^2\le0$. To see this, keep the principal submatrix on the leaves and the degree-two vertices. In that order it is

$$
\begin{pmatrix}
-a I_p & e B\\
e B^\top & (2\alpha/n) I+e A(F)
\end{pmatrix},
\qquad a=\alpha(1-2/n)\ge1/2 .
$$

Here $B$ records leaf-to-degree-two edges. Each row contains at most one 1 and each column at most two. Thus $B^\top B$ is diagonal with entries at most 2. Eliminating the negative block by completing the square gives $p$ negative directions and adds $(e^2/a)B^\top B$ to the lower block. This raises its $j$th eigenvalue by at most $4e^2$. The principal submatrix then has at least $p+j=k$ nonpositive eigenvalues, and interlacing gives the same lower bound for the full matrix.

In the opposite direction, Lemma 8.1 of the paper shows that the condition **fails** for $0<e\le1/4$ whenever $h(e)>6e^2/\alpha$. In particular, $h(e)>8e^2$ suffices. At $e=0$ it also fails, since only the $p<k$ leaves have degree below the threshold. [Lemma 8.1](https://arxiv.org/html/2611.36281v1#S8)

Finally, set $b=2/n-\theta_j\ge\delta$, $e_*=2/(nb)$, and $t=64/(\delta^3n^2)$. Then $h(e)=b(e_*-e)$ and $e_*\le2/(n\delta)$. Take $n$ large enough that $e_*+t\le3/(n\delta)\le1/4$. At $e=e_*+t$ we have

$$
h(e)+4e^2\le\frac{-64+36}{\delta^2 n^2}<0 .
$$

For every $0<e\le e_*-t$, we instead have $h(e)\ge64/(\delta^2n^2)>8e^2$, because $e\le2/(n\delta)$. Thus the smallest $e$ for which the condition holds lies within $t$ of $e_*$. This smallest $e$ is exactly $1-\alpha_0$ by Definition 3.5, even if the condition changes truth value more than once. This proves the uniform bound and hence the conjectured uniform $o(1/n)$ error.

# The cyclic quintic case excludes every complete bipartite graph

Cosme-Álvarez and Zenteno ask about cyclic quintic factors of domination polynomials of connected graphs. Here is an obstruction for an infinite family. Every $K_{a,b}$, with $a,b\ge1$, has at most two distinct nonzero real domination roots. The unrestricted realization problem remains open in this work. [Original question in Section 6](https://arxiv.org/html/2611.37797v1#S6)

A dominating set either meets both parts or consists of one entire part. Thus

$$
D(x)=((1+x)^a-1)((1+x)^b-1)+x^a+x^b .
$$

Put $x=-t$. Positive $x$ cannot be roots because the coefficients count sets. At $t=1$ the value $1+(-1)^a+(-1)^b$ is odd. It suffices to bound the roots in $0<t<1$ and in $t>1$.

* **Both sizes even.** The two factors in the product have the same sign, while $t^a+t^b>0$. There are no roots for $t>0$.
* **A part has size one.** Let the other size be $a$. The polynomial is $x(1+x)^a+x^a$. A nonzero root requires $|1-t|^a/t^{a-1}=1$. This ratio decreases strictly on $(0,1)$ and increases strictly on $(1,\infty)$, where it equals $(t-1)(1-1/t)^{a-1}$. There is at most one root on each interval.
* **Both sizes odd and at least three.** On $(0,1)$ write $S_j=(1-(1-t)^j)/t=\sum_{h=0}^{j-1}(1-t)^h$. Dividing $D(-t)$ by $t^2$ gives $S_aS_b-t^{a-2}-t^{b-2}$, strictly decreasing. On $t>1$ put $v=t-1$ and $L_j(v)=(1+v)^j-1-v^j$. Direct expansion gives $D(-t)=v^{a+b}-1-L_a(v)-L_b(v)$. The coefficient signs change once, giving at most one positive $v$ by Descartes' rule.
* **Mixed parity, both sizes at least two.** Take $a$ even and $b$ odd. On $(0,1)$ we obtain $S_aS_b+t^{a-2}-t^{b-2}>0$ since $S_aS_b\ge1$ and $b\ge3$. On $t>1$ expansion gives $1+L_a(v)-L_b(v)-v^{a+b}$. The coefficients of $L_j$ increase coefficientwise with $j$, so all middle coefficients have the same weak sign. Once again there is just one sign change.

Finally, if the splitting field of an irreducible quintic had cyclic Galois group of order five, complex conjugation would act trivially: its order divides both two and five. All five roots would therefore be real and distinct. The bound above rules this out for every complete bipartite graph.

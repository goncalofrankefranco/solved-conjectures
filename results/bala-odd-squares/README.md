# The rational correction in Bala's series for π²/3

Peter Bala proposed an exact rational correction for each odd $m=2k+1$, $k\ge0$. Write $(n)_j=n(n+1)\cdots(n+j-1)$ and set $H_m^{(2)}=\sum_{j=1}^m j^{-2}$. The claim is

$$
S_m=m\,m!\sum_{n\ge1}\frac{1}{(n)_{m+1}}\sum_{j=0}^m\frac1{(n+j)^2}
=4\sum_{i=0}^k\frac1{(2i+1)^2}-\frac{\pi^2}{3}.
$$

[Bala's November 26 formula in A195055](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A195/A195055.seq)

**Proof.** Put $w_n=m!/(n)_m$. The weight $m\,m!/(n)_{m+1}$ is $w_n-w_{n+1}$. For the term $1/t^2$, the allowed starting indices $n$ range from $\max(1,t-m)$ to $t$. Summing the weights therefore leaves $w_{\max(1,t-m)}-w_{t+1}$. All original summands are nonnegative. Since $w_1=1$, the resulting sum is

$$
S_m=H_m^{(2)}+A_m-B_m,\quad
A_m=\sum_{t=m+1}^\infty\frac1{t^2\binom{t-1}{m}},\qquad
B_m=\sum_{t=1}^\infty\frac1{t^2\binom{t+m}{m}}.
$$

Both auxiliary sums start at $A_0=B_0=\zeta(2)$. For $m\ge1$ they obey

$$
A_{m-1}+A_m=\frac{2}{m^2},\qquad B_{m-1}-B_m=\frac1{m^2}.
$$

To check these recurrences, the $t=m$ term in $A_{m-1}$ gives $1/m^2$. Adding the other summands of the two $A$ series gives $(m-1)!/(t-m)_{m+1}$ for $t\ge m+1$. Subtracting the $B$ summands gives $(m-1)!/(t)_{m+1}$ for $t\ge1$. Both tails sum to $1/m^2$, by the telescoping identity

$$
\frac1{(t)_{m+1}}=\frac1m\left(\frac1{(t)_m}-\frac1{(t+1)_m}\right).
$$

Consequently $B_m=\zeta(2)-H_m^{(2)}$. For odd $m$, $A_m=-\zeta(2)+2\sum_{j=1}^m(-1)^{j+1}/j^2$. Substitution cancels every even reciprocal square and doubles the two odd-square contributions. Using $2\zeta(2)=\pi^2/3$ gives the claim.

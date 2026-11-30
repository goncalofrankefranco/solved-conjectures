# A multiple of three with primorial arithmetic derivative

The multiples-of-three clause in A327978 proposes that 9 is the only multiple of 3 whose arithmetic derivative is a primorial greater than 1. The November 29 source revision records an earlier counterexample to the separate multiples-of-five clause. [Dated OEIS source](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A327/A327978.seq)

Take the primes $p=43{,}054{,}087$ and $q=2{,}380{,}299{,}617$. Then

$$
N=3^2pq=922{,}334{,}641{,}167{,}462{,}111.
$$

The arithmetic derivative satisfies $D(p)=1$ on primes and the product rule. Hence

$$
D(N)=6pq+9(p+q)=614{,}889{,}782{,}588{,}491{,}410
=2\cdot3\cdot5\cdot7\cdot11\cdot13\cdot17\cdot19\cdot23\cdot29\cdot31\cdot37\cdot41\cdot43\cdot47.
$$

Thus $N>9$, $3\mid N$, and $D(N)=47\#$. The witness came from factoring $(2p+3)(2q+3)=2(47\#)/3+9$. An independent second witness has $p=10{,}247$, $q=529{,}982{,}574{,}314{,}777$ and $D(9pq)=53\#$. Both refute the same clause.

Run `python results/primorial-derivative/check.py` from the repository root. It tests primality by exhaustive trial division and generates the primorials from scratch.

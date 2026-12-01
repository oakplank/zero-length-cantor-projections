#set document(title: "Zero-length projections of independent Cantor sets", author: "Jacob Branch", keywords: ("Cantor sets", "Lebesgue measure", "projections", "digit sets"))
#set page(paper: "us-letter", margin: (x: 0.93in, top: 0.85in, bottom: 0.80in), numbering: "1", number-align: center)
#set text(font: "Libertinus Serif", size: 12pt)
#set par(justify: true, leading: 0.64em, spacing: 0.76em)
#show heading.where(level: 1): set text(size: 16pt)
#show link: set text(fill: rgb("#264f65"))
#let ref(url, label) = link(url, label)
#let small(body) = text(size: 9.6pt, body)

#align(center)[
  #text(size: 22pt, weight: "bold")[Zero-length projections of\
  independent Cantor sets]
  #v(5pt)
  Jacob Branch (\@oakplank)\
  #small[Research preprint · Version 1.0.1 · 1 December 2026]
]
#v(7pt)
*Abstract.* Take the Cantor sets that retain the two outer thirds and the two outer quarters, respectively. The sum of the first set and a scaled copy of the second has zero Lebesgue measure for a dense $G_delta$ set of positive scales. Its Hausdorff dimension is one at every positive scale. At infinitely many frequencies, every point of the sum misses the same interval modulo one. The corresponding digit sets give a negative answer to Hochman's ICM Problem 4.10 and supply the scaled null support suggested by Nazarov, Peres and Shmerkin. For initial blocks of digits we also show how the classical thickness threshold separates this construction from a finite union of intervals at every scale. The length at the prescribed unscaled value remains open.

= 1. The two Cantor sets

For integers $p>=2$ and $1<=d<p$, let
$ K_(p,d)=lr({sum_(i>=1) a_i p^(-i) : a_i in {0,dots,d}}), quad s=d/(p-1). $
The convex hull of $K_(p,d)$ is $[0,s]$. In particular, $K_(p,1)$ uses digits $lr({0,1})$ and has maximum $1/(p-1)$. For $p>=3$, let $C_(1/p)$ be the central Cantor set obtained from $[0,1]$ by keeping the two outer intervals of relative length $1/p$ at every step. Its allowed base-$p$ digits are $lr({0,p-1})$. Multiplying every digit by $p-1$ gives $C_(1/p)=(p-1)K_(p,1)$.

Two bases $p,q$ are *multiplicatively independent* when no positive power of one equals a positive power of the other. Equivalently, $(log p)/(log q)$ is irrational.

*Theorem 1.* For the sets $K=K_(p,d)$ and $L=K_(q,e)$, put $s=d/(p-1)$ and $t=e/(q-1)$.

+ If $s+t<1$ and $p,q$ are multiplicatively independent, the positive scales $lambda$ with $|K+lambda L|=0$ form a dense $G_delta$.
+ If $s+t>=1$, then $K+lambda L$ is a finite union of nondegenerate closed intervals for every $lambda>0$.

Here $|dot|$ denotes Lebesgue measure. A dense $G_delta$ is an intersection of countably many dense open sets. For $p=3,q=4,d=e=1$ the two digit sets have maxima $1/2$ and $1/3$, so $s+t=5/6$. Their normalized copies satisfy
$ C_(1/3)+Lambda C_(1/4) = 2 lr(( K_(3,1) + (3 Lambda)/2 K_(4,1) )). $
By the dimension theorem of Peres and Shmerkin, this sum has dimension $min(1,log_3 2+log_4 2)=1$ for every $Lambda>0$ [1].

#pagebreak()
= 2. A missing interval in every shifted digit expansion

Choose $epsilon>0$ so that $c=s+t+epsilon t<1$. For each $N>=1$ define
$ U_N = union_(k>=N,m>=1) lr(( q^m/p^k, (q^m+epsilon)/p^k )). $
Irrationality of $log_q p$ makes the numbers $q^m/p^k$ dense in the positive line even with $k,m$ arbitrarily large. This follows by taking logarithms and using density of the fractional parts of $k log_q p$. Thus $U_N$ is open and dense. Each scale in $⋂_N U_N$ has infinitely many exponents $k$ such that
$ 0 < p^k lambda-q^m < epsilon $
for some $m$. Fix one such scale. For any $x in K$, the integer part of its shifted expansion leaves a tail in $[0,s]$. In symbols $p^k x in ZZ+K$. Similarly $q^m y in ZZ+L$ for every $y in L$. Since $0<=y<=t$, the decomposition
$ p^k dot lr((x + lambda y)) = p^k x + q^m y + lr((p^k lambda - q^m)) y $
shows that the fractional part always lies in $[0,c]$. The interval $(c,1)$ is missed by every point of the sum at each of the selected frequencies.

*Lemma.* If $F$ is bounded, measurable and has positive length, and $J$ is an open subinterval of the unit circle, then
$ lim_(T->infinity) integral_F bold(1)_J (lr({T z})) dif z=|F| |J|. $
Here the braces denote fractional part. For an interval $F$, integration over the complete periods of length $1/T$ leaves two end pieces of total length at most $2/T$. This proves the formula for a finite union of intervals. Approximating a bounded measurable set in symmetric-difference measure proves the lemma.

Apply the lemma at $T=p^k$ and $J=(c,1)$. The integral vanishes at every selected frequency, so $|K+lambda L|=0$. Finally, $K+lambda L$ moves by at most $t |lambda-lambda'|$ in Hausdorff distance when the scale changes to $lambda'$. By outer regularity its measure is upper semicontinuous. Hence its entire zero set is $G_delta$. It contains the dense set constructed above.

#pagebreak()
== The interval case, including equality

Fix $lambda>0$ and suppose $s+t>=1$. Form a sequence $w_1>=w_2>=dots$ from $d$ copies of each $p^(-i)$ and $e$ copies of each $lambda q^(-j)$, for $i,j>=1$. Keep all repeated weights. Choosing any subset of the copies at one position gives exactly the allowed digits there. Thus the sums of subsequences are precisely $K+lambda L$. The series has total $s+lambda t$.

*Bound the tail.* Write $R_n=sum_(h>n) w_h$. Take $w=w_n<=min(p^(-1),lambda q^(-1))$. Let $i$ be the first index with $p^(-i)<w$ and $j$ the first with $lambda q^(-j)<w$. The preceding weights are at least $w$. Every copy counted below is strictly smaller than $w$, so it occurs after position $n$ even if some weights tie. Summing the two geometric series gives
$ R_n &>= d sum_(ell=i)^infinity p^(-ell) + e lambda sum_(ell=j)^infinity q^(-ell) \
      &= s p^(-(i-1)) + t lambda q^(-(j-1)) >= (s+t) w_n >= w_n . $

*Fill the tail interval.* Since $w_n -> 0$, choose $N$ so the bound holds for all $n>=N$. At position $n$, skipping the weight allows a remaining target in $[0,R_n]$ and taking it allows a target in $[w_n,w_n+R_n]$. These intervals overlap or meet because $w_n<=R_n$. Starting with any target in $[0,w_N+R_N]$, skip $w_n$ if the current target is at most $R_n$. Otherwise subtract $w_n$. After this choice the remainder lies in $[0,R_n]$. Since $R_n -> 0$, the chosen terms sum to the original target [6]. Each choice of the first $N-1$ terms now contributes a translate of the same interval $[0,w_N+R_N]$. These finitely many translates give the entire sum, and their common length is positive.

Coarse gaps can survive even at equality. Take $K=K_(3,1)$, $L=K_(5,2)$ and $lambda=1/10$. Here $s=t=1/2$. The first ternary digit places $K$ in $[0,1/6] union [1/3,1/2]$, and $lambda L subset.eq [0,1/20]$. Thus the sum misses $(13/60,1/3)$.

== Comparison with Newhouse's Gap Lemma

For $s<1$, each first-level piece of $K_(p,d)$ has hull length $s/p$, and each gap between neighbors has length $(1-s)/p$. The ratio repeats at each level. In decreasing order of gap size, each bridge beside a gap includes the adjoining piece. At the leftmost first-level gap the bridge on the left is exactly one piece. This gives the thickness $tau(K)=s/(1-s)$ [5, §2.1]. Likewise $tau(L)=t/(1-t)$ for $t<1$. Thus
$ tau(K) tau(L) >= 1 quad arrow.l.r.double quad s+t >= 1 . $

Newhouse's Gap Lemma gives intersection for thickness product greater than one if the hulls overlap and neither set lies in a gap of the other [9]. Apply it to $K$ and $z-lambda L$ to test whether $z in K+lambda L$. Astels includes equality. At product at least one, the sum fills its hull if each set's largest gap is at most the other set's hull length [10]. Section 4 applies that result to smaller copies to recover the finite union at every scale. If either digit alphabet is full, its set is $[0,1]$ and the tail proof applies directly.

For the counterexample, $tau(K_(3,1))=1$ and $tau(K_(4,1))=1/2$. Their product is $1/2$ at every positive scale. The zero-length conclusion in this range follows from the missing interval in the digit expansion.

#pagebreak()
= 3. Consequences for projections and slices

*A prescribed product.* Multiplication by $p$ modulo one maps $K_(p,d)$ onto itself when $d<p-1$. One digit is removed, and any point has a preimage obtained by adding a leading zero. Thus $K_(3,1)$ and $K_(4,1)$ are compact invariant sets for the two integer maps in Hochman's Problem 4.10 [2]. Their product has dimension $log_3 2+log_4 2>1$. Orthogonal projection onto the line spanned by $(1,lambda)$ has the same length-zero property as the linear map $(x,y) mapsto x+lambda y$, since they differ by a nonzero scale and an isometry. Theorem 1 gives a non-axis projection of zero length.

For the normalized product, the intercepts of lines $x+Lambda y=u$ meeting the product form exactly $C_(1/3)+Lambda C_(1/4)$. At each exceptional $Lambda$ even the lines meeting it at one point have a null set of intercepts. The conjecture for every non-axis direction in Peres and Shmerkin, §5(4), would require a positive-measure set of intercepts with slices of dimension $log_3 2+log_4 2-1$ [1].

*How large is the set of scales?* Theorem E of Shmerkin and Solomyak gives Hausdorff dimension zero for the scales at which these supercritical Cantor sums have zero length [4]. Theorem 1 also gives packing dimension one in every open interval. Indeed, a countable cover by sets of upper box dimension uniformly below one is meagre there, whereas a dense $G_delta$ is comeagre. The normalized scale $Lambda=1$ corresponds to digit scale $lambda=3/2$. The argument determines neither this length nor the length at digit scale $1$.

*Examples with dimension arbitrarily close to two.* Fix any two independent integer multipliers $p,q$. For large $n$ put $P=p^n$, $Q=q^n$. In base $P$, allow the digits from zero through $floor((P-2)/2)$, and in base $Q$ do the same. The two hull lengths have sum strictly below one. The two dimensions tend individually to one as $n$ tends to infinity.

Make each compact set invariant under its original multiplier by taking its images under the first $n$ cyclic iterates modulo one. The union is invariant because removing $n$ digits maps the original set onto itself. Equivalently these are finitely many cyclic shifts of the block digit expansions. Each shifted set is included in a finite union of affine copies of the original, with linear factor $p^i$ or $q^j$. For every pair of shifts the scales producing null sums contain a rescaled dense $G_delta$ by Theorem 1. Their finite intersection works for both invariant unions, which retain the original dimensions. Compactness modulo one also follows directly from the finite union of the compact digit cylinders. In fact each shifted set stays below one since its digit sequence contains one constrained digit block in every period of $n$.

#pagebreak()
= 4. Relation to earlier work

Nazarov, Peres and Shmerkin proved singularity of the natural convolution at a dense set of scales for independent Pisot reciprocals. Their Lemma 4.2 gives the near resonances. Their final section distinguishes singularity of this distribution from zero length of its support [3]. A singular distribution can have a full interval as its support. The proof above uses a gap valid for every point of the support.

Miwa obtained the same digit-width threshold for a radial interior problem and used a related digit-shift obstruction [5]. The earlier *Two bases* note records the change of scale and a related lattice identity [7]. The proof of Erdős 125 by Tsoukalas and coauthors uses a lower-digit gap to control the density of an integer sum [8]. Here the absolute error $|p^k lambda-q^m|$ bounds the error uniformly for real points in both Cantor sets.

*The interval case from Astels's theorem.* Suppose $s,t<1$ and $s+t>=1$. The largest gaps of $K$ and $eta L$ have lengths $(1-s)/p$ and $eta(1-t)/q$. They fit in the opposite hulls exactly when
$ a = (1-s)/(p t) <= eta <= (q s)/(1-t) = b . $
Since $s t >= (1-s)(1-t)$, we have $b/a >= p q$. Given $lambda>0$, choose $j$ with $lambda q^(-j)<a$. Choose the least $i>=0$ for which $eta=lambda q^(-j) p^i>=a$. Then $a<=eta<p a<=b$, so $K+eta L$ fills its hull by [10]. Fixing the first $i$ digits of $K$ and the first $j$ digits of $L$ gives a translate of $p^(-i) lr((K+eta L))$. There are finitely many such choices and they cover $K+lambda L$. Thus the interval assertion also follows from the classical thickness theorem.

*Research and verification.* Jacob Branch (\@oakplank) directed the research. OpenAI Codex derived the argument and checked it in a separate review. The Lean files prove Theorem 1(1), including the normalized example, and verify the full counterexample in §3. They check independence, closed invariant factors, product dimension greater than one, and a zero-length orthogonal projection onto an oblique line. Theorem 1(2) is proved above in natural language.

#v(2pt)
*References*

#set text(size: 10pt)
#set par(leading: 0.50em, spacing: 0.58em)
[1] Y. Peres and P. Shmerkin, #ref("https://arxiv.org/abs/0705.2628", [*Resonance between Cantor sets*]), Ergodic Theory Dynam. Systems 29 (2009), 201–221. Theorem 2 and §5(4).

[2] M. Hochman, #ref("https://math.huji.ac.il/~mhochman/preprints/icm-4.pdf#page=19", [*Dimension theory of self-similar sets and measures*]), Proc. ICM 2018. Problem 4.10.

[3] F. Nazarov, Y. Peres and P. Shmerkin, #ref("https://arxiv.org/abs/0905.3850", [*Convolutions of Cantor measures without resonance*]), Israel J. Math. 187 (2012), 93–116. Lemma 4.2 and §5.

[4] P. Shmerkin and B. Solomyak, #ref("https://arxiv.org/abs/1406.0204", [*Absolute continuity of self-similar measures, their projections and convolutions*]), Trans. Amer. Math. Soc. 368 (2016), 5125–5151. Theorem E.

[5] Y. Miwa, #ref("https://arxiv.org/abs/2609.03400", [*A thickness boundary and modular obstructions for two-set radial projections*]), 2026. Theorem 1.1 and §§2–4.

[6] R. Anisca and M. Ilie, #ref("https://doi.org/10.4153/CMB-2001-002-8", [*A technique of studying sums of central Cantor sets*]), Canad. Math. Bull. 44 (2001), 12–18. Theorem 1.

[7] MrlyProd, #ref("https://mrly.net/research/notes/cobham/", [*Two bases*]), Object S. Resonance normalization and the lattice length identity.

[8] G. Tsoukalas et al., #ref("https://arxiv.org/abs/2605.22763", [*Advancing mathematics research with AI-driven formal proof search*]), 2026. Appendix B.4.

[9] S. Newhouse, #ref("https://doi.org/10.1007/BF02684771", [*The abundance of wild hyperbolic sets and non-smooth stable sets for diffeomorphisms*]), Publ. Math. IHÉS 50 (1979), 101–151. Lemma 4.

[10] S. Astels, #ref("https://doi.org/10.1090/S1079-6762-99-00068-2", [*Thickness measures for Cantor sets*]), Electron. Res. Announc. Amer. Math. Soc. 5 (1999), 108–111. §2.

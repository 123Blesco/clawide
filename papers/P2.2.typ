#import "lib/paper.typ": *

#show: paper.with(
  title: "Oracle-Rank Barriers for q-SDH Reductions",
  short-title: "Oracle-Rank Barriers for q-SDH",
  subtitle: "Algebraic debt, perfect-solver simulation, and rank-or-rarity",
  pid: "P2.2",
  keywords: ("q-SDH", "q-type assumptions", "meta-reductions", "AGMOS", "algebraic group model", "oblivious sampling", "black-box separations"),
  abstract: [
    A $q$-type assumption such as $q$-SDH hands the adversary a power ladder
    $g, g^x, dots, g^(x^q)$ whose length grows with a scheme's usage
    parameter. Lu and Zhandry rule out fully black-box reductions from
    prime-order $q$-SDH to fixed-size assumptions in generic representations
    and already cover ordinary algebraic reductions. We prove a resource lower
    bound inside the established group-valued-random-oracle AGM and AGM with
    oblivious sampling (AGMOS). At a solver call, normalize the algebraic
    explanations of $H,X_1,dots,X_q$ to the generator, at most $n$ non-base
    fixed-game elements, and earlier oracle samples. Earlier deterministic
    perfect-solver replies are substituted by known scalar multiples of their
    queried-base rows and create no permanent coordinate. If the oracle
    coefficient block has rank $sigma$, the complete query rank is at most
    $n+1+sigma$. Thus every call with $sigma<q-n$ admits the exact
    Lu--Zhandry root-list simulation. Any fully black-box RO-AGM or AGMOS
    reduction basing $q$-SDH on a hard fixed game must therefore reach
    $sigma>=q-n$ in one call with nonnegligible probability; quantitatively,
    the high-rank probability pays the reduction advantage up to hardness,
    extraction, and runtime-compilation errors. The threshold is sharp for
    coefficient-only arguments. We further prove a rank-or-rarity law: if
    uniform sample logarithms are independent of a call's coefficient matrix,
    a rank-$sigma$ affine query is a valid power ladder with probability at
    most $min(1, r(r-1)\/r^sigma)$. A full-rank first call is consequently
    valid with probability below $1\/r$ when $q>=n+3$. This incidence result
    does not automatically survive adaptive solver feedback; identifying that
    dependence also explains why existing TOFR does not mechanically close the
    remaining branch. A certified affine-trace theorem for monitored native
    representations is retained as a complementary result. Twenty-three exact
    finite-field tests validate normalization, rank thresholds, malformed
    calls, perfect-solver semantics, and the incidence bound.
  ],
)

// Long audit tables must be allowed to break across pages.
#show figure.where(kind: table): set block(breakable: true)

= Introduction

Pairing-based cryptography leans, in large parts of its deployed and
standardized corpus, on assumption *families* parametrized by an integer $q$
that grows with usage. The prototype is the strong Diffie–Hellman assumption
of Boneh and Boyen @bb2008: in a group of prime order $r$, given the power
ladder $g, g^x, g^(x^2), dots, g^(x^q)$, it must be infeasible to output any
pair $(c, g^(1\/(x+c)))$. The parameter is not cosmetic. In the Boneh–Boyen
short-signature proof, $q$ equals the adversary's signing-query budget
@bb2008; in the BBS family it tracks the number of issued signatures, and
recent concrete-security work shows the dependence is real in both directions
@cat2025 @caht2026; and Cheon's algorithms show that the assumption
*quantitatively degrades* as the ladder lengthens, by roughly $sqrt(d)$ bits
of security for favorable divisors $d$ of $r plus.minus 1$ @cheon2006. A
$q$-type assumption is therefore an awkward foundation: a family whose
strength deteriorates in exactly the parameter that deployments increase.

Problem P2.2 poses the natural structural question. *Either* exhibit a
black-box reduction from $q$-SDH to a constant-size assumption — one whose
instance size does not grow with $q$ — *or* prove via meta-reduction that no
such reduction exists. The required deliverables are a uniform-notation
catalogue, an implication graph with cited edges and loss factors, a written
account of where an attempted constant-size reduction breaks, and a precisely
scoped meta-reduction statement, proved or stated as a target.

Our answer is an *established-model resource barrier*. It does not claim
column-space compression or the root-list simulator as new: both are central
to the published generic-representation proof. The new question is what
happens when RO-AGM or AGMOS gives a reduction polynomially many raw source
elements, so the old fixed-column count alone no longer applies. The answer is
call-local: one solver call must carry at least $q-n$ independent oracle
coefficient directions. Under coefficient-oblivious uniform sampling, that
same high rank makes a valid power ladder rare.

#keybox(title: "Main findings and exact boundary")[
  #tag("CITED") On the published side, no fully black-box
  generic-representation reduction bases prime-order $q$-SDH on a true
  fixed-size assumption whose challenger emits $n$ group elements, once
  $n < q - 1$ in a single group or $binom(n+2, 2) < q$ with a bilinear map
  @luzhandry2024.
  #tag("PROVED") In RO-AGM or AGMOS, let $n$ count non-base fixed-game source
  elements and let $sigma$ be the rank of the oracle-sample coefficient block
  in one normalized solver call. Every call with $sigma<q-n$ is perfectly
  simulatable. A reduction basing $q$-SDH on a hard fixed game must therefore
  reach $sigma>=q-n$ with nonnegligible probability in one call. This
  threshold is exact for coefficient-only arguments.
  #tag("PROVED") If uniform sample logarithms are independent of that call's
  coefficients, validity is at most
  $min(1, r(r-1)\/r^sigma)$. At full rank it is below $1\/r$ for
  $q>=n+3$. The remaining established-model branch is adaptive solver
  feedback, which can destroy this independence.
  #tag("PROVED") Separately, CAT-FBB retains a fixed-representation result:
  monitored native code is ruled out whenever its verified affine
  solution-space dimension stays below $q$.
]

== Contributions and honest scope

We contribute (i) the typed catalogue and audited implication graph with
per-edge losses (§3–4, #ref(<fig:graph>)); (ii) the catalogue of constant-size
prime-order candidates and what each does *not* supply (§5); (iii) Cheon's
quantitative obstruction restated in typed notation (§6); (iv) the exact break
point of the direct SXDH embedding — an exponent-span argument that kills the
attempt already at $x^2$ (§7); (v) an audit of the Lu–Zhandry
generic-representation separation and a new boundary corollary: every
*representation-uniform* fully black-box standard-oracle reduction is already
a generic-representation reduction and inherits the published thresholds (§8);
(vi) the CAT-FBB verified-quotient interface and a self-contained specialization
of Lu--Zhandry's $q$-SDH simulation to that interface, including an explicit
left-kernel formulation, exact expected-time solver simulation, a strict-PPT
negligible-distance variant, comparison with GR, AGM, RO-AGM, AGMOS, and
bounded-freshness models, structured-operation corollaries, and a
typed bilinear trace lemma (§9, #ref(<fig:meta>),
#ref(<fig:region>)); (vii) the oracle-rank barrier for RO-AGM/AGMOS, including
solver-answer normalization, the sharp $q-n$ algebraic-debt threshold, and its
quantitative high-rank event bound; (viii) the exact rank-or-rarity incidence
law for coefficient-oblivious uniform samples; (ix) post-mortems of three dead extensions - random
relabeling, efficient sparse encodings, and density-only transfer — each with
its exact failure point (§10); and (x) a final scope
classification separating what is ruled out from what is open (§11–12).

We state the scope plainly, as the problem's ground rules demand. Nothing
here reduces $q$-SDH to a constant-size prime-order assumption, and nothing
here is an unrestricted black-box impossibility. The status of P2.2 is
*partial but materially advanced*: complete for the catalogue, the published
generic boundary, the CAT-FBB class, the established-model oracle-rank lower
bound, and coefficient-oblivious incidence. It remains open under adaptive
solver feedback, for arbitrary unmonitored fixed-representation machines,
nonlinear native structure, and non-black-box adversary use.

= Setting and typed notation

#tag("CITED") Throughout, $r$ is prime,
$e : bb(G)_1 times bb(G)_2 -> bb(G)_T$ is a non-degenerate bilinear map on
groups of order $r$, and $g_1, g_2$ are fixed generators. We write
$[z]_1 = g_1^z$, $[z]_2 = g_2^z$, and $[z]_T = e(g_1, g_2)^z$ for
$z in ZZ_r$ @bb2008.

#definition(name: "typed power ladder")[
  #tag("PROVED") For $I subset ZZ_(>=0)$, the typed power ladder is
  $ P_i (x; I) = ([x^j]_i)_(j in I), $
  where $[x^0]_i = [1]_i$ is the named base. "Search" means output the named
  value; "decision" means distinguish the named value from an independent
  uniform element of the same typed group. The two tasks are never silently
  interchanged.
]

The typing discipline matters more than it may appear: the names DHE, strong
DH, BDHE, and their index shifts are not canonical across the literature, so
every claim below refers to a displayed tuple, never to a bare acronym
@cheon2006 @luzhandry2024. Near-name variants are not identified without
tuple equality.

= The assumption catalogue

The first deliverable is a uniform-notation catalogue (sub-goal SG-01,
complete). #ref(<tab:inv>) lists the inversion and strong-DH family;
#ref(<tab:exp>) lists the exponent and gap family. Each row records the exact
instance and target in typed notation, with the epistemic tag under which the
research log holds it.

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Name*], [*Exact instance and target*]),
    table.hline(stroke: 0.5pt),
    [#tag("CITED") $q$-SDH (source core)],
      [Input $P_1 (x; {0, dots, q})$; output any $(c, [1\/(x+c)]_1)$ with
       $c in ZZ_r$, $x + c eq.not 0$ @bb2008 @luzhandry2024.],
    [#tag("CITED") $q$-SDH (typed Boneh–Boyen)],
      [The source core plus $[1]_2, [x]_2$; the extra $bb(G)_2$ terms permit
       public verification but do not alter the search relation @bb2008.],
    [#tag("CITED") $q$-DHI],
      [Input $P_1 (x; {0, dots, q})$; output $[1\/x]_1$ — the prescribed
       choice $c = 0$ of the $q$-SDH relation @bb2008.],
    [#tag("PROVED") $q$-DDHI],
      [Input $P_1 (x; {0, dots, q})$ and $T in bb(G)_1$; decide whether
       $T = [1\/x]_1$ or $T arrow.l bb(G)_1$ uniform.],
    [#tag("CITED") $q$-BDHI],
      [Symmetric original: input $(g, g^x, dots, g^(x^q))$, output
       $e(g,g)^(1\/x)$. Typed lift: input $P_1 (x; {0, dots, q})$ and
       $[1]_2$; output $[1\/x]_T$ @bbibe2004 @bbg2005.],
    [#tag("PROVED") $q$-DBDHI],
      [Decision version of the typed target: distinguish $T = [1\/x]_T$ from
       uniform $T arrow.l bb(G)_T$.],
    [#tag("CITED") $q$-wBDHI],
      [Input independent generators $g_1, h_2$ and $P_1 (x; {1, dots, q})$;
       output $e(g_1, h_2)^(1\/x)$ @bbg2005.],
    [#tag("CITED") $q$-wBDHI$zws^*$],
      [Same input as $q$-wBDHI; output $e(g_1, h_2)^(x^(q+1))$ @bbg2005.],
    table.hline(stroke: 0.7pt),
  ),
  caption: [The inversion and strong-DH family in typed notation (SG-01).],
) <tab:inv>

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Name*], [*Exact instance and target*]),
    table.hline(stroke: 0.5pt),
    [#tag("CITED") $q$-DHE],
      [Input $P_1 (x; {0, dots, q})$; output $[x^(q+1)]_1$ @luzhandry2024.],
    [#tag("CITED") $q$-DDHE],
      [Input $P_1 (x; {0, dots, q})$ and $T in bb(G)_1$; decide whether
       $T = [x^(q+1)]_1$ or uniform. Also called $q$-strong DDH in some
       sources @luzhandry2024.],
    [#tag("CITED") $q$-BDHE (gap form)],
      [Input independent $g_1, h_2$ and $[x^j]_1$ for
       $j in {0, dots, q-1, q+1, dots, 2q}$; output $e(g_1, h_2)^(x^q)$
       @bbg2005 @cheon2006.],
    [#tag("PROVED") $q$-DBDHE],
      [Decision version of the preceding gap target in $bb(G)_T$.],
    [#tag("CITED") $q$-aBDH],
      [Input $P_1 (x; {0, dots, q})$, $[1]_2, [x]_2$, an independent $h_2$,
       and $h_2^(x^(q+2))$; output $e(g_1, h_2)^(x^(q+1))$ @bb2008.],
    table.hline(stroke: 0.7pt),
  ),
  caption: [The exponent and gap family in typed notation (SG-01). The gap
  tuple omits the power $x^q$ that its target exponentiates.],
) <tab:exp>

= The implication graph and its loss audit

#tag("PROVED") An arrow $H(A) -> H(B)$ means "hardness of $A$ implies
hardness of $B$": operationally, a breaker for $B$ is transformed into a
breaker for $A$. Every edge in #ref(<fig:graph>) was audited against the
primary reduction text — not a survey summary — and carries its
transformation, call count, and loss in #ref(<tab:edges>).

#fig("/figures/P2.2/implication_graph.svg", width: 96%, caption: [
  The audited implication graph (SG-02), drawn from the edge table below;
  schematic rendering of proved/cited reductions, not data. Solid computational
  family in blue; the decisional pair at lower right; $q$-SDH highlighted as
  the problem's anchor. Every edge is one oracle call and success-preserving.
  The truncation family $H(q"-"X) -> H(k"-"X)$, $k <= q$, applies to
  $X in {"SDH", "DHI", "DDHI", "BDHI", "DBDHI", "wBDHI"}$ but not to targets
  whose exponent depends on $q$ (DHE, wBDHI$zws^*$, gap-BDHE).
]) <fig:graph>

#figure(
  table(
    columns: (28%, 49%, 23%),
    align: (left, left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Edge*], [*Breaker transformation*], [*Loss*]),
    table.hline(stroke: 0.5pt),
    [#tag("CITED") $H(q"-aBDH") -> H(q"-SDH")$],
      [Run the $q$-SDH breaker to get $(c, [1\/(x+c)]_1)$. Divide
       $X^(q+2) - (-c)^(q+2)$ by $X + c$ to get $X^(q+1) + w(X)$ with
       $deg w <= q$; pairing and the supplied $h_2^(x^(q+2))$ isolate the
       wanted $x^(q+1)$ term @bb2008.],
      [1 call; $epsilon$ preserved; $O(q)$ ops],
    [#tag("PROVED") $H(q"-SDH") -> H(q"-DHI")$],
      [Feed the same ladder to the DHI breaker; return its output as the SDH
       answer with $c = 0$ @bb2008.],
      [1 call; $epsilon$; $O(1)$],
    [#tag("PROVED") $H(q"-BDHI") -> H(q"-DHI")$],
      [Pair the DHI output $[1\/x]_1$ with $[1]_2$ @bbibe2004 @bb2008.],
      [1 call; $epsilon$; 1 pairing],
    [#tag("CITED") $H(q"-BDHI") -> H(q"-wBDHI"zws^*)$],
      [From $(w, w^beta, dots, w^(beta^q))$, give the wBDHI$zws^*$ breaker
       base $w^(beta^q)$, the reversed ladder, and $h = w^s$; raise its answer
       to $1\/s$ @bbg2005.],
      [1 call; $epsilon$; $O(q)$ ops],
    [#tag("CITED") $H(q"-wBDHI"zws^*) <-> H(q"-wBDHI")$],
      [Reverse the ladder with new base $g_1^(x^q)$ and hidden exponent
       $1\/x$; the two targets transform into one another @bbg2005.],
      [1 call each way; $epsilon$; $O(q)$],
    [#tag("PROVED") $H(q"-wBDHI"zws^*) -> H(q"-DHE")$],
      [Run the DHE breaker on $(g_1, g_1^x, dots, g_1^(x^q))$ and pair its
       output $g_1^(x^(q+1))$ with $h_2$ @bbg2005 @cheon2006.],
      [1 call; $epsilon$; 1 pairing],
    [#tag("PROVED") $H(q"-DHE") -> H(q"-DHI")$],
      [To use a DHI breaker, set base $g_1^(x^q)$, hidden exponent $1\/x$, and
       reverse the ladder; its output is $g_1^(x^(q+1))$ @cheon2006.],
      [1 call; $epsilon$; $O(q)$ reversal],
    [#tag("PROVED") $H((q+1)"-BDHE") -> H(q"-DHE")$],
      [On the gap tuple, run the $q$-DHE breaker on the prefix through $x^q$
       and pair $g_1^(x^(q+1))$ with $h_2$; ignore higher powers @cheon2006.],
      [1 call; $epsilon$; 1 pairing],
    [#tag("PROVED") $H(q"-DDHI") -> H(q"-DBDHI")$],
      [Pair every source challenge with $[1]_2$ and invoke the DBDHI
       distinguisher @bbibe2004.],
      [1 call; advantage preserved; 1 pairing],
    [#tag("PROVED") $H(q"-"X) -> H(k"-"X)$, $k <= q$],
      [Delete the unused suffix of the ladder before calling the $k$-breaker;
       valid for $X in {"SDH", "DHI", "DDHI", "BDHI", "DBDHI", "wBDHI"}$
       @bb2008.],
      [1 call; preserved; $O(q)$ handling],
    table.hline(stroke: 0.7pt),
  ),
  caption: [Audited edge table (SG-02). $epsilon$ denotes the invoked
  breaker's success probability or advantage.],
) <tab:edges>

#tag("PROVED") The truncation edge formalizes why the assumptions strengthen
as $q$ grows: hardness at the larger parameter implies hardness at the
smaller, while the converse is not supplied by tuple truncation.
#tag("CITED") Boneh and Boyen further prove $q$-SDH random self-reducible by
rescaling the hidden exponent and bases — one solver call, success preserved,
$O(q)$ exponentiations @bb2008.

= Constant-size prime-order candidates

Which fixed-size assumptions could serve as a target? #ref(<tab:static>)
catalogues the standard candidates (SG-03), separating source-group,
cross-source, and target-group consequences.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Assumption*], [*Fixed-size typed experiment*],
      [*What it supplies — and does not*]),
    table.hline(stroke: 0.5pt),
    [#tag("CITED") DDH in $bb(G)_i$],
      [Distinguish $([1]_i, [a]_i, [b]_i, [a b]_i)$ from
       $([1]_i, [a]_i, [b]_i, [z]_i)$.],
      [A decisional degree-two correlation in one source group; no source
       power ladder @luzhandry2024.],
    [#tag("CITED") XDH / SXDH],
      [XDH: DDH holds in the designated source group despite the pairing;
       SXDH: DDH in both $bb(G)_1$ and $bb(G)_2$.],
      [Constant-size decisional assumptions for asymmetric pairings; no map
       from $bb(G)_T$ back to a source group @yuen2024 @gps2008.],
    [#tag("CITED") DLIN in $bb(G)_i$],
      [For independent $u, v, h$: distinguish
       $(u, v, h, u^a, v^b, h^(a+b))$ from the tuple with random last
       element.],
      [A constant-size linear-relation challenge; still a fixed-dimensional
       source exponent span @bbs2004.],
    [#tag("CITED") co-CDH],
      [Given $([1]_1, [a]_1, [1]_2)$, output $[a]_2$.],
      [A constant-size cross-source search problem; pairing reveals $[a]_T$
       but not $[a]_2$ in the typed interface @bgls2003 @gps2008.],
    [#tag("CITED") DBDH],
      [Given $([1]_1, [a]_1, [b]_1, [1]_2, [c]_2, T)$, distinguish
       $T = [a b c]_T$ from uniform.],
      [A constant-size target-group decision problem; it does not manufacture
       $[x^j]_1$ for unboundedly many $j$ @bbibe2004.],
    table.hline(stroke: 0.7pt),
  ),
  caption: [Constant-size prime-order candidates (SG-03). For every true
  fixed-size candidate here, the generic separation of §8 rules out the fully
  black-box generic reduction from $q$-SDH once $q$ crosses the dimension
  threshold; this is *not* a claim that any of these assumptions is false
  @luzhandry2024.],
) <tab:static>

= The quantitative obstruction: Cheon's exponent recovery

Even before any separation, the ladder itself leaks. The following two
statements are Cheon's, restated in typed notation.

#proposition(name: [Cheon, $d | r - 1$])[
  #tag("CITED") If a divisor $d <= q$ of $r - 1$ is available, the ladder
  contains $g^x$ and $g^(x^d)$, and $x$ is recoverable in
  $O(log r (sqrt((r-1)\/d) + sqrt(d)))$ group operations @cheon2006.
]

#proposition(name: [Cheon, $d | r + 1$])[
  #tag("CITED") If $d | r + 1$ and the ladder reaches degree $2d$, then $x$
  is recoverable in $O(log r (sqrt((r+1)\/d) + d))$ group operations
  @cheon2006.
]

#corollary[
  #tag("PROVED") Recovering $x$ immediately solves $q$-SDH: choose any
  $c eq.not -x$ and compute $[1\/(x+c)]_1$ by known-scalar exponentiation.
]

#tag("CITED") These attacks reduce generic square-root security by roughly a
factor $sqrt(d)$ for favorable divisors, so concrete group sizes must account
for both $q$ and the factorization of $r plus.minus 1$ @cheon2006. This is
the quantitative face of the same phenomenon the rest of the paper treats
structurally: the ladder is a high-dimensional correlated object, and nothing
constant-size manufactures it.

= Where a direct reduction dies: the exponent-span barrier

The problem asks for a written account of where an attempted
constant-size-assumption reduction breaks. Attempt A001 tried the most
natural route: use one source-group DDH challenge — hence one component of an
SXDH challenge — to synthesize the ladder a $q$-SDH adversary expects, and
convert its answer into a DDH decision. The reduction class tested is
straight-line, type-preserving, and algebraic: it combines challenge elements
by group operations and known-scalar exponentiation, invokes one $q$-SDH
adversary, and has no source-group encoding of a target-group pairing value.

#proposition(name: "symbolic exponent-span barrier")[
  #tag("PROVED") Let $r$ be odd. Fix an execution branch of a straight-line
  algebraic reduction and represent the random-branch DDH exponents by formal
  indeterminates $(1,A,B,Z)$ over $FF_r$. Let
  $L_"sym"=op("span")_(FF_r){1,A,B,Z}$.
  If $X in L_"sym"$ and $X^2 in L_"sym"$ as polynomial identities, then
  $X$ is constant. Consequently the prefix
  $([1]_1,[x]_1,[x^2]_1)$ cannot be embedded symbolically with a
  challenge-dependent $x$. For an execution producing at most $T$ distinct
  degree-at-most-two symbolic exponents, the same conclusion holds after
  sampling independent $a,b,z in FF_r$ except with collision probability
  $O(T^2/r)$.
]

#proof[
  Write $X=alpha_0+alpha_1 A+alpha_2 B+alpha_3 Z$. If $X^2 in L_"sym"$,
  comparison of the coefficients of $A^2,B^2,Z^2,A B,A Z,B Z$ forces
  $alpha_1=alpha_2=alpha_3=0$ over an odd prime field. This is a statement in
  the polynomial ring, not the false scalar statement that
  $op("span"){1,a,b,z}$ is a proper subset of $FF_r$. After evaluation, two
  distinct degree-at-most-two symbolic exponents collide with probability at
  most $2/r$ by the Schwartz--Zippel bound. A union bound over fewer than
  $T^2/2$ pairs gives $O(T^2/r)$. Conditioned on no collision, all equality
  branches agree with the symbolic execution, so any admissible $x$ is a
  known constant and cannot transfer distinguishing advantage. Pairing does not
  repair the embedding: it produces degree-two exponents in $bb(G)_T$ only,
  while $q$-SDH needs the missing powers in $bb(G)_1$, and the typed
  interface has no operation $bb(G)_T -> bb(G)_1$.
]

#remark[
  #tag("PROVED") This kills the stated straight-line algebraic class *at*
  $x^2$ — before the first oracle call — but is not by itself a proof against
  rewinding, adaptive multiple calls, or representation-dependent and
  non-algebraic reductions. Those classes are the subject of the next two
  sections.
]

The failure is dimensional, and it is the germ of everything that follows: a
constant-size challenge exposes a fixed-dimensional algebraic span, while the
$q$-SDH ladder demands $q + 1$ correlated powers.

= The generic-representation boundary

== The Lu–Zhandry separation, audited

The fixed-dimensional-span failure of A001 was turned, by Lu and Zhandry,
into a separation for a substantially broader class @luzhandry2024. Attempt
A002 audited the primary proof bodies; we restate the result in the
repository's terms. Methodologically the result descends from Coron's
meta-reduction technique for signature-scheme optimality bounds @coron2002,
which is ancestry, not itself a $q$-SDH separation.

#keybox(title: "Priority boundary: the specialized proof is already present")[
  #tag("CITED") Lu--Zhandry §1.1 already instantiates the idea on a power
  ladder $(g^w,g^(w x),dots,g^(w x^q))$. Their traced query matrix is
  $(q+1) times (n+1)$, the condition is $q>n$, finite-field roots give the
  candidate exponents, real-group equations select the unique valid one, and
  the resulting simulation has the same input/output behavior as the
  inefficient adversary. The later CAT theorem does not claim this root-list,
  base-row count, or exact-response argument as new. It asks whether the same
  mechanism can be driven from a publicly verified affine quotient when a
  concrete representation introduces initially unexplained labels
  @luzhandry2024.
]

#definition(name: "GR-BB reduction")[
  #tag("CITED") A generic-representation black-box (GR-BB) reduction is
  polynomial-time, fully black-box in a possibly *inefficient* adversary
  whose generic group-operation queries it may observe and answer, and
  representation-independent: it receives concrete bit-string labels and may
  apply arbitrary bit gates to them, but its advantage is defined as the
  infimum over all — possibly inefficient — implementations of the group.
  The formulation permits interactive assumptions and adaptive oracle calls
  @luzhandry2024.
]

#definition(name: "fixed-size and q-type assumptions")[
  #tag("CITED") A *fixed-size* assumption may be interactive and may contain
  non-group auxiliary data, but across the experiment its challenger outputs
  at most $n$ group elements. A *$q$-type* assumption requires that a
  transcript expose at least $q$ linearly independent bounded-degree
  polynomial functions tied to a hidden $x_0$, such that knowing $x_0$ lets
  an efficient algorithm break the assumption with noticeable probability
  @luzhandry2024.
]

#theorem(name: "Lu–Zhandry")[
  #tag("CITED") In a prime-order generic group, if a GR-BB reduction maps
  such a $q$-type assumption to a fixed-size assumption of size $n < q - 1$,
  then a generic polynomial-time algorithm breaks the fixed-size assumption.
  In the generic bilinear extension the same conclusion holds when
  $binom(n+2, 2) < q$ @luzhandry2024.
]

#proof[
  (Audited skeleton; the proof is Lu–Zhandry's.) The meta-reduction selects
  an inefficient perfect $q$-adversary that brute-forces the hidden
  exponents. It traces every reduction-created source element as a known
  linear combination of the $n$ fixed challenge elements, so the exponent
  vectors submitted to the adversary lie in a subspace of dimension at most
  $n + 1$. A Vandermonde rank argument and finite-field root finding leave
  only polynomially many candidates for $x_0$; generic equality tests
  identify the valid ones, so the otherwise inefficient adversary is
  simulated efficiently, and the reduction with its oracle replaced by this
  simulation is a generic attack on the fixed-size assumption. With a
  pairing, recorded exponents may be quadratic in the $n$ input exponents;
  linearizing in all degree-at-most-two monomials gives dimension
  $binom(n+2, 2)$ and the bilinear threshold @luzhandry2024.
]

#corollary(name: [$q$-SDH instantiation])[
  #tag("CITED") $q$-SDH meets the $q$-type definition: its ladder supplies
  the required independent polynomials, and knowledge of $x$ yields a valid
  answer by selecting any $c eq.not -x$ after a consistency check. Hence no
  generic reduction from $q$-SDH to a true fixed-size assumption exists at
  the stated thresholds @luzhandry2024.
]

#remark(name: "why composite order escapes")[
  #tag("CITED") The prime-order proof step fails in unknown-composite-order
  groups: finding the required polynomial roots can be as hard as factoring,
  and independently rerandomizable hidden subgroups supply the "shadow"
  dimensions that the positive Déjà Q reductions exploit — computational
  $q$-SDH and broad polynomial $q$-type classes *do* reduce to constant-size
  subgroup hiding in composite-order pairing groups, with $Theta(q)$ hybrid
  loss in the original framework and logarithmic loss in the follow-up
  @chasemeiklejohn2014 @cmm2016 @luzhandry2024. The positive and negative
  results are consistent; the barrier is specifically prime-order.
]

#tag("CITED") The theorem's tracing argument also covers algebraic reductions
whose outputs carry algebraic explanations, but it does not rule out every
black-box reduction in every formalization: representation-specific
standard-model reductions, and reductions non-black-box in the $q$-adversary,
are outside its stated class @luzhandry2024. Section 3.5 of the paper
likewise leaves open derived groups whose law depends on auxiliary bit
strings, equality branches, or concrete encodings @luzhandry2024. These gaps
are exactly where the remainder of this paper operates.

== Representation-uniform reductions are already generic (A003)

One might hope that a *standard-oracle* reduction — a single machine that may
inspect encodings as bit strings — escapes the GR-BB class. It does not, as
long as its guarantee is uniform over representations.

#definition(name: "UR-FBB reduction")[
  #tag("PROVED") For single-stage prime-order group games $F$ and $Q$, a
  reduction is *universally representation-uniform fully black-box* (UR-FBB)
  if a single PPT oracle machine $R$ (i) treats the $Q$-adversary as an
  oracle, though it may run multiple copies and rewind; (ii) uses the group
  through labeling, group-operation, equality, and optional pairing
  interfaces, and otherwise performs arbitrary bit computation on labels; and
  (iii) satisfies pointwise representation uniformity: for *every* admissible
  implementation $G$ of the group, including possibly inefficient ones, and
  every possibly inefficient adversary $A$, if
  $op("Adv")_(Q^G)(A) >= epsilon$ for non-negligible $epsilon$, then
  $op("Adv")_(F^G)(R^(A,G)) >= delta$ for some non-negligible $delta$
  independent of $G$ and $A$. Conditions (i)–(ii) match the classical
  fully-black-box interface @rtv2004.
]

#theorem(name: "boundary theorem")[
  #tag("PROVED") Every UR-FBB reduction is a GR-BB reduction. Consequently no
  UR-FBB reduction bases prime-order $q$-SDH on a true fixed-size assumption
  of size $n$ when $n < q - 1$, nor, with a generic bilinear map, when
  $binom(n+2, 2) < q$.
]

#proof[
  A GR adversary with non-negligible infimum advantage breaks $Q^G$ for every
  implementation $G$ with a common non-negligible lower bound $epsilon$.
  Applying uniformity pointwise gives one non-negligible $delta$ with
  $ inf_G op("Adv")_(F^G)(R^(A,G)) >= delta . $
  Conditions (i)–(ii) make $R$ a GR oracle circuit, so this is a GR-BB
  reduction — indeed stronger than required, since the source definition may
  assign a reduction per adversary. The thresholds then follow from Theorem
  9 and its $q$-SDH instantiation. For single-stage games the statement
  transfers to the type-safe model, since TS-BB and GR-BB reductions exist if
  and only if one another @luzhandry2024. Label inspection does not
  invalidate the wrapper: for label length $ell > log_2 r + omega(log lambda)$,
  a polynomially bounded interaction guesses a valid unseen label only with
  negligible probability @luzhandry2024.
]

#remark[
  #tag("PROVED") The qualifier *universal* is load-bearing: it includes
  possibly inefficient random sparse implementations. A guarantee promised
  only over efficiently computable or standardized representations need not
  include them and is *not* promoted to GR-BB by this argument. That weaker
  quantifier is precisely the residual case attacked next.
]

= Main results: certified traces and oracle-rank barriers

The remaining gap after §8 is not “all concrete representations” but a
precisely instrumented intermediate class. A reduction for one named
elliptic-curve encoding may branch on encoding bits and invoke native
validation, decompression, hashing, tables, or structured label operations.
Running the same code preserves those branches, but a meta-reduction cannot
silently inspect inlined native arithmetic or infer hidden relations. We
therefore make the missing interface part of the reduction definition.

== Fixed representation and perfect solver

#definition(name: "named representation family")[
  #tag("PROVED") A named prime-order representation family is
  $cal(G)_* = {(G_lambda, r_lambda, g_lambda, "Enc"_lambda)}_lambda$,
  where $G_lambda=⟨g_lambda⟩$ has known prime order $r_lambda$ and validity,
  equality, multiplication, inversion, and known-scalar exponentiation are
  polynomial time. The encoding and every permitted native operation are
  fixed as part of the family. We suppress $lambda$ below.
]

#definition(name: [$q$-SDH solver interface])[
  #tag("PROVED") A solver query is
  $Q=(H,X_1,dots,X_q)$. It is *valid* if $H eq.not 1$ and there exists
  $x in FF_r$ such that $X_j=H^(x^j)$ for all $1<=j<=q$. A valid response is
  $(c,Y)$ with $c eq.not -x$ and $Y=H^((x+c)^(-1))$.
]

#definition(name: "deterministic perfect solver")[
  #tag("PROVED") Let $S_*$ be the possibly inefficient stateless solver that
  brute-forces the unique $x$ for a valid query and returns $bot$ otherwise.
  On a valid query it sets $c_*(x)=0$ when $x eq.not 0$ and $c_*(0)=1$, then
  returns
  $ (c_*(x), H^((x+c_*(x))^(-1))). $
  On a standard $q$-SDH challenge, $S_*$ succeeds with probability one.
]

#definition(name: "security and running-time conventions")[
  #tag("PROVED") The ladder length $q=q(lambda)>=1$ is polynomially bounded.
  A single-stage game $F$ has an acceptance bit and a specified baseline
  $t_F(lambda)$; we write
  $"Adv"_F(A)=abs(Pr[F^A(lambda)=1]-t_F(lambda))$.
  The search success $"Succ"_(q-"SDH")(S)$ is the probability that the
  standard challenger accepts $S$'s response. A *strict-PPT* machine has a
  worst-case polynomial time bound. A *Las Vegas expected-PPT* machine has a
  fixed polynomial bound on expected running time for every input and
  transcript and never returns an incorrect answer. Hardness against
  expected-PPT is stated explicitly when that larger adversary class is used;
  otherwise hardness means strict PPT.
]

== The CAT-FBB model

#definition(name: "certified affine-trace reduction")[
  #tag("PROVED") A *certified affine-trace fully-black-box* (CAT-FBB)
  reduction is a pair $(R,T)$ over $cal(G)_*$ whose joint execution satisfies
  the following properties for every choice of challenger messages, coins,
  solver replies, copies, and rewind schedule.

  *(i) Concrete oracle reduction.* $R$ is strict PPT, may inspect encodings or
  run arbitrary native PPT code, and accesses the solver only by starting,
  calling, pausing, copying, or rewinding oracle instances. Its total number of
  solver-call events is bounded by a fixed polynomial $N_R(lambda)$.

  *(ii) Strong black-box guarantee.* For every possibly inefficient solver
  $S$, non-negligible $"Succ"_(q-"SDH")(S)$ implies non-negligible
  $"Adv"_F(R^S)$. In particular, the quantifier includes the deterministic
  solver $S_*$. A CAT-FBB reduction is called *quantitative* if, additionally,
  there are a polynomial $p$ and negligible function $nu$ such that every $S$
  satisfies
  $
    "Adv"_F(R^S)
      >= "Succ"_(q-"SDH")(S)\/p(lambda)-nu(lambda).
  $

  *(iii) Call-local monitor.* Immediately before $R$ sends
  $Q=(H,X_1,dots,X_q)$ to any solver instance, the meta-reduction invokes the
  PPT monitor $T$ on $lambda$, the named representation, the complete public
  challenger and oracle transcript, $Q$, and a read-only snapshot of the
  current $(R,T)$ state. The monitor returns
  $
    C_tau=(L_1,dots,L_m, iota, A_tau,b_tau),
  $
  of total polynomial length, where the $L_i$ are typed source-group labels
  and $iota:{0,dots,q}-> {1,dots,m}$ is a total index map.

  *(iv) Total verification.* The verifier checks the types and dimensions,
  checks by concrete group equality that $L_(iota(0))=H$ and
  $L_(iota(j))=X_j$ for every $1<=j<=q$, and, writing
  $z_i=log_g L_i$, verifies every row $A_(tau,h)z=b_(tau,h)$ through
  $
    product_(i=1)^m L_i^(A_(tau,h i)) = g^(b_(tau,h)).
  $
  Every monitor output on every execution must pass these checks; otherwise
  $(R,T)$ is not a CAT-FBB pair. Thus monitor failure is not silently mapped
  to a solver response.

  *(v) Rewinding semantics.* The monitor has no external hidden state. A
  rewind restores its state together with $R$'s snapshot, and a copied solver
  instance creates the corresponding copied monitored state. The theorem
  ranges over every accepted monitor output, so randomized alternative
  certificates are allowed.

  The meta-reduction uses no relation absent from $C_tau$ and never assumes
  that the certificate contains every true relation. Omitting a true relation
  can only leave the measured affine dimension larger.
]

#definition(name: "call-prefix CAT dimension")[
  #tag("PROVED") For a verified certificate, define
  $
    d(tau)
    = dim_(FF_r) {z in FF_r^m:A_tau z=b_tau}
    = m-op("rank")_(FF_r)(A_tau).
  $
  The CAT budget is the maximum over actual solver-call prefixes and all
  executions. A relation learned after a call never lowers the dimension of
  that earlier call.
]

#remark[
  #tag("PROVED") CAT-FBB is an instrumented reduction class, not a theorem
  about an arbitrary fixed-representation machine. “Efficiently available”
  means that the monitor actually supplies and passes verification of the
  total index map and relation rows before the corresponding call. This
  condition closes the observability gap left implicit by a semantic rank
  bound; it does not follow merely because the premise $F$ is fixed-size.
]

== Affine quotient and direct root list

#lemma(name: "call-local affine parametrization")[
  #tag("PROVED") Given a verified CAT certificate of dimension $d$,
  polynomial-time Gaussian elimination computes
  $
    z=z^(0)+U theta, quad theta in FF_r^d.
  $
  Hence every listed label $L_i$ has a known coefficient row
  $v_i=(z_i^(0),U_(i,1),dots,U_(i,d)) in FF_r^(d+1)$ satisfying
  $log_g L_i=v_i eta^top$ for the actual but unknown
  $eta=(1,theta)$.
]

#proof[
  Row-reduce the augmented matrix $[A_tau mid b_tau]$. The actual discrete-
  logarithm vector witnesses consistency. Set the free variables to zero for
  a particular solution and once to one for each nullspace basis vector. The
  calculation uses only the supplied field coefficients, not a discrete
  logarithm.
]

#lemma(name: "power-ladder annihilator")[
  #tag("PROVED") Let $tilde(M) in FF_r^((q+1) times (d+1))$ have row zero
  equal to the coefficient row of $H$ and row $j$ equal to that of $X_j$.
  If $d<q$, one can compute a nonzero
  $lambda=(lambda_0,dots,lambda_q) in ker(tilde(M)^top)$ and the nonzero polynomial
  $
    f_lambda(Z)=sum_(j=0)^q lambda_j Z^j.
  $
  Its root set has at most $q$ elements, is enumerable by a Las Vegas
  expected-polynomial-time finite-field algorithm, and contains the hidden
  exponent of every valid query.
]

#proof[
  Since $op("rank")(tilde(M))<=d+1<q+1$, Gaussian elimination gives
  $lambda eq.not 0$ in the left kernel. The monomials
  $1,Z,dots,Z^q$ are linearly independent, so $f_lambda$ is not the zero
  formal polynomial and has at most $q$ roots. This remains true when a toy
  parameter has $q>=r$: polynomial coefficients, not equality as functions on
  $FF_r$, define nonzeroness. Standard randomized finite-field
  factorization enumerates those roots in expected time polynomial in $q$ and
  $log r$ @berlekamp1970 @rabin1980 @cantorzassen1981; this is the same
  polynomial/subspace mechanism abstracted by Lu–Zhandry Lemma 5.1
  @luzhandry2024.

  For a valid query write $H=g^w$, where $w eq.not 0$. Evaluating the known
  coefficient rows at the actual $eta$ gives
  $
    tilde(M) eta^top
      = w (1,x,x^2,dots,x^q)^top.
  $
  Therefore $(1,x,dots,x^q)^top in op("col")(tilde(M))$ and
  $f_lambda(x)=lambda^top(1,x,dots,x^q)^top=0$.
  A fixed generator is the case $w=1$; an arbitrary nonidentity base is the
  case $w eq.not 0$, so the argument covers both interfaces.
]

#remark[
  #tag("CITED") The row for $H$ supplies the constant monomial and changes the
  specialized condition from $d+1<q$ to $d+1<q+1$, equivalently $d<q$.
  Lu--Zhandry's §1.1 technical overview already makes this specialized count:
  its query matrix has $(q+1)$ rows and $(n+1)$ columns and assumes $q>n$.
  Their formal Theorem 5.2 retains the stricter $n<q-1$ threshold for the
  broader interactive $q$-type class. The contribution here is therefore the
  verified CAT quotient formulation, not the base-row count @luzhandry2024.
]

#lemma(name: "strict root-enumeration compiler")[
  #tag("PROVED") Let $P(q,log r)$ be a published polynomial upper bound on
  the expected running time of a Las Vegas finite-field factorization
  algorithm. One trial capped after $2P(q,log r)$ steps succeeds with
  probability at least $1/2$. A returned complete factorization can be checked
  deterministically in polynomial time by multiplication and finite-field
  irreducibility tests. Repeating fresh capped trials $lambda$ times therefore
  gives a strict-PPT root enumerator that either returns the complete root set
  or a distinguished failure symbol, with failure probability at most
  $2^(-lambda)$.
]

#proof[
  Markov's inequality bounds the probability that one Las Vegas trial exceeds
  twice its expected-time upper bound by $1/2$. Verification prevents an
  incomplete or incorrect factorization from being accepted. Independence of
  the fresh trials gives $2^(-lambda)$ failure, while $q$ and $log r$ are
  polynomially bounded and the number of trials is $lambda$.
]

#lemma(name: "perfect-solver simulation")[
  #tag("PROVED") At every CAT call with $d<q$, a Las Vegas expected-PPT
  algorithm implements the deterministic perfect solver $S_*$ exactly.
  A strict-PPT implementation has negligible failure probability.
]

#proof[
  Reject if $H=1$. Compute the roots of $f_lambda$ and, for every candidate
  $a$, check in the real group whether
  $X_j=H^(a^j)$ for all $1<=j<=q$. The preceding lemma places every valid
  hidden exponent in the list. At most one candidate passes, because
  $X_1=H^a$ and every nonidentity element generates a prime-order group. If
  the query is malformed, none can pass: a passing candidate would itself
  witness validity. If none passes, return $bot$; otherwise apply the same
  deterministic $c_*(a)$
  rule and response formula as $S_*$. The final output depends only on the
  solver query, not on which valid certificate exposed the candidate. Thus
  repeated calls, alternative presentations, and rewinding all receive the
  response of the same stateless solver. In the strict version, use the
  preceding compiler and return $bot$ on its distinguished failure symbol.
  Couple this run with the Las Vegas run using the same coins. They differ only
  on a factorization failure, of probability at most $2^(-lambda)$ per call.
  The bound $N_R(lambda)$ and a union bound make their full execution views
  differ with probability at most $N_R(lambda)2^(-lambda)$, which is
  negligible.
]

#tag("CITED") Lu--Zhandry's §1.1 already gives the specialized $q$-SDH
root-list, group-check, and same-input/output simulation. In the formal general
$q$-type proof, Lemma 5.1 is the polynomial-curve/subspace lemma, Lemma 5.3
bounds the candidate set, Lemma 5.4 proves efficiency, and Lemma 5.5 together
with Experiments 0--1, Lemmas 5.6--5.8, and Claim 5.9 transfers the transcript
and success probability @luzhandry2024. The statements above rederive the
specialized mechanism from a verified affine quotient; they do not claim the
mechanism itself as new.

== CAT-FBB separation

#theorem(name: "certified affine-trace separation")[
  #tag("PROVED") Let $(R,T)$ be a CAT-FBB reduction from any single-stage game
  $F^(cal(G)_*)$ to $q$-SDH. If every solver-call prefix and every accepted
  alternative certificate satisfies
  $
    d(tau)<=kappa<q,
  $
  then there is an expected-PPT adversary against $F^(cal(G)_*)$ whose
  output distribution equals that of $R^(S_*)$ and hence has non-negligible
  advantage. There is also a strict-PPT adversary whose output distribution
  has negligible statistical distance from that of $R^(S_*)$ and whose
  advantage remains non-negligible. If $(R,T)$ is quantitative, both
  advantages are at least $1\/p(lambda)-nu(lambda)-"negl"(lambda)$, with the
  last term zero for the expected-PPT machine. Thus no hard fixed-size premise
  -- or indeed any hard game -- admits such a low-dimensional CAT-FBB pair.
]

#proof[
  The meta-reduction runs $R$ against the real fixed-assumption challenger
  using the same concrete encodings and native code. Before each solver call,
  it invokes $T$ on the specified snapshot, verifies the total index map and
  every displayed group identity, and computes the affine parametrization. The
  threshold gives
  $d+1<=kappa+1<q+1$, so the simulator lemma answers the call in expected
  polynomial time.

  Fix all coins and challenger messages. Every simulated solver response is
  exactly the response of the single deterministic solver $S_*$, including on
  malformed queries. Therefore the entire execution view is identical to
  $R^(S_*)$, not merely indistinguishable from it. The CAT-FBB quantifier
  requires $R$ to succeed for the successful possibly inefficient solver
  $S_*$, so the resulting expected-PPT machine has non-negligible advantage
  against $F^(cal(G)_*)$. If the guarantee is quantitative, then
  $"Succ"_(q-"SDH")(S_*)=1$ gives $1\/p(lambda)-nu(lambda)$. The strict-PPT
  variant uses the compiled root enumerator. Its full view has statistical
  distance at most $N_R(lambda)2^(-lambda)$ from $R^(S_*)$; because the game
  output is a bit, its acceptance probability and advantage change by at most
  the same negligible quantity.
]

#fig("/figures/P2.2/metareduction.svg", width: 94%, caption: [
  The CAT-FBB meta-reduction (A009); a proof schematic, not measured data.
  The monitor supplies a verified call-local quotient. A nonzero left-kernel
  vector of the $(q+1) times (d+1)$ query matrix yields the root polynomial,
  and
  real-group checks implement the same deterministic perfect solver in
  expected polynomial time whenever $d<q$; strict PPT incurs only
  negligible factorization failure.
]) <fig:meta>

== Exact relation to GR, AGM, AGMOS, and freshness

#tag("CITED") Column-space compression itself is not new. Lu–Zhandry's
generic proof traces each query into a known $(n+1)$-coordinate dictionary,
and §1.4 explicitly covers AGM reductions because their outputs carry linear
explanations from prior inputs @luzhandry2024 @fkl2018. CAT-FBB recovers these
cases; it does not supersede them. The closest established model for CAT's raw
labels is AGM with oblivious sampling (AGMOS), which gives the adversary raw
oracle samples and requires later algebraic outputs to be represented relative
to the original inputs and those samples @lps2023.

#figure(
  table(
    columns: (0.72fr, 0.88fr, 1.45fr),
    align: (left, left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Model*], [*Representation access*], [*Trace evidence*]),
    table.hline(stroke: 0.5pt),
    [#tag("CITED") GR/TS],
      [Representation-independent group interfaces],
      [Implicit generic dictionary; published separation @luzhandry2024.],
    [#tag("CITED") AGM],
      [Concrete group access],
      [Every produced output explained linearly from prior inputs; already
       covered @fkl2018 @luzhandry2024.],
    [#tag("CITED") RO-AGM],
      [Concrete access and a group-valued random oracle],
      [Random-oracle answers are additional input bases; outputs are explained
       relative to inputs and those answers @fkl2018 @lps2023.],
    [#tag("CITED") AGMOS],
      [Concrete access and an oblivious-sampling oracle],
      [Raw samples are allowed, but later outputs carry extractor-provided
       representations relative to inputs and samples @lps2023.],
    [#tag("PROVED") $s$-fresh (A006)],
      [One named representation],
      [At most $s$ unexplained labels; each is charged as a free coordinate.],
    [#tag("PROVED") CAT-FBB],
      [One named representation],
      [Raw labels allowed; a public, equality-checked affine quotient is
       supplied before each solver call.],
    [#tag("PROVED") Unrestricted fixed representation],
      [One named representation],
      [No monitor or complete trace; remains outside every result here.],
    table.hline(stroke: 0.7pt),
  ),
  caption: [Model comparison. CAT-FBB's separate scope is call-local
  certification and quotienting for native labels, not a new generic
  column-space lemma or an established extension of AGMOS.],
) <tab:models>

#tag("CITED") The distinction from knowledge-of-exponent semantics is also
material. AGM and AGMOS formulate algebraic knowledge through an extractor or
an output representation. CAT asserts neither that the reduction *knows* every
raw logarithm nor that every raw label has an explanation. It accepts only
public group equations supplied at the call and quotients by those equations.
This may be sharper than treating every oblivious sample as permanently free,
but no strict inclusion between CAT and AGMOS is claimed here @fkl2018
@lps2023. Establishing such an inclusion, or a natural representation in which
late verifiable relations yield scope not already captured by the established
models, remains an open model-comparison problem.

== Oracle-rank barrier in RO-AGM and AGMOS

#tag("CITED") The established models already provide the evidence needed for a
stronger comparison theorem. In RO-AGM, group-valued random-oracle answers are
additional algebraic inputs; in AGMOS, the extractor represents every later
output relative to the original inputs and all earlier oblivious-sampling
answers @fkl2018 @lps2023. AGMOS-style explanations and $q$-SDH also coexist
in positive KZG analyses, so the combined setting is operational rather than
artificial @ffr2024.

#definition(name: "normalized oracle coefficient rank")[
  #tag("PROVED") Let a single-stage game give a call-algebraic reduction at
  most $n$ non-base source elements. At a solver-call prefix $tau$, let
  $B_1,dots,B_(n_tau)$ be those seen so far and let
  $Q_1,dots,Q_(s_tau)$ be all earlier group-valued RO or AGMOS answers in the
  source group. Normalize the algebraic explanations of
  $H,X_1,dots,X_q$ to
  $
    cal(B)_tau=(g,B_1,dots,B_(n_tau),Q_1,dots,Q_(s_tau)).
  $
  Write the resulting matrix as
  $
    C_tau=[C_(tau,I) mid C_(tau,Q)]
      in FF_r^((q+1) times (1+n_tau+s_tau)),
  $
  where the first block refers to $g,B_1,dots,B_(n_tau)$. Define
  $
    h_tau=op("rank") C_tau,
    quad
    sigma_tau=op("rank") C_(tau,Q).
  $
  We call $sigma_tau$ the *oracle coefficient rank*. In an extractor
  formulation, $epsilon_"ext"$ bounds the joint probability that any
  explanation used in the polynomially bounded execution is incorrect.
  Every explanation is checked by concrete group equality before use.
]

#lemma(name: "solver-answer substitution")[
  #tag("PROVED") Earlier replies of the deterministic perfect solver create no
  permanent coordinate in the normalized basis. Suppose a valid call returns
  $(c,Y)$, the simulator recovers $x$, and
  $
    Y=H^a, quad a=(x+c)^(-1).
  $
  If $h$ is the current explanation row of $H$, then $a h$ is an explanation
  of $Y$. Substituting that row eliminates every later column for $Y$.
]

#proof[
  The scalar $a$ is known after candidate verification, and the identity
  $Y=H^a$ is exactly the response of the selected stateless solver.
  Substitution preserves every represented group element. New game or sample
  inputs append zero coordinates to the stored row. A malformed call returns
  $bot$ and introduces no group element. Copies and rewinds restore the
  explanation list with the corresponding transcript. Iterating this argument
  removes all prior solver-reply columns.
]

#lemma(name: "call-local rank budget")[
  #tag("PROVED") Every normalized call satisfies
  $
    h_tau <= n_tau+1+sigma_tau.
  $
]

#proof[
  Rank subadditivity for a horizontal concatenation gives
  $op("rank")[C_(tau,I) mid C_(tau,Q)]
    <=op("rank")C_(tau,I)+op("rank")C_(tau,Q)$.
  The initial block has only $n_tau+1$ columns, including the generator.
]

#theorem(name: "oracle-rank separation")[
  #tag("PROVED") Let $R$ be a call-algebraic fully black-box RO-AGM or AGMOS
  reduction basing $q$-SDH on a single-stage game $F$. Its guarantee quantifies
  over the possibly inefficient deterministic perfect solver $S_*$. If every
  solver-call prefix in every execution with $S_*$ satisfies
  $
    n_tau+sigma_tau<q,
  $
  then $R$ yields a Las Vegas expected-PPT attack on $F$. Under the
  quantitative guarantee
  $
    "Adv"_F(R^S)>="Succ"_(q-"SDH")(S)\/p-nu,
  $
  the attack has advantage at least
  $
    1\/p-nu-epsilon_"ext".
  $
  A strict-PPT attack loses only the additional negligible root-compiler
  distance.
] <thm:oracle-rank>

#proof[
  The rank budget gives $h_tau<=q$ at every call, so the $(q+1)$ query rows
  have a nonzero left kernel. Apply the power-ladder annihilator and
  perfect-solver simulation lemmas, then record every successful reply through
  solver-answer substitution. Induction over the joint transcript makes all
  replies identical to those of $S_*$ on the good extractor event. Since
  $"Succ"_(q-"SDH")(S_*)=1$, the fully black-box guarantee gives the claimed
  attack. Coupling loses at most the joint extractor failure probability; the
  strict compiler adds its negligible statistical distance.
]

#corollary(name: "linear algebraic debt")[
  #tag("PROVED") Assume $q>n$, and suppose every expected-PPT attack on $F$ has
  advantage at most $mu_F$. In the execution of any quantitative reduction
  from the preceding theorem with $S_*$, let
  $
    delta=Pr[exists tau: sigma_tau>=q-n].
  $
  Then
  $
    delta>=1\/p-nu-epsilon_"ext"-mu_F.
  $
  For strict-PPT hardness, subtract the negligible root-compiler distance as
  well. In particular, a nonnegligible promised advantage forces one call to
  carry $q-n$ independent oracle coefficient directions with nonnegligible
  probability. For a true fixed-size premise, this is $Omega(q)$ call-local
  algebraic debt.
]

#proof[
  Run the simulation above and abort exactly when the efficiently detectable
  high-rank event first occurs. Outside that event every call is simulatable,
  so the truncated and real executions differ by statistical distance at most
  $delta+epsilon_"ext"$. Its advantage is therefore at least
  $1\/p-nu-delta-epsilon_"ext"$. The hardness bound $mu_F$ rearranges to the
  displayed inequality.
]

#remark(name: "sharpness of the rank threshold")[
  #tag("PROVED") The threshold cannot be improved by an argument seeing only
  the coefficient matrix. Split $I_(q+1)$ into $n+1$ initial columns and
  $q-n$ oracle columns. The complete matrix has rank $q+1$, the oracle block
  has rank $q-n$, and the left kernel is zero. For every $w eq.not 0$ and
  $x$, the basis-log vector $w(1,x,dots,x^q)$ makes the hypothetical query
  valid. This witness is not a positive reduction and need not arise from an
  admissible sample distribution; high rank is necessary, not sufficient.
]

== Rank or rarity for coefficient-oblivious samples

#definition(name: "power-ladder moment set")[
  #tag("PROVED") In logarithm coordinates, the valid nonidentity-base queries
  are
  $
    cal(M)_q
      ={w(1,x,dots,x^q): w in FF_r^*, x in FF_r}.
  $
  This parametrization is injective: the first coordinate recovers $w$ and the
  second-to-first ratio recovers $x$. Hence
  $abs(cal(M)_q)=r(r-1)$.
]

#theorem(name: "rank-or-rarity")[
  #tag("PROVED") Let $Q$ be uniform in $FF_r^s$. Fix
  $u in FF_r^(q+1)$ and $D in FF_r^((q+1) times s)$ independently of $Q$,
  and let $sigma=op("rank")D$. Then
  $
    Pr[u+D Q in cal(M)_q]
      <=min(1, r(r-1)\/r^sigma).
  $
] <thm:rank-rarity>

#proof[
  The linear image of uniform $Q$ is uniform on $op("im")D$, because every
  image point has the same number of preimages. Thus $u+D Q$ is uniform on an
  affine space of $r^sigma$ points. Its intersection with $cal(M)_q$ contains
  at most $r(r-1)$ points. Divide by $r^sigma$ and cap at one.
]

#corollary(name: "full-rank first-call rarity")[
  #tag("PROVED") Condition on the at most $n$ fixed-game logarithms. At a call
  satisfying the preceding theorem's independence premise, full query
  rank $q+1$ forces $sigma>=q-n$ by the rank budget, and therefore
  $
    Pr["valid call"]<=min(1,(r-1)\/r^(q-n-1)).
  $
  For $q>=n+3$, this probability is less than $1\/r$.
]

#remark(name: "where the adaptive extension stops")[
  #tag("CITED") AGMOS TOFR prevents a nonzero linear relation in the vector
  formed by $1$, the two source-group oracle-log vectors, and their cross
  tensor. FPR instead handles a nonzero bounded-degree polynomial vanishing at
  fixed input trapdoors @lps2023.

  #tag("PROVED") Neither notion can be inserted mechanically here. A
  source-group ladder first imposes same-source relations such as
  $Y_0 Y_2-Y_1^2=0$, and later coordinates give higher degrees. Standard
  type-3 TOFR exposes cross-source tensors, not all same-source powers.
  Moreover, after a valid low-rank call, solver-answer substitution introduces
  $(x+c)^(-1)$, where the recovered $x$ can depend on prior sample logarithms.
  A later normalized matrix therefore need not be independent of those
  logarithms. The theorem applies to a coefficient-oblivious first call, or to
  a later call whose independence is separately proved; adaptive solver
  feedback is the exact remaining obstruction.
]

#corollary(name: "bounded freshness, recovered")[
  #tag("PROVED") If the fixed challenge contributes at most $n$ source
  coordinates and an execution introduces at most $s$ unexplained source
  labels, use those labels as a free basis and certify every recorded group
  operation. Then $d(tau)<=n+s$. The specialized CAT proof applies when
  $n+s<q$; A006's earlier imported bound was the stricter $n+s<q-1$.
]

#corollary(name: "late-relation sharpening")[
  #tag("PROVED") CAT can be strictly sharper than an execution-wise freshness
  count when native labels first appear unexplained but a verified relation
  among them becomes available before the solver call. Freshness has already
  charged every first appearance; CAT quotients by the call-local row rank.
  A relation arriving after the call gives no improvement.
]

#corollary(name: "structured derivation DAG")[
  #tag("PROVED") If the challenge contributes $n$ source coordinates, the
  native interface contributes $k$ raw seeds, and every other query label has
  a certified affine derivation from earlier labels by the call prefix, then
  $d(tau)<=n+k$ independently of the total number of derived labels.
]

#remark(name: "a natural monitored operation class")[
  #tag("PROVED") The preceding corollary is implementable without discrete
  logarithms for a branch-resolved affine native API. After native bit tests
  choose a branch, the API either marks an output as a new raw seed or records
  a known-scalar equation
  $
    Y=g^c product_i L_i^(a_i),
  $
  which the monitor verifies in the group. Serialization/decompression and
  coordinate normalization record equality; fixed public tables record the
  selected basis element; multi-scalar multiplication records its scalars;
  and a subgroup endomorphism with known eigenvalue records that scalar.
  Hash-to-group outputs or opaque native samplers remain raw seeds. Thus CAT
  can instrument ordinary affine group APIs, while its exclusion of opaque or
  nonlinear native structure is operational rather than semantic. This
  example establishes usability of the monitor interface, not novelty over
  AGM, RO-AGM, or AGMOS.
]

== Structured and bilinear consequences

#tag("CITED") A successful structured-GGM factorization
$ell=pi_(i_1) star.op dots star.op pi_(i_t)$ supplies an exponent vector and
therefore a linear relation among factor-base logarithms @cghw2026.
#tag("PROVED") The model does not expose a factorization for every label:
Theorem 4.2 includes a separate factoring procedure and cost. CAT therefore
applies only to star derivations or factorizations actually available before
the solver call. Density alone remains insufficient.

#proposition(name: "typed bilinear trace lemma")[
  #tag("PROVED") Suppose all source-label logarithms used at a call are affine
  functions of $kappa$ parameters. After substitution, every pairing-derived
  target logarithm lies in the degree-at-most-two monomial space of dimension
  $binom(kappa+2,2)$. If every other target query label is certified in this
  lift or is one of $tau$ raw target coordinates, then the target call matrix
  has at most
  $ binom(kappa+2,2)+tau $
  columns.
]

#proof[
  Products of two affine forms have total degree at most two. Linearize the
  constant, linear, and quadratic monomials in the $kappa$ parameters and
  append one basis vector for each raw target coordinate. Group operations in
  the target preserve their linear span.
]

#remark[
  #tag("PROVED") This proposition is a trace-dimension lemma, not by itself a
  separation for every target-valued game. Such a theorem additionally needs
  the game's explicit breaking algorithm and the Lu–Zhandry $q$-type
  interface. For source-valued $q$-SDH, pairing outputs do not return to the
  source, so the linear CAT theorem remains sufficient absent an unrecorded
  target-to-source conversion.
]

#tag("PROVED") Nonlinear source relations such as
$z_"out"=z_"in"^2$ are outside CAT's affine certificate. They must be left as
raw degrees of freedom or handled in a separately formalized bounded-degree
trace. Unverifiable relations are ignored.

#fig("/figures/P2.2/freshness.svg", width: 100%, caption: [
  Parameter regions of the CAT theorem and typed bilinear trace lemma; direct
  plots of the inequalities, not measured data. Left:
  $n+rho<q$, where $rho$ is the native call-prefix affine dimension.
  Right: the minimal ladder length for source-valued CAT versus the
  degree-two target trace with $tau=0$.
]) <fig:region>

#tag("EMPIRICAL", detail: "exact finite-field audit, 2026-07-26") Twenty-three
tests over toy prime fields validate the affine quotient, direct root list,
solver-response normalization, oracle-rank threshold, and incidence law. In
the recorded $FF_101$ fixture, 24 derived labels do not
increase the five-dimensional trace; a late raw label raises the prefix
maximum to six; a later relation lowers only the current dimension; and a
collision lowers it again. Separately, an eight-row, three-column
$(H,X_1,dots,X_7)$ matrix yields a nonzero annihilator that kills every column
and contains the hidden exponent in a root list of size at most seven. An
exhaustive comparison over all queries for $r in {2,3,5,7}$ and $1<=q<=3$
matches the CAT toy simulator with the brute-force $S_*$, including malformed
queries. Separate tests cover arbitrary nonidentity bases, alternative
certificates, repeated calls, and composite-modulus rejection. These
computations validate the exact algebra and response semantics, not the
hardness premise or novelty. The A010 suite additionally enumerates 36,928
binary coefficient matrices with redundant oracle columns. The A011 suite
checks the full-space equality case, the high-validity rank-one moment line,
and all 20,195 three-row/two-sample affine images over $FF_2$ and $FF_3$.

= Dead ends and their exact failure points

Three attempted extensions failed. Each post-mortem narrows the open
residual class, so we record them as results, not anecdotes.

== Random relabeling cannot settle a fixed representation (A004)

#proposition(name: "the representation quantifier")[
  #tag("PROVED") A reduction guaranteed only for one family $G_*$ has
  quantifier form
  $ exists G_* thick exists R_* thick forall A_* : quad
    "Break"_(Q^(G_*))(A_*) ==> "Break"_(F^(G_*))(R_*^(A_*)) . $
  The random-relabeling simulation needs this implication for a freshly
  sampled random sparse implementation $G_L$, which the premise does not
  entail — and cannot be made to entail. Given any $R_*$ working for a
  publicly specified $G_*$, modify it to check the canonical encoding of the
  public generator (or a public representation identifier), abort on
  mismatch, and otherwise run $R_*$: the modified machine behaves identically
  on $G_*$ and can fail on every random relabeling. Abstract group
  isomorphism does not transfer the behavior of a machine that reads
  encodings.
]

#proposition(name: "the trace invariant fails syntactically")[
  #tag("PROVED") Independently, concrete encodings break the
  fixed-dimensional trace at the syntax level: native validation,
  decompression, or hash-to-curve code may produce a valid point without an
  observed group-operation query, so the simulator receives no algebraic
  explanation of that point in the span of the fixed-size challenge.
]

#tag("CITED") The published structural discussion likewise leaves open
derived group laws using auxiliary strings, equality branches, or concrete
representations; the classification covers natural affine algebraic
constructions only @luzhandry2024. #tag("HEURISTIC") Fresh
representation-derived points do not visibly generate the correlated ladder
$g^x, dots, g^(x^q)$, so this trace failure is not positive evidence that a
useful reduction exists; it only prevents the relabeling route from
certifying impossibility. A006 repaired this partially by charging every
unexplained point. A009 replaces that informal accounting by CAT-FBB: the
monitor exposes a call-local label map and group-verifiable affine system,
and the theorem charges only the remaining affine dimension.

== Efficient sparse encodings cannot replace random injections (A005)

Could the GR wrapper's information-theoretic random injection be replaced by
an *efficiently computable* sparse encoding, extending the separation to
reductions promised over all efficient representations? No:

#theorem(name: "finite-seed counting obstruction")[
  #tag("PROVED") Let an efficient encoding family use an $m(lambda)$-bit
  seed, $m$ polynomial, to choose injections from an $r$-element group into
  an $N$-element label space, $N >= r$. A possibly inefficient adversary
  distinguishes the family from a uniform random injection with advantage at
  least $1 - 2^m \/ (N)_r$, where $(N)_r = N(N-1) dots.c (N-r+1)$ — an
  overwhelming bound, since $log (N)_r >= log(r!) = Omega(r log r)$ while $m$
  is polynomial and $r$ is exponential in $lambda$.
]

#proof[
  The family's support contains at most $2^m$ injective tables; the uniform
  distribution has support $(N)_r$. The distinguisher queries the encoding on
  all $r$ inputs, reconstructs the full table, enumerates all $2^m$ seeds,
  and accepts exactly when the table belongs to the family: it accepts a
  family member with probability one and a random injection with probability
  at most $2^m \/ (N)_r$.
]

#tag("PROVED") Neither proposed weakening survives. A $t$-wise independent
encoding matches only a bounded-query view, and the fully-black-box
adversary quantifier supplies no query bound — the distinguisher above uses
$r > t$ queries. A PRP protects only computationally bounded distinguishers,
so it buys a computational premise, not the needed information-theoretic
wrapper. #tag("CITED") This boundary accords with Zhandry's generic-query
convention, in which bit computation is unbounded and no efficient keyed
permutation internal to the type-safe model is a secure PRP @zhandry2022, and
with the later sparse-GGM separations for admissibly encoded, dense,
elliptic-curve, and bilinear settings @wang2025.

#tag("PROVED") A second, independent obstruction: breaking a static
assumption in an artificial efficient encoding would refute hardness only
*for that encoding*. If the assumption is asserted for a named curve family
$G_*$, an attack on a different artificial family does not contradict its
premise. #tag("PROVED") What does transfer is the query-bounded version: if
the reduction class quantifies only over adversaries making at most $t$
encoding or group queries, a $t$-wise or lazy-table simulation becomes
plausible — a strictly narrower class that must state its query bound
explicitly.

== Density does not bound rank; certified relations can (A007–A009)

The structured generic-group model gives algorithms free access to a partial
label operation $star.op$ agreeing with the hidden group law, and charges
only generic group-oracle queries. #tag("CITED") For a prime-order-$r$ group
whose constrained-label fraction is $delta$, its hard labeling distribution
bounds $T$-query discrete-log advantage by
$ delta(3T+2) + (3T+1)^2\/r + 1\/r $
@cghw2026. Could density $delta$ alone bound the prefix affine trace?

#proposition(name: "density is not a label count")[
  #tag("PROVED") The $delta T$ term bounds a *random-hybrid probability* —
  the chance a random challenge interaction touches the structured region —
  whereas the trace dimension concerns labels *adaptively selected* along an
  actual execution and the rank of their available relations. A publicly
  recognizable structured subset of size $delta r >= q$ lets a reduction
  deliberately address $q$ distinct relation-independent labels even when
  $delta$ is negligible. The query parameter $T$ cannot substitute either:
  $star.op$ evaluations and all other label computation are free in the
  model's cost measure, so $T$ does not bound the labels enumerated, parsed,
  or produced through $star.op$ and then used as group elements.
]

#tag("PROVED") Instantiating the model's hard labeling distribution instead
repeats A004's quantifier error: the theorem is existential in a labeling
distribution, and a reduction promised for one named labeling need not
retain its guarantee there @cghw2026.

#tag("PROVED") CAT-FBB supplies the positive statement that A007 lacked. If
each $star.op$ output is included in the call-local index map and its affine
exponent relation is exposed and passes the group-identity check, arbitrarily
many such outputs add no dimension beyond the raw structured seeds.
#tag("CITED") In the structured GGM, exponent vectors are guaranteed only
for labels that the supplied procedure successfully factors over its factor
base @cghw2026. Consequently, the factor-base corollary applies
*conditionally on successful factorization of every call-relevant label*;
density alone supplies no such certificate. Density and certified affine
dimension are therefore distinct resources.

= Scope classification and scheme evidence

#ref(<tab:scope>) is the final classification: which reduction classes are
ruled out, by what, and what survives.

#figure(
  table(
    columns: (1fr, 1fr),
    align: (left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Reduction class*], [*Result*]),
    table.hline(stroke: 0.5pt),
    [#tag("CITED") TS-BB / GR-BB, fully black-box in possibly inefficient
     adversaries],
      [Ruled out at the published single-group ($n < q-1$) and bilinear
       ($binom(n+2, 2) < q$) thresholds @luzhandry2024.],
    [#tag("CITED") Ordinary AGM reduction with explanations],
      [The same tracing separation applies @luzhandry2024.],
    [#tag("PROVED") RO-AGM/AGMOS fully black-box reduction; at most $n$
     non-base fixed-game source elements],
      [One solver call must have oracle coefficient rank at least $q-n$
       with nonnegligible probability (A010).],
    [#tag("PROVED") Coefficient-oblivious uniform sampling],
      [A rank-$sigma$ call is valid with probability at most
       $min(1,r(r-1)/r^sigma)$; full-rank first calls are negligible for
       $q>=n+3$ (A011).],
    [#tag("PROVED") UR-FBB standard-oracle reduction, universal over
     representations],
      [Implies GR-BB (Theorem 13, A003); ruled out at the same thresholds.],
    [#tag("PROVED") CAT-FBB pair $(R,T)$ over one named concrete
     representation, call-prefix affine dimension at most $kappa$],
      [Verified-quotient specialization of the perfect-solver simulation at
       $kappa < q$ (A009): exact in expected polynomial time, or strict PPT at
       negligible statistical distance. This
       includes bounded raw-label and certified affine derivation-DAG
       corollaries.],
    [#tag("CONJECTURE", detail: "remaining boundary") Adaptive high-rank
     oracle calls with solver feedback;
     arbitrary fixed-representation code without a CAT monitor; or useful
     nonlinear relations],
      [A010 forces high rank and A011 handles coefficient-independent calls,
       but the remaining classes are open.],
    [#tag("CITED") Non-black-box use of the adversary's code],
      [Outside the fully-black-box taxonomy and outside every theorem here
       @rtv2004 @luzhandry2024.],
    table.hline(stroke: 0.7pt),
  ),
  caption: [Final scope classification. The oracle-rank and rank-or-rarity
  rows are the established-model contributions; CAT-FBB is the complementary
  monitored fixed-representation theorem.],
) <tab:scope>

Scheme-level evidence reinforces the same picture from the outside:
#ref(<tab:schemes>) summarizes the positive results and why none crosses the
prime-order barrier.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    table.hline(stroke: 0.7pt),
    table.header([*Setting*], [*What is established*], [*Why it does not
      close P2.2*]),
    table.hline(stroke: 0.5pt),
    [#tag("CITED") Déjà Q, 2014],
      [Computational $q$-SDH and broad polynomial $q$-type classes reduce to
       constant-size subgroup hiding in composite-order pairings; the
       $q$-SDH proof uses $q + 2$ shadow copies with $Theta(q)$ hybrid loss
       @chasemeiklejohn2014.],
      [Not prime-order; asymmetric, computational-source only.],
    [#tag("CITED") Déjà Q follow-up, 2016],
      [Broader classes, symmetric and asymmetric composite order,
       logarithmic tightness loss @cmm2016.],
      [Still does not cross the prime-order barrier.],
    [#tag("CITED") Boneh–Boyen signatures],
      [Standard-model proof under $q$-SDH with $q$ the signing-query bound,
       roughly factor-two advantage loss @bb2008.],
      [A use of $q$-SDH, not a reduction of it.],
    [#tag("CITED") Dual-form exponent inversion],
      [Modified Boneh–Boyen-like signatures and Gentry-IBE variants proved
       under SXDH @yuen2024.],
      [Altered dual-form schemes — not the original assumption or scheme.],
    [#tag("CITED") BBS/BBS+ concrete security, 2025],
      [After $q$ signatures, attacks recover the key at $Theta(q)$-DL cost;
       scheme security *implies* $Theta(q)$-SDH @cat2025.],
      [A reverse, scheme-to-$q$-SDH comparison; reinforces usage-dependent
       security.],
    [#tag("CITED") BBS tightness, 2026],
      [Tight $q$-SDH proof when each message is signed once; with repeats, no
       tight algebraic reduction to the considered $q$-SDH variants
       @caht2026.],
      [Tightens a $q$-type proof; neither removes $q$ nor adds a static
       basis.],
    table.hline(stroke: 0.7pt),
  ),
  caption: [Positive results and scheme taxonomy (NOTES §6). Current
  BBS-family results retain $q$-dependent premises in both directions.],
) <tab:schemes>

#keybox(title: "Novelty evidence, not a priority claim")[
  #tag("EMPIRICAL", detail: "bounded primary-source search, 2026-07-26")
  The search located Lu--Zhandry's specialized $(q+1) times (n+1)$ query
  matrix, root list, group verification, and same-behavior simulation; the AGM
  coverage of that separation; AGMOS and RO-AGM as prior models for raw or
  group-hash labels; a positive AGMOS-style $q$-SDH application; and the
  structured-GGM factor-base machinery @luzhandry2024 @fkl2018 @lps2023
  @ffr2024 @cghw2026. None of those mechanisms is claimed as new. The search
  did not locate the combination proved here: substitution of adaptive
  perfect-solver replies, the sharp call-local $q-n$ oracle-rank lower bound,
  its quantitative high-rank event inequality, or the rank-or-rarity
  incidence law. This negative search is evidence for a candidate
  contribution, not priority. The result does not establish a strict model
  extension, close adaptive solver feedback, or rule out unmonitored
  representation-specific reductions.
]

= Open problems

The residual gap is logged as P2.2/Q003 and has five sharply separated
branches.

#tag("PROVED") *Branch 1 - adaptive solver feedback.* A010 forces one
RO-AGM/AGMOS call to reach oracle rank $q-n$, and A011 makes a
coefficient-oblivious full-rank call rare. After a valid low-rank call,
however, substitution introduces $(x+c)^(-1)$, which may depend on prior
sample logs. Closure requires a solver-feedback-stable incidence invariant, a
same-source bounded-degree oracle-relation theorem, or a positive high-rank
construction. Standard type-3 TOFR does not mechanically provide this.

#tag("PROVED") *Branch 2 - no certificate interface.* A fixed-representation
reduction may compute call-relevant labels without exposing their affine
relations through a CAT monitor. A009 deliberately does not cover this
class. Closure requires a representation-specific extraction theorem, a
broader observable interface, or a positive construction.

#tag("PROVED") *Branch 3 - threshold-crossing affine dimension.* No result
here rules out a CAT-FBB pair with an actual solver-call prefix satisfying
$d(tau)>=q$. Closure requires an upper bound for a precisely named class or
a positive constant-size reduction that crosses the threshold.

#tag("PROVED") *Branch 4 - nonlinear native structure.* A
concrete encoding may expose useful relations that are nonlinear in source
logarithms. The typed degree-two lemma only bounds a monomial space; it is not
a full solver-simulation theorem. Closure requires a bounded-degree
certificate and root-recovery theorem or a construction exploiting such
structure.

#tag("PROVED") *Branch 5 - code access.* A reduction that reads the code of
the $q$-SDH adversary is outside the fully-black-box taxonomy @rtv2004 and
outside every theorem above. Closure requires an explicitly non-black-box
construction or a meta-reduction whose scope includes code access.

#tag("PROVED") *Do not repeat.* Random relabeling (A004), finite-seed
substitution (A005), and density-to-rank transfer (A007) each fail for the
recorded, distinct reasons; the structural conclusion of the whole record is
that the common obstruction is *dimensional* - a fixed-size prime-order
challenge exposes a fixed-dimensional algebraic span, bilinearity raises the
degree but leaves an $O(n^2)$ monomial space, and only composite-order
hidden subgroups have so far manufactured the missing dimensions
@chasemeiklejohn2014 @luzhandry2024. Within RO-AGM/AGMOS, the relevant
resource is call-local oracle coefficient rank, not the number or entropy of
samples. Within CAT-FBB, it is affine dimension after quotienting by exposed
verified relations.

= Conclusion

P2.2 asked for a reduction or a separation. The answer supported by the
record is a *rank-aware layered separation*. The catalogue and audited graph
fix the objects; Cheon's attacks quantify the ladder's intrinsic leak; and the
straight-line SXDH embedding dies at $x^2$. Lu and Zhandry turn the dimension
barrier into a generic-representation impossibility and already cover ordinary
algebraic explanations. This paper moves the established-model boundary to
RO-AGM and AGMOS, where polynomially many raw samples defeat a simple column
count.

The replacement invariant is call-local oracle coefficient rank. After
substituting every earlier deterministic solver reply, a call with at most
$n$ non-base fixed-game elements and oracle rank $sigma<q-n$ has deficient
query rank and admits the exact root-list simulation. Therefore any fully
black-box RO-AGM/AGMOS reduction basing $q$-SDH on a hard fixed game must pay
$q-n$ independent oracle directions in one call with nonnegligible
probability. The quantitative lower bound charges that high-rank event for
the promised reduction advantage, and the identity matrix proves the
threshold sharp for coefficient-only arguments.

High rank is not automatically useful. Under coefficient-oblivious uniform
sampling, a rank-$sigma$ affine query hits the power-ladder moment set with
probability at most $min(1,r(r-1)\/r^sigma)$. A full-rank first call is thus
negligibly valid once $q>=n+3$. The exact point where the proof stops is
adaptive solver feedback: a simulated low-rank answer can make later
normalized coefficients depend on prior sample logarithms. Existing TOFR
does not mechanically control the required same-source powers. This is a
falsifiable boundary, not a hidden completeness assumption.

CAT-FBB remains a complementary fixed-representation theorem: when a monitor
exposes a total equality-checked query map and verified affine relations, call
dimension below $q$ again gives exact expected-PPT perfect-solver simulation
and a strict-PPT negligible-distance compiler. The paper does not rule out
adaptive high-rank feedback, arbitrary unmonitored native code, nonlinear
relations, or non-black-box solver-code use. Nor does bounded primary-source
search establish priority. The candidate contribution is precisely the
oracle-rank resource lower bound, its quantitative event inequality, and the
rank-or-rarity law.

#v(1em)
#line(length: 100%, stroke: 0.6pt + rgb("#d8d7cf"))
#v(0.5em)

#heading(numbering: none, level: 1)[Reproducibility]

#text(size: 9.3pt)[
Exact relation-rank bookkeeping is implemented in
`problems/P2.2-q-type-assumptions/code/relation_rank.py`; the deterministic
audit driver is `code/audit_relation_rank.py`. Oracle-rank normalization and
incidence are implemented in `code/oblivious_rank.py`. Twenty-three
known-answer and exhaustive tests are under `code/tests/`. The reported full
fixture uses $FF_101$, seed 2208,
and 24 derived labels; its machine-readable certificate is
`data/audit_relation_rank_p101_g24_s2208_20260726.json`. The suite exercises
the nonzero left-kernel certificate, full-row-rank rejection, the $x=0$ edge
case, malformed queries, arbitrary bases, alternative certificates, repeated
calls, and deterministic rejection of composite moduli. The audit also records
the annihilator, verifies that it kills every matrix column, and checks that
the hidden exponent is in the root list. These fixtures validate the
finite-field algebra and response semantics, not the cryptographic hardness
premise or novelty. Additional exhaustive checks cover 36,928 binary
coefficient matrices with redundant oracle columns and 20,195 small affine
images for the rank-or-rarity bound.

The three figures are schematics generated by
`papers/figures/P2.2/make.py` — the implication graph from the audited edge
table, the CAT-FBB architecture from A009, and direct plots of $n+rho<q$ and
$binom(kappa+2,2)+tau<q$; none depicts measured data.
Primary proof bodies checked during the research include four implication
reductions, Lu–Zhandry §1.1, Lemmas 5.1 and 5.3--5.8, Claim 5.9, and Theorems
5.2 and 5.10; the original AGM, RO-AGM, AGMOS, TOFR, and FPR definitions; the
Reingold–Trevisan–Vadhan fully-black-box definition; Zhandry's labeling model;
and the structured-GGM definitions and factor-base relation algorithm. The
epistemic tags
#tag("PROVED"), #tag("CITED"), #tag("HEURISTIC"),
#tag("EMPIRICAL", detail: "scope stated") mirror the research log only for
navigation. They are not evidence; the definitions, proofs, primary sources,
and reproducible checks are the evidence.
]

#set text(size: 9.3pt)
#bibliography("refs/P2.2.bib", title: [References], style: "ieee")

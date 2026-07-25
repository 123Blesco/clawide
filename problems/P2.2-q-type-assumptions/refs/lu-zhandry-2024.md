# Lu–Zhandry — prime-order separation

George Lu and Mark Zhandry, “Limits on the Power of Prime-Order Groups:
Separating Q-Type from Static Assumptions,” CRYPTO 2024, Part V, LNCS 14924,
46–74; IACR ePrint 2024/993.

Primary text: <https://eprint.iacr.org/2024/993.pdf>

## Exact scope

[CITED] Section 3.2 formalizes a generic-representation reduction that is
fully black-box in every possibly inefficient adversary and can observe the
adversary's group-operation queries.

[CITED] A GR algorithm receives concrete bit-string labels and may apply
ordinary bit gates to them.  Representation independence is enforced by
defining its advantage as the infimum over all possibly inefficient group
implementations, rather than by hiding the labels.  [§3.2]

[CITED] Lemma 3.1 uses a random injection into a sparse label space to equate
type-safe and GR security for sufficiently large label length.  Lemma 3.2 lifts
the wrapper argument to reductions and proves that TS-BB and GR-BB reductions
exist if and only if one another for single-stage games.  [§3.3]

[CITED] Definitions 4.1–4.2 allow interactive fixed-size and $q$-type
assumptions; fixed size counts at most $n$ challenger-produced group elements,
while $q$-type requires at least $q$ independent bounded-degree polynomial
functions tied to a recoverable hidden value.

## Main results

[CITED] Section 1.1 already gives the specialized power-ladder simulation used
as the basis for A009: a query
\((g^w,g^{wx},\ldots,g^{wx^q})\), a
\((q+1)\times(n+1)\) trace matrix, the condition \(q>n\), finite-field root
finding, real-group checks for the unique candidate, and the same input/output
behavior as the inefficient adversary.

[CITED] Theorem 5.2 says that a reduction from such a $q$-type assumption to a
fixed-size assumption with $n<q-1$ yields a GGM attack on the fixed-size
assumption.

[CITED] Theorem 5.10 gives the bilinear threshold
$\binom{n+2}{2}<q$ because pairings enlarge the trace space to quadratic
monomials.

[CITED] Claim 6.2 instantiates the class with $q$-SDH, and Corollary 6.1 states
that no generic reduction from $q$-SDH to a true fixed-size assumption exists.

## Audit note

[PROVED] The Section 1.1 overview, GR-BB definition in Section 3.2,
Definitions 4.1 and 4.2, Lemma 5.1, Lemmas 5.3--5.8, Claim 5.9, the proofs of
Theorems 5.2 and 5.10, and the $q$-SDH instantiation in Claim 6.2 were checked
in the primary text.

[CITED] Lemma 5.3 bounds the candidate list. Lemma 5.4, not Lemma 5.3,
establishes simulator efficiency; Lemma 5.5 together with Experiments 0--1,
Lemmas 5.6--5.8, and Claim 5.9 establishes the transcript and success
relation.

[PROVED] A009 rederives that specialized $q$-SDH mechanism from a verified CAT
quotient: after a certificate parametrizes the call-local logarithms, a
nonzero vector in the left kernel of the rows for
$H,X_1,\ldots,X_q$ defines a polynomial whose roots contain the hidden
exponent. Including the base row gives the same specialized threshold
$\kappa<q$ already visible in Section 1.1. A009 claims only the public
call-local quotient interface as potentially separate.

[CITED] Section 1.4 explicitly explains that the separation covers algebraic
reductions whose outputs carry linear explanations. CAT-FBB therefore does
not supersede AGM; its separate scope is a fixed representation with native
labels and a call-local verified certificate.

[CITED] The paper does not claim an impossibility for representation-dependent
or non-black-box-in-the-adversary standard-model reductions.  [§§1.3–1.4]

[CITED] Section 3.5 does not completely rule out groups derived using auxiliary
bit strings, equality-dependent operations, or concrete representation bits;
its structural reduction to products of the base group assumes a natural
affine algebraic form for the derived group law.

## A010 boundary

[PROVED] A010 does not claim the root-list mechanism as new. It uses the
Section 1.1 mechanism after normalizing RO-AGM or AGMOS output explanations.
If a fixed game contributes at most $n$ non-base source elements and the
group-valued oracle/sampling coefficient block at a solver call has rank
$\sigma<q-n$, the full $(q+1)$-row explanation matrix is rank deficient and
the same root-list simulator applies.

[EMPIRICAL] A primary-text search found no theorem in this paper that assigns
rank to group-valued random-oracle or oblivious-sampling columns and derives
the sharp call-local threshold $\sigma\ge q-n$. That negative search is not a
priority proof.

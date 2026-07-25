# Fuchsbauer--Kiltz--Loss -- algebraic group model

Georg Fuchsbauer, Eike Kiltz, and Julian Loss, “The Algebraic Group Model and
its Applications,” CRYPTO 2018, Part II, LNCS 10992, 33--62; IACR ePrint
2017/620.

Primary text: <https://eprint.iacr.org/2017/620.pdf>

## Scope checked

[CITED] The AGM permits concrete group access but requires an algebraic
adversary to provide, with each output group element, a linear representation
relative to its group-element inputs. The representation is extractor evidence
and is stronger than merely exposing a public equality after the fact.

[CITED] The paper also discusses integrating AGM with group-valued random
oracles. Random-oracle answers are treated as additional group inputs, and
later outputs are represented relative to the original inputs and those
answers. The P2.2 paper calls this established extension RO-AGM, following the
terminology used by the AGMOS paper.

## Relevance to P2.2

[PROVED] A010 applies the standard output explanations directly. In ordinary
AGM there are no oracle/sampling columns, so a query from a game with $n$
non-base source elements has at most $n+1$ coefficient columns including
the generator. In the group-valued-RO extension, the extra answers form a
separate coefficient block of rank $\sigma$.

[PROVED] The resulting resource statement is call-local: to evade the
base-row/root-list simulator, one solver call must have
$\sigma\ge q-n$. Merely making many random-oracle queries is insufficient if
their coefficient columns remain lower rank. The bound is necessary, not
sufficient.

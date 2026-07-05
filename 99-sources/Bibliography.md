---
tags: [subset-sum, sources, bibliography]
---

# Bibliography

Primary sources for the vault, grouped by theme. Each entry lists the notes that cite it. All claims in this vault were cross-verified against at least two sources by the research pass (July 2026); flagged uncertainties are noted in the individual files.

## Foundations & classical proofs

- **Cook, S.** "The Complexity of Theorem-Proving Procedures." STOC 1971. → [[Cook-Levin Theorem]]
- **Levin, L.** "Universal Sequential Search Problems." *Probl. Peredachi Inf.* 9(3), 1973. → [[Cook-Levin Theorem]]
- **Karp, R.** "Reducibility Among Combinatorial Problems." In *Complexity of Computer Computations*, Plenum, 1972, pp. 85–103. [PDF](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/Karp.pdf) → [[Karp's 21 Problems]], [[Karp's Original Proof - Exact Cover to Knapsack]]
- **Garey, M. & Johnson, D.** *Computers and Intractability.* Freeman, 1979. (PARTITION proof pp. 96–105; SUBSET SUM = [SP13].) → [[3-Dimensional Matching to Partition]], [[Weak vs Strong NP-Completeness]]
- **Garey & Johnson.** "'Strong' NP-Completeness Results." *J. ACM* 25(3), 1978. → [[Weak vs Strong NP-Completeness]]
- **Sipser, M.** *Introduction to the Theory of Computation* (2nd/3rd ed.), §7.5 Thm 7.56. → [[3SAT to Subset Sum - The Standard Reduction]]
- **Cormen, Leiserson, Rivest (& Stein).** *Introduction to Algorithms*: 1st ed. §36.5.5 (Vertex Cover route); 2nd/3rd ed. §34.5.5 (3-CNF-SAT route). → [[Survey - Which Reduction Does Each Textbook Use]]
- **Kleinberg & Tardos.** *Algorithm Design* §8.8 (3DM route). / **Dasgupta–Papadimitriou–Vazirani.** *Algorithms* Ch. 8 (ZOE route). [PDF](https://people.eecs.berkeley.edu/~vazirani/algorithms/chap8.pdf) / **Erickson, J.** *Algorithms* Ch. 12 (VC route). [PDF](https://jeffe.cs.illinois.edu/teaching/algorithms/book/12-nphard.pdf)
- **Tardos, É.** Cornell CS4820 notes, "Reduction from 3-SAT to Subset Sum." [PDF](https://www.cs.cornell.edu/courses/cs4820/2015sp/notes/reduction-subsetsum.pdf)

## Exact algorithms

- **Bellman, R.** *Dynamic Programming.* Princeton UP, 1957. → [[Bellman's Dynamic Programming Algorithm]] (⚠️ the OR-1957 "Discrete-Variable Extremum Problems" often miscited here is **Dantzig's**)
- **Horowitz, E. & Sahni, S.** "Computing Partitions…" *J. ACM* 21(2):277–292, 1974. → [[Meet in the Middle]]
- **Schroeppel, R. & Shamir, A.** *SIAM J. Comput.* 10(3):456–464, 1981. → [[Schroeppel-Shamir]]
- **Koiliaris, K. & Xu, C.** SODA 2017 / TALG 2019. [arXiv:1507.02318](https://arxiv.org/abs/1507.02318) → [[Near-Linear Pseudo-Polynomial Algorithms]]
- **Bringmann, K.** SODA 2017. [arXiv:1610.04712](https://arxiv.org/abs/1610.04712) → same
- **Jin, C. & Wu, H.** SOSA 2019. [arXiv:1807.11597](https://arxiv.org/abs/1807.11597) → same
- **Chen, Lian, Mao, Zhang.** FOCS 2024. [arXiv:2402.14493](https://arxiv.org/abs/2402.14493) → same
- **Chan, T.** "Derandomizing Pseudopolynomial Algorithms for Subset Sum." SODA 2026. [arXiv:2601.01390](https://arxiv.org/abs/2601.01390) → same
- **Bringmann & Nakos.** STOC 2020 [arXiv:2107.13206](https://arxiv.org/abs/2107.13206); **Bringmann, Fischer, Nakos.** SODA 2025 [arXiv:2410.21942](https://arxiv.org/abs/2410.21942) (output-sensitive)
- **Axiotis, Backurs, Jin, Tzamos, Wu.** SODA 2019 [arXiv:1807.04825](https://arxiv.org/abs/1807.04825); **Potępa.** ESA 2021 (modular subset sum)
- **Bringmann & Wellnitz.** SODA 2021. [arXiv:2010.09096](https://arxiv.org/abs/2010.09096); **Chen, Mao, Zhang.** STOC 2025. [arXiv:2503.19299](https://arxiv.org/abs/2503.19299) → [[Dense Subset Sum and Additive Combinatorics]]
- **Chen, Jin, Randolph, Servedio.** RANDOM 2023. [arXiv:2301.07134](https://arxiv.org/abs/2301.07134); **Randolph & Węgrzycki** 2025. [arXiv:2511.10823](https://arxiv.org/abs/2511.10823) → [[Meet in the Middle]]
- **Howgrave-Graham & Joux** EUROCRYPT 2010; **Becker, Coron, Joux** EUROCRYPT 2011 [ePrint 2011/474](https://eprint.iacr.org/2011/474); **Bonnetain, Bricout, Schrottenloher, Shen** ASIACRYPT 2020 [arXiv:2002.05276](https://arxiv.org/abs/2002.05276) → [[Average-Case Exponential Algorithms - The Representation Technique]]
- **Lokshtanov & Nederlof.** STOC 2010; **Nederlof & Węgrzycki.** STOC 2021. [arXiv:2010.08576](https://arxiv.org/abs/2010.08576) → [[Space-Efficient Exponential Algorithms]]
- **Bernstein, Jeffery, Lange, Meurer.** PQCrypto 2013 [ePrint 2013/199](https://eprint.iacr.org/2013/199); **Helm & May.** TQC 2018, PQCrypto 2020 → [[Quantum Algorithms for Subset Sum]]

## Lower bounds & approximation

- **Abboud, Bringmann, Hermelin, Shabtay.** SODA 2019 / TALG 2022. [arXiv:1704.04546](https://arxiv.org/abs/1704.04546) → [[SETH Lower Bounds for Subset Sum]]
- **Cygan et al.** "On Problems as Hard as CNF-SAT." CCC 2012 / TALG 2016. [arXiv:1112.2275](https://arxiv.org/abs/1112.2275) → same
- **Impagliazzo & Paturi.** JCSS 2001 (ETH/SETH). / **Vassilevska Williams.** ICM 2018 survey. [PDF](https://people.csail.mit.edu/virgi/eccentri.pdf)
- **Ibarra & Kim.** JACM 1975 (first FPTAS); **Kellerer, Mansini, Pferschy, Speranza.** JCSS 2003 → [[Approximation - FPTAS for Subset Sum]]
- **Mucha, Węgrzycki, Włodarczyk.** SODA 2019 [arXiv:1804.02269](https://arxiv.org/abs/1804.02269); **Deng, Jin, Mao.** SODA 2023 [arXiv:2301.09333](https://arxiv.org/abs/2301.09333); **Chen, Lian, Mao, Zhang.** STOC 2024 [arXiv:2402.11426](https://arxiv.org/abs/2402.11426) + det. [arXiv:2501.12848](https://arxiv.org/abs/2501.12848) → same
- **Bringmann & Nakos.** SODA 2021. [arXiv:1912.12529](https://arxiv.org/abs/1912.12529) (MinConv equivalence) → same

## Cryptography & average case

- **Merkle & Hellman.** IEEE IT 24(5), 1978. → [[Merkle-Hellman Knapsack Cryptosystem]]
- **Shamir, A.** FOCS 1982 / IEEE IT 1984 (the break). → same
- **Odlyzko, A.** "The Rise and Fall of Knapsack Cryptosystems." AMS PSAM 42, 1990. [PDF](https://www-users.cse.umn.edu/~odlyzko/doc/arch/knapsack.survey.pdf) → same
- **Lagarias & Odlyzko.** JACM 32(1), 1985; **Coster, Joux, LaMacchia, Odlyzko, Schnorr, Stern.** *Comput. Complexity* 2, 1992; **Lenstra, Lenstra, Lovász.** *Math. Ann.* 261, 1982 → [[Low-Density Attacks and LLL]]
- **Impagliazzo & Naor.** J. Cryptology 9(4), 1996. → [[Subset Sum in Modern Cryptography]]
- **Ajtai.** STOC 1996; **Micciancio & Regev.** SICOMP 37(1), 2007. [PDF](https://cims.nyu.edu/~regev/papers/average.pdf) → same
- **Lyubashevsky, Palacio, Segev.** TCC 2010. [ePrint 2009/576](https://eprint.iacr.org/2009/576) → same
- **Borgs, Chayes, Pittel.** RSA 19, 2001; **Mertens.** PRL 1998/2000, review [cond-mat/0310317](https://arxiv.org/abs/cond-mat/0310317); **Hayes.** *American Scientist* 90(2), 2002 → [[Phase Transitions and Average-Case Hardness]]
- **Karmarkar & Karp.** UCB TR 1982; **Korf.** AIJ 106, 1998 → same

## Formalizations

- **poly-reductions / Karp21** (Isabelle/HOL, TUM). [GitHub](https://github.com/rosskopfs/poly-reductions) → [[Formalized Proofs of NP-Completeness]]
- **Balbach, F.** "The Cook-Levin Theorem." AFP 2023. [entry](https://isa-afp.org/entries/Cook_Levin.html) → same
- **Gäher & Kunze.** "Mechanising Complexity Theory: The Cook-Levin Theorem in Coq." ITP 2021. [LIPIcs](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2021.20) → same
- **Kreuzer & Eberl.** CADE-29, 2023. [arXiv:2306.08375](https://arxiv.org/abs/2306.08375) (lattice hardness *from* subset sum) → same
- **This repository:** Lean 4 formalization of 3SAT → Subset Sum correctness → [[Lean Formalization of the Reduction]]

## Interactive resources

- **VisuAlgo** reductions graph: [visualgo.net/en/reductions](https://visualgo.net/en/reductions)
- **reductions.network** (Grüne & Pfaue 2025): [reductions.network](https://reductions.network); compendium paper [arXiv:2511.04308](https://arxiv.org/abs/2511.04308)
- **Wikipedia:** Subset sum problem; Karp's 21 NP-complete problems; Cook–Levin theorem; Partition problem; Weak NP-completeness.

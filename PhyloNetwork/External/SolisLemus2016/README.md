# Solís-Lemus, Yang, Ané 2016: the network of Fig. 1

Source: C. Solís-Lemus, M. Yang, C. Ané, *Inconsistency of species-tree methods under gene flow*,
Syst. Biol. 65(5) (2016) 843–851, <https://doi.org/10.1093/sysbio/syw030> (read in the accepted
manuscript of Systematic Biology's Advance Access, published May 5, 2016, for lean4-aster).

The 4-taxon network of its Fig. 1 has one gene flow event: the root has children `x` and `y`, the
reticulation `h` has the parents `x` (the major one, inheritance `1 - γ`) and `y` (the gene flow,
inheritance `γ`), and the cut edge below `h` leads to the parent of `A` and `B`; `C` hangs from `x`
and `D` from `y`. Its semidirected form is the `3₂`-cycle of Figure 3 of Ané, Fogg, Allman, Baños,
Rhodes 2024, *Anomalous networks under the multispecies coalescent: theory and prevalence*, J. Math.
Biol. 88. ECToBlob uses it for its Remark 3.3, and ASTER's formalization for the anomaly of
Solís-Lemus et al.'s Table 1.

[`Network.lean`](Network.lean) has the network `cycleNet` (`isPhylogenetic_cycleNet`,
`isBinary_cycleNet`, `indegree_cycleNet`), its valid parameters (`isMetric_cycleNet`), its cut edge
(`isBridge_cut`, `hasCutSplit_cycleNet`, `inducedCutSplit_abcd`), the concordance factor of `AB|CD`
for every inheritance correlation `0 ≤ ρ ≤ 1` (`nmscCF_cycleNet_abcd`), and that of the two other
quartet trees (`nmscCF_alternative_eq`). With `ρ = 0`, the independent inheritance of the source's
model, the first is the formula of the source's p. 5,
`CF_AB|CD = (1 - γ)² (1 - 2/3 e^{-t1-t2}) + 2γ(1 - γ)(1 - e^{-t1} + 1/3 e^{-t1-t4-t5}) + γ² (1 - 2/3 e^{-t1-t3})`,
rearranged; for every `ρ` it is Example 1 of Ané et al. 2024. The second is the source's
`CF_CA|BD = CF_CB|AD = (1 - CF_AB|CD)/2`.

The concordance factor is computed by following the lineages from the taxa up to the root with the
chain of [`PhyloNetwork.NMSCChain`](../../NMSCChain.lean). The lineages of `A` and `B` coalesce on
`cut` with probability `1 - e^{-t1}`. Otherwise they take the same parent of the reticulation, where
they may coalesce, or they take different parents, and then each meets `C` or `D` on the arcs from
the root. The numbers of the source's Table 1 and the anomaly they show are in lean4-aster
(`Aster/External/SolisLemus2016/FourTaxa.lean`).

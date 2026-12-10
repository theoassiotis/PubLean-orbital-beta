import Solution

                                                                                  

noncomputable section

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal BigOperators Topology

namespace OrbitalBetaVerification

open OrbitalBeta.Draft

/-- Theorem 1.13, including the finite and deterministic diagonal assertions. -/
theorem theorem113 :
  ∀ θ : Theta,
    (∃! K : Links, IsDixonAnderson θ K) ∧
    ∃ (K : Links) (pure : Omega → Law), IsDixonAnderson θ K ∧
    ((∀ (ω : Omega), Extremal K (pure ω)) ∧
     Function.Injective pure ∧
     (∀ (M : Law), Extremal K M → ∃ ω, pure ω = M) ∧
     (∀ (ω : Omega), IIDDiagonal θ ω (pure ω)) ∧
     match θ with
     | .finite t => ∀ (ω : Omega),
         CharacteristicProductsConverge t ω ∧ GammaSeriesConverge t ω ∧
         ∀ (n : ℕ), Measure.map (fun a => diagonal a n) (pure ω : Measure Array) =
           finiteDiagonalLaw t ω
     | .infinity => ∀ (ω : Omega), DeterministicBoundary ω (pure ω)) :=
  OrbitalBetaComparator.theorem113

/-- Theorem 1.16, with eventwise measurability and uniqueness for the same pure family. -/
theorem theorem116 :
  OmegaBorelCompatibility ∧ ∀ θ : Theta,
    ∃ (K : Links) (pure : Omega → Law),
      IsDixonAnderson θ K ∧
      ((∀ (ω : Omega), Extremal K (pure ω)) ∧
       Function.Injective pure ∧
       (∀ (M : Law), Extremal K M → ∃ ω, pure ω = M) ∧
       (∀ (ω : Omega), IIDDiagonal θ ω (pure ω)) ∧
       match θ with
       | .finite t => ∀ (ω : Omega),
           CharacteristicProductsConverge t ω ∧ GammaSeriesConverge t ω ∧
           ∀ (n : ℕ), Measure.map (fun a => diagonal a n) (pure ω : Measure Array) =
             finiteDiagonalLaw t ω
       | .infinity => ∀ (ω : Omega), DeterministicBoundary ω (pure ω)) ∧
      ∃! mix : ProbabilityMeasure Omega → Law,
        (∀ (E : Set Array), MeasurableSet E →
          Measurable (fun ω => (pure ω : Measure Array) E)) ∧
        (∀ (ν : ProbabilityMeasure Omega), Coherent K (mix ν) ∧
          ∀ (E : Set Array), MeasurableSet E →
            (mix ν : Measure Array) E = ∫⁻ ω, (pure ω : Measure Array) E ∂(ν : Measure Omega)) ∧
        Function.Injective mix ∧
        (∀ (M : Law), Coherent K M → ∃ ν, mix ν = M) :=
  OrbitalBetaComparator.theorem116

/-- Theorem 3.6, with a measurable version giving the prescribed boundary law. -/
theorem theorem36 :
  ∀ θ : Theta, ∃ (K : Links) (pure : Omega → Law)
    (mix : ProbabilityMeasure Omega → Law),
    IsDixonAnderson θ K ∧
    ((∀ (ω : Omega), Extremal K (pure ω)) ∧
     Function.Injective pure ∧
     (∀ (M : Law), Extremal K M → ∃ ω, pure ω = M) ∧
     (∀ (ω : Omega), IIDDiagonal θ ω (pure ω)) ∧
     match θ with
     | .finite t => ∀ (ω : Omega),
         CharacteristicProductsConverge t ω ∧ GammaSeriesConverge t ω ∧
         ∀ (n : ℕ), Measure.map (fun a => diagonal a n) (pure ω : Measure Array) =
           finiteDiagonalLaw t ω
     | .infinity => ∀ (ω : Omega), DeterministicBoundary ω (pure ω)) ∧
    ((∀ (E : Set Array), MeasurableSet E →
       Measurable (fun ω => (pure ω : Measure Array) E)) ∧
     (∀ (ν : ProbabilityMeasure Omega), Coherent K (mix ν) ∧
       ∀ (E : Set Array), MeasurableSet E →
         (mix ν : Measure Array) E = ∫⁻ ω, (pure ω : Measure Array) E ∂(ν : Measure Omega)) ∧
     Function.Injective mix ∧
     (∀ (M : Law), Coherent K M → ∃ ν, mix ν = M)) ∧
    (∃ limit : Array → Omega, Measurable limit ∧
     (∀ (ω : Omega), ∀ᵐ a ∂(pure ω : Measure Array), OVLimit a ω) ∧
     ∀ (ν : ProbabilityMeasure Omega),
       (∀ᵐ a ∂(mix ν : Measure Array), OVLimit a (limit a)) ∧
       Measure.map limit (mix ν : Measure Array) = (ν : Measure Omega)) :=
  OrbitalBetaComparator.theorem36

/-- The three principal results with common links, pure laws and mixture operator. -/
theorem mainResults :
  OmegaBorelCompatibility ∧
  ∀ θ : Theta,
    (∃! K : Links, IsDixonAnderson θ K) ∧
    ∃ (K : Links) (pure : Omega → Law) (mix : ProbabilityMeasure Omega → Law),
      IsDixonAnderson θ K ∧
      ((∀ (ω : Omega), Extremal K (pure ω)) ∧
       Function.Injective pure ∧
       (∀ (M : Law), Extremal K M → ∃ ω, pure ω = M) ∧
       (∀ (ω : Omega), IIDDiagonal θ ω (pure ω)) ∧
       match θ with
       | .finite t => ∀ (ω : Omega),
           CharacteristicProductsConverge t ω ∧ GammaSeriesConverge t ω ∧
           ∀ (n : ℕ), Measure.map (fun a => diagonal a n) (pure ω : Measure Array) =
             finiteDiagonalLaw t ω
       | .infinity => ∀ (ω : Omega), DeterministicBoundary ω (pure ω)) ∧
      ((∀ (E : Set Array), MeasurableSet E →
         Measurable (fun ω => (pure ω : Measure Array) E)) ∧
       (∀ (ν : ProbabilityMeasure Omega), Coherent K (mix ν) ∧
         ∀ (E : Set Array), MeasurableSet E →
           (mix ν : Measure Array) E = ∫⁻ ω, (pure ω : Measure Array) E ∂(ν : Measure Omega)) ∧
       Function.Injective mix ∧
       (∀ (M : Law), Coherent K M → ∃ ν, mix ν = M)) ∧
      (∃ limit : Array → Omega, Measurable limit ∧
       (∀ (ω : Omega), ∀ᵐ a ∂(pure ω : Measure Array), OVLimit a ω) ∧
       ∀ (ν : ProbabilityMeasure Omega),
         (∀ᵐ a ∂(mix ν : Measure Array), OVLimit a (limit a)) ∧
         Measure.map limit (mix ν : Measure Array) = (ν : Measure Omega)) ∧
      ∀ mix' : ProbabilityMeasure Omega → Law,
        ((∀ (E : Set Array), MeasurableSet E →
           Measurable (fun ω => (pure ω : Measure Array) E)) ∧
         (∀ (ν : ProbabilityMeasure Omega), Coherent K (mix' ν) ∧
           ∀ (E : Set Array), MeasurableSet E →
             (mix' ν : Measure Array) E = ∫⁻ ω, (pure ω : Measure Array) E ∂(ν : Measure Omega)) ∧
         Function.Injective mix' ∧
         (∀ (M : Law), Coherent K M → ∃ ν, mix' ν = M)) → mix' = mix :=
  OrbitalBetaComparator.mainResults

end OrbitalBetaVerification

#print axioms OrbitalBetaComparator.theorem113
#print axioms OrbitalBetaComparator.theorem116
#print axioms OrbitalBetaComparator.theorem36
#print axioms OrbitalBetaComparator.mainResults
#print axioms OrbitalBeta.theorem113
#print axioms OrbitalBeta.theorem116
#print axioms OrbitalBeta.theorem36
#print axioms OrbitalBeta.mainResults

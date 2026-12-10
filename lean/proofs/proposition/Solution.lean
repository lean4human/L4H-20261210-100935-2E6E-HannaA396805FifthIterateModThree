-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.IterateExponentialFiveModThree

open D5.S1.Recurrence.Residue

theorem wishpool_solution : wishpool_target_prop := by
  let series := IterateExponentialParity.AK 5
  let coeffs := IterateExponentialParity.aK 5
  have hA := IterateExponentialParity.A_equation 5
  refine ⟨series, coeffs, hA.1, ?_, ?_, ?_⟩
  · change series = PowerSeries.X * (PowerSeries.exp ℚ).subst
        (QuarticEGFFixedPoint.iterateComp series 5)
    exact hA.2
  · intro n
    change (coeffs n : ℚ) = IntegralEGFComposition.eCoeff
      (QuarticEGFFixedPoint.encode (fun k => (coeffs k : ℚ))) n
    exact (QuarticEGFFixedPoint.eCoeff_encode _ _).symm
  · exact IterateExponentialFiveModThree.result

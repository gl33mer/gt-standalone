import AnabelianGeometry.GrothendieckTeichmuller.ProfiniteGroups.ProfiniteCompletion.AssemblyPart02
import AnabelianGeometry.GrothendieckTeichmuller.Assembly.LemmasTheta.Part07
import AnabelianGeometry.GrothendieckTeichmuller.Assembly.LemmasTheta.Part02
import AnabelianGeometry.GrothendieckTeichmuller.Assembly.LemmasAlpha.Part10
namespace PadicSections.GrothendieckTeichmullerTheory
theorem step_final (l : BaseFacts) : InductionStep₂ :=
  have auxEvaluation : Y.AssemblyPremises → Y.EVo := fun pm => by first | exact ArcsAndPlanesLemmas.growth_near_infinity pm | exact ArcsAndPlanesLemmas.growth_near_infinity
  step_closed2 l (fun pm => by first | exact ArcsAndPlanesLemmas.assemblyEvaluation_holds pm | exact ArcsAndPlanesLemmas.assemblyEvaluation_holds) auxEvaluation
    fun pm => Y.MeridianAsymptotics.t4 l (auxEvaluation pm) (ArcsAndPlanesLemmas.rad_of pm) (ArcsAndPlanesLemmas.arc2_of pm)
end PadicSections.GrothendieckTeichmullerTheory

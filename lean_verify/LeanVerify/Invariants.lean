import LeanVerify.Transitions
namespace LeanVerify
def hungary_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= hungary_sovereign_aiQuotaCap
end LeanVerify

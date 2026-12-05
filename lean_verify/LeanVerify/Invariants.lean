import LeanVerify.Transitions
namespace LeanVerify
def digitalidentity_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= digitalidentity_aiQuotaCap
end LeanVerify

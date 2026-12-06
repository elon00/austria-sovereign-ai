import LeanVerify.Transitions
namespace LeanVerify
def austria_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= austria_sovereign_aiQuotaCap
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def pragatidashboard_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= pragatidashboard_aiQuotaCap
end LeanVerify

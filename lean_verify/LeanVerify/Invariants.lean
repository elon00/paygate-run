import LeanVerify.Transitions
namespace LeanVerify
def paygate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paygate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def terra_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= terra_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

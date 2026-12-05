import LeanVerify.Transitions
namespace LeanVerify
def galileo_galilei_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= galileo_galilei_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

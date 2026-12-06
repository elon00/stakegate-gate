import LeanVerify.Transitions
namespace LeanVerify
def stakegate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakegate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

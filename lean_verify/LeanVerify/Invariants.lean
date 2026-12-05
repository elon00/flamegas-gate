import LeanVerify.Transitions
namespace LeanVerify
def flamegas_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flamegas_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

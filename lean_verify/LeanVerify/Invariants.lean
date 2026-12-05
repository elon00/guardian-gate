import LeanVerify.Transitions
namespace LeanVerify
def guardian_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guardian_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

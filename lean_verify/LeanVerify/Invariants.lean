import LeanVerify.Transitions
namespace LeanVerify
def hybridx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hybridx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

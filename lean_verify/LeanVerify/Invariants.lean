import LeanVerify.Transitions
namespace LeanVerify
def clearing_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clearing_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

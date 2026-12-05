import LeanVerify.Transitions
namespace LeanVerify
def kadem_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kadem_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

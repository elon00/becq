import LeanVerify.Transitions
namespace LeanVerify
def becqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= becqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

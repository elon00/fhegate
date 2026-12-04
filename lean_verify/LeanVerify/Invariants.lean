import LeanVerify.Transitions
namespace LeanVerify
def fhegateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhegateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

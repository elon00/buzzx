import LeanVerify.Transitions
namespace LeanVerify
def buzzxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= buzzxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

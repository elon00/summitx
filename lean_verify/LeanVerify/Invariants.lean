import LeanVerify.Transitions
namespace LeanVerify
def summitxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= summitxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

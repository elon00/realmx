import LeanVerify.Transitions
namespace LeanVerify
def realmxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= realmxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

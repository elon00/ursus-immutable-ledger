import LeanVerify.Transitions
namespace LeanVerify
def ursus_immutable_ledgerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ursus_immutable_ledgerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

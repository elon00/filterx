import LeanVerify.Transitions
namespace LeanVerify
def filterxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filterxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

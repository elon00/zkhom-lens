import LeanVerify.Transitions
namespace LeanVerify
def zkhom_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkhom_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

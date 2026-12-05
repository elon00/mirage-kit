import LeanVerify.Transitions
namespace LeanVerify
def mirage_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mirage_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

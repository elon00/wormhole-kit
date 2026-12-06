import LeanVerify.Transitions
namespace LeanVerify
def wormhole_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wormhole_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def kerr_black_hole_rotatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kerr_black_hole_rotatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

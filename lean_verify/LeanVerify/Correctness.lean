import LeanVerify.Security
namespace LeanVerify
theorem kerr_black_hole_rotator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : kerr_black_hole_rotatorMint st amt val = some st') :
    st'.totalSupply <= kerr_black_hole_rotatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold kerr_black_hole_rotatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem kerr_black_hole_rotator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : kerr_black_hole_rotatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold kerr_black_hole_rotatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

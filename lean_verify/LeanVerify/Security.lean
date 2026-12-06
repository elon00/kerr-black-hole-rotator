import LeanVerify.Invariants
namespace LeanVerify
theorem kerr_black_hole_rotator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kerr_black_hole_rotatorMint st amt val = none := by
  simp [kerr_black_hole_rotatorMint, hLock]

theorem kerr_black_hole_rotator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kerr_black_hole_rotatorUnitCostWei) : kerr_black_hole_rotatorMint st amt val = none := by
  unfold kerr_black_hole_rotatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem kerr_black_hole_rotator_zero_owner_rejected (st : ContractState) :
    kerr_black_hole_rotatorAcceptOwner st 0 = none := by
  simp [kerr_black_hole_rotatorAcceptOwner]
end LeanVerify

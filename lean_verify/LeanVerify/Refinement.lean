import LeanVerify.Correctness
namespace LeanVerify
def kerr_black_hole_rotatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kerr_black_hole_rotatorMint kerr_black_hole_rotatorInit 2 (2 * kerr_black_hole_rotatorUnitCostWei)).isSome = true := by decide
example : kerr_black_hole_rotatorMint { kerr_black_hole_rotatorInit with locked := 2 } 1 kerr_black_hole_rotatorUnitCostWei = none := by decide
example : kerr_black_hole_rotatorAcceptOwner kerr_black_hole_rotatorInit 0 = none := by decide
end LeanVerify

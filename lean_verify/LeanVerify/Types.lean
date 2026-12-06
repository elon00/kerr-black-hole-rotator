-- Grounded in kerr-black-hole-rotator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kerr_black_hole_rotatorUnitCostWei : Nat := 100000
def kerr_black_hole_rotatorMaxCap : Nat := 10000
def kerr_black_hole_rotatorDecimals : Nat := 18
inductive KerrBlackHoleRotatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

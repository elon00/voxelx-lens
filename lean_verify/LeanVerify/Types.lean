-- Grounded in voxelx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voxelx_lensUnitCostWei : Nat := 100000
def voxelx_lensMaxCap : Nat := 10000
def voxelx_lensDecimals : Nat := 18
inductive VoxelxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

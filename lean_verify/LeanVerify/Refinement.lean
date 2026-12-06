import LeanVerify.Correctness
namespace LeanVerify
def voxelx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voxelx_lensMint voxelx_lensInit 2 (2 * voxelx_lensUnitCostWei)).isSome = true := by decide
example : voxelx_lensMint { voxelx_lensInit with locked := 2 } 1 voxelx_lensUnitCostWei = none := by decide
example : voxelx_lensAcceptOwner voxelx_lensInit 0 = none := by decide
end LeanVerify

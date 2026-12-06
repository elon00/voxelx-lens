import LeanVerify.Invariants
namespace LeanVerify
theorem voxelx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voxelx_lensMint st amt val = none := by
  simp [voxelx_lensMint, hLock]

theorem voxelx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voxelx_lensUnitCostWei) : voxelx_lensMint st amt val = none := by
  unfold voxelx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem voxelx_lens_zero_owner_rejected (st : ContractState) :
    voxelx_lensAcceptOwner st 0 = none := by
  simp [voxelx_lensAcceptOwner]
end LeanVerify

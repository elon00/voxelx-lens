import LeanVerify.Transitions
namespace LeanVerify
def voxelx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voxelx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

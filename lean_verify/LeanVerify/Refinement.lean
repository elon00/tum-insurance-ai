import LeanVerify.Correctness
namespace LeanVerify
def tum_insurance_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_insurance_aiMint tum_insurance_aiInit 2 (2 * tum_insurance_aiUnitCostWei)).isSome = true := by decide
example : tum_insurance_aiMint { tum_insurance_aiInit with locked := 2 } 1 tum_insurance_aiUnitCostWei = none := by decide
example : tum_insurance_aiAcceptOwner tum_insurance_aiInit 0 = none := by decide
end LeanVerify

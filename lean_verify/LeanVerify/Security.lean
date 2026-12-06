import LeanVerify.Invariants
namespace LeanVerify
theorem tum_insurance_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_insurance_aiMint st amt val = none := by
  simp [tum_insurance_aiMint, hLock]

theorem tum_insurance_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_insurance_aiUnitCostWei) : tum_insurance_aiMint st amt val = none := by
  unfold tum_insurance_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_insurance_ai_zero_owner_rejected (st : ContractState) :
    tum_insurance_aiAcceptOwner st 0 = none := by
  simp [tum_insurance_aiAcceptOwner]
end LeanVerify

-- Grounded in tum-insurance-ai (contracts/TUMOracleInsurance.sol, src/main.rs, src/tum_actuary_agent.py, tests/reality_check_harness.py)
namespace LeanVerify
def tum_insurance_aiUnitCostWei : Nat := 100000
def tum_insurance_aiMaxCap : Nat := 10000
def tum_insurance_aiDecimals : Nat := 9
inductive TumInsuranceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

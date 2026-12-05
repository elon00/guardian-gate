-- Grounded in guardian-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guardian_gateUnitCostWei : Nat := 100000
def guardian_gateMaxCap : Nat := 10000
def guardian_gateDecimals : Nat := 18
inductive GuardianGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in hybridx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hybridx_gateUnitCostWei : Nat := 100000
def hybridx_gateMaxCap : Nat := 10000
def hybridx_gateDecimals : Nat := 18
inductive HybridxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

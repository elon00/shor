-- Grounded in shor (contracts/PQCERC20.sol, contracts/PQCNFT.sol, contracts/QuantumMultichainBridge.sol, contracts/core/BaseDappContract.sol)
namespace LeanVerify
def shorUnitCostWei : Nat := 100000
def shorMaxCap : Nat := 10000
def shorDecimals : Nat := 18
inductive ShorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

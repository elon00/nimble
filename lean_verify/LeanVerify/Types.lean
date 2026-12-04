-- Grounded in nimble (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nimbleUnitCostWei : Nat := 1
def nimbleMaxCap : Nat := 10000
def nimbleDecimals : Nat := 9
inductive NimbleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

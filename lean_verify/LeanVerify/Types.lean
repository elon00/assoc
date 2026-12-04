-- Grounded in assoc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assocUnitCostWei : Nat := 1
def assocMaxCap : Nat := 10000
def assocDecimals : Nat := 9
inductive AssocErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in becq (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def becqUnitCostWei : Nat := 1
def becqMaxCap : Nat := 10000
def becqDecimals : Nat := 9
inductive BecqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

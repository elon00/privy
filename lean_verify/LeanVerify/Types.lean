-- Grounded in privy (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def privyUnitCostWei : Nat := 1
def privyMaxCap : Nat := 10000
def privyDecimals : Nat := 9
inductive PrivyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

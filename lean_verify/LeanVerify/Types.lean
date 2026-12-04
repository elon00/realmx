-- Grounded in realmx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def realmxUnitCostWei : Nat := 1
def realmxMaxCap : Nat := 10000
def realmxDecimals : Nat := 9
inductive RealmxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

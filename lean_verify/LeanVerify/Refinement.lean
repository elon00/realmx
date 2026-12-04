import LeanVerify.Correctness
namespace LeanVerify
def realmxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (realmxMint realmxInit 2 (2 * realmxUnitCostWei)).isSome = true := by decide
example : realmxMint { realmxInit with locked := 2 } 1 realmxUnitCostWei = none := by decide
example : realmxAcceptOwner realmxInit 0 = none := by decide
end LeanVerify

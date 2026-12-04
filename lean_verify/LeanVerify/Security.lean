import LeanVerify.Invariants
namespace LeanVerify
theorem realmx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : realmxMint st amt val = none := by
  simp [realmxMint, hLock]

theorem realmx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * realmxUnitCostWei) : realmxMint st amt val = none := by
  unfold realmxMint
  simp [Nat.not_le_of_lt hUnder]

theorem realmx_zero_owner_rejected (st : ContractState) :
    realmxAcceptOwner st 0 = none := by
  simp [realmxAcceptOwner]
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem nimble_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nimbleMint st amt val = none := by
  simp [nimbleMint, hLock]

theorem nimble_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nimbleUnitCostWei) : nimbleMint st amt val = none := by
  unfold nimbleMint
  simp [Nat.not_le_of_lt hUnder]

theorem nimble_zero_owner_rejected (st : ContractState) :
    nimbleAcceptOwner st 0 = none := by
  simp [nimbleAcceptOwner]
end LeanVerify

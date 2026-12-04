import LeanVerify.Invariants
namespace LeanVerify
theorem becq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : becqMint st amt val = none := by
  simp [becqMint, hLock]

theorem becq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * becqUnitCostWei) : becqMint st amt val = none := by
  unfold becqMint
  simp [Nat.not_le_of_lt hUnder]

theorem becq_zero_owner_rejected (st : ContractState) :
    becqAcceptOwner st 0 = none := by
  simp [becqAcceptOwner]
end LeanVerify

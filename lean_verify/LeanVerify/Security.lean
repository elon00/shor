import LeanVerify.Invariants
namespace LeanVerify
theorem shor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shorMint st amt val = none := by
  simp [shorMint, hLock]

theorem shor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shorUnitCostWei) : shorMint st amt val = none := by
  unfold shorMint
  simp [Nat.not_le_of_lt hUnder]

theorem shor_zero_owner_rejected (st : ContractState) :
    shorAcceptOwner st 0 = none := by
  simp [shorAcceptOwner]
end LeanVerify

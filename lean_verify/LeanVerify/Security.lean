import LeanVerify.Invariants
namespace LeanVerify
theorem assoc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assocMint st amt val = none := by
  simp [assocMint, hLock]

theorem assoc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assocUnitCostWei) : assocMint st amt val = none := by
  unfold assocMint
  simp [Nat.not_le_of_lt hUnder]

theorem assoc_zero_owner_rejected (st : ContractState) :
    assocAcceptOwner st 0 = none := by
  simp [assocAcceptOwner]
end LeanVerify

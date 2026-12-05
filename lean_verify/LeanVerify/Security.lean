import LeanVerify.Invariants
namespace LeanVerify
theorem galileo_galilei_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : galileo_galilei_aiMint st amt val = none := by
  simp [galileo_galilei_aiMint, hLock]

theorem galileo_galilei_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * galileo_galilei_aiUnitCostWei) : galileo_galilei_aiMint st amt val = none := by
  unfold galileo_galilei_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem galileo_galilei_ai_zero_owner_rejected (st : ContractState) :
    galileo_galilei_aiAcceptOwner st 0 = none := by
  simp [galileo_galilei_aiAcceptOwner]
end LeanVerify

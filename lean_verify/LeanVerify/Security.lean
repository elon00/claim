import LeanVerify.Invariants
namespace LeanVerify
theorem claim_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : claimMint st amt val = none := by
  simp [claimMint, hLock]

theorem claim_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * claimUnitCostWei) : claimMint st amt val = none := by
  unfold claimMint
  simp [Nat.not_le_of_lt hUnder]

theorem claim_zero_owner_rejected (st : ContractState) :
    claimAcceptOwner st 0 = none := by
  simp [claimAcceptOwner]
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem quadratix_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quadratix_runMint st amt val = none := by
  simp [quadratix_runMint, hLock]

theorem quadratix_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quadratix_runUnitCostWei) : quadratix_runMint st amt val = none := by
  unfold quadratix_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem quadratix_run_zero_owner_rejected (st : ContractState) :
    quadratix_runAcceptOwner st 0 = none := by
  simp [quadratix_runAcceptOwner]
end LeanVerify

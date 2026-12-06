import LeanVerify.Invariants
namespace LeanVerify
theorem terra_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : terra_runMint st amt val = none := by
  simp [terra_runMint, hLock]

theorem terra_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * terra_runUnitCostWei) : terra_runMint st amt val = none := by
  unfold terra_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem terra_run_zero_owner_rejected (st : ContractState) :
    terra_runAcceptOwner st 0 = none := by
  simp [terra_runAcceptOwner]
end LeanVerify

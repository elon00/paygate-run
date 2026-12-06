import LeanVerify.Invariants
namespace LeanVerify
theorem paygate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paygate_runMint st amt val = none := by
  simp [paygate_runMint, hLock]

theorem paygate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paygate_runUnitCostWei) : paygate_runMint st amt val = none := by
  unfold paygate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem paygate_run_zero_owner_rejected (st : ContractState) :
    paygate_runAcceptOwner st 0 = none := by
  simp [paygate_runAcceptOwner]
end LeanVerify

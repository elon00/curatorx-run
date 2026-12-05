import LeanVerify.Invariants
namespace LeanVerify
theorem curatorx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curatorx_runMint st amt val = none := by
  simp [curatorx_runMint, hLock]

theorem curatorx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curatorx_runUnitCostWei) : curatorx_runMint st amt val = none := by
  unfold curatorx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem curatorx_run_zero_owner_rejected (st : ContractState) :
    curatorx_runAcceptOwner st 0 = none := by
  simp [curatorx_runAcceptOwner]
end LeanVerify

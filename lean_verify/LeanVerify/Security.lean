import LeanVerify.Invariants
namespace LeanVerify
theorem enclavex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : enclavex_runMint st amt val = none := by
  simp [enclavex_runMint, hLock]

theorem enclavex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * enclavex_runUnitCostWei) : enclavex_runMint st amt val = none := by
  unfold enclavex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem enclavex_run_zero_owner_rejected (st : ContractState) :
    enclavex_runAcceptOwner st 0 = none := by
  simp [enclavex_runAcceptOwner]
end LeanVerify

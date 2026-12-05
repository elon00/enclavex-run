import LeanVerify.Correctness
namespace LeanVerify
def enclavex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (enclavex_runMint enclavex_runInit 2 (2 * enclavex_runUnitCostWei)).isSome = true := by decide
example : enclavex_runMint { enclavex_runInit with locked := 2 } 1 enclavex_runUnitCostWei = none := by decide
example : enclavex_runAcceptOwner enclavex_runInit 0 = none := by decide
end LeanVerify

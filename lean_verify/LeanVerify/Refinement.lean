import LeanVerify.Correctness
namespace LeanVerify
def curatorx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curatorx_runMint curatorx_runInit 2 (2 * curatorx_runUnitCostWei)).isSome = true := by decide
example : curatorx_runMint { curatorx_runInit with locked := 2 } 1 curatorx_runUnitCostWei = none := by decide
example : curatorx_runAcceptOwner curatorx_runInit 0 = none := by decide
end LeanVerify

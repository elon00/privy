import LeanVerify.Correctness
namespace LeanVerify
def privyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (privyMint privyInit 2 (2 * privyUnitCostWei)).isSome = true := by decide
example : privyMint { privyInit with locked := 2 } 1 privyUnitCostWei = none := by decide
example : privyAcceptOwner privyInit 0 = none := by decide
end LeanVerify

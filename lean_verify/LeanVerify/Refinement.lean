import LeanVerify.Correctness
namespace LeanVerify
def becqInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (becqMint becqInit 2 (2 * becqUnitCostWei)).isSome = true := by decide
example : becqMint { becqInit with locked := 2 } 1 becqUnitCostWei = none := by decide
example : becqAcceptOwner becqInit 0 = none := by decide
end LeanVerify

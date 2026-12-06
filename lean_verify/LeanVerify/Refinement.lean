import LeanVerify.Correctness
namespace LeanVerify
def rtgsclear_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rtgsclear_kitMint rtgsclear_kitInit 2 (2 * rtgsclear_kitUnitCostWei)).isSome = true := by decide
example : rtgsclear_kitMint { rtgsclear_kitInit with locked := 2 } 1 rtgsclear_kitUnitCostWei = none := by decide
example : rtgsclear_kitAcceptOwner rtgsclear_kitInit 0 = none := by decide
end LeanVerify

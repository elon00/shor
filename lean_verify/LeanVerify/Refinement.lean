import LeanVerify.Correctness
namespace LeanVerify
def shorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shorMint shorInit 2 (2 * shorUnitCostWei)).isSome = true := by decide
example : shorMint { shorInit with locked := 2 } 1 shorUnitCostWei = none := by decide
example : shorAcceptOwner shorInit 0 = none := by decide
end LeanVerify

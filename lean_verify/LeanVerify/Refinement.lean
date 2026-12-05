import LeanVerify.Correctness
namespace LeanVerify
def kadem_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kadem_gateMint kadem_gateInit 2 (2 * kadem_gateUnitCostWei)).isSome = true := by decide
example : kadem_gateMint { kadem_gateInit with locked := 2 } 1 kadem_gateUnitCostWei = none := by decide
example : kadem_gateAcceptOwner kadem_gateInit 0 = none := by decide
end LeanVerify

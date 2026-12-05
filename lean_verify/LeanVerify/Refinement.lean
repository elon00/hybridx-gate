import LeanVerify.Correctness
namespace LeanVerify
def hybridx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hybridx_gateMint hybridx_gateInit 2 (2 * hybridx_gateUnitCostWei)).isSome = true := by decide
example : hybridx_gateMint { hybridx_gateInit with locked := 2 } 1 hybridx_gateUnitCostWei = none := by decide
example : hybridx_gateAcceptOwner hybridx_gateInit 0 = none := by decide
end LeanVerify

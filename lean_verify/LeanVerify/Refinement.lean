import LeanVerify.Correctness
namespace LeanVerify
def spatialx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spatialx_gateMint spatialx_gateInit 2 (2 * spatialx_gateUnitCostWei)).isSome = true := by decide
example : spatialx_gateMint { spatialx_gateInit with locked := 2 } 1 spatialx_gateUnitCostWei = none := by decide
example : spatialx_gateAcceptOwner spatialx_gateInit 0 = none := by decide
end LeanVerify

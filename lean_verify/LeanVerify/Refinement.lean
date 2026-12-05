import LeanVerify.Correctness
namespace LeanVerify
def flamegas_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flamegas_gateMint flamegas_gateInit 2 (2 * flamegas_gateUnitCostWei)).isSome = true := by decide
example : flamegas_gateMint { flamegas_gateInit with locked := 2 } 1 flamegas_gateUnitCostWei = none := by decide
example : flamegas_gateAcceptOwner flamegas_gateInit 0 = none := by decide
end LeanVerify

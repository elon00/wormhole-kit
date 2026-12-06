import LeanVerify.Correctness
namespace LeanVerify
def wormhole_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wormhole_kitMint wormhole_kitInit 2 (2 * wormhole_kitUnitCostWei)).isSome = true := by decide
example : wormhole_kitMint { wormhole_kitInit with locked := 2 } 1 wormhole_kitUnitCostWei = none := by decide
example : wormhole_kitAcceptOwner wormhole_kitInit 0 = none := by decide
end LeanVerify

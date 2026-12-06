import LeanVerify.Invariants
namespace LeanVerify
theorem wormhole_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wormhole_kitMint st amt val = none := by
  simp [wormhole_kitMint, hLock]

theorem wormhole_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wormhole_kitUnitCostWei) : wormhole_kitMint st amt val = none := by
  unfold wormhole_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem wormhole_kit_zero_owner_rejected (st : ContractState) :
    wormhole_kitAcceptOwner st 0 = none := by
  simp [wormhole_kitAcceptOwner]
end LeanVerify

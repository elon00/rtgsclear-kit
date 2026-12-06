import LeanVerify.Invariants
namespace LeanVerify
theorem rtgsclear_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rtgsclear_kitMint st amt val = none := by
  simp [rtgsclear_kitMint, hLock]

theorem rtgsclear_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rtgsclear_kitUnitCostWei) : rtgsclear_kitMint st amt val = none := by
  unfold rtgsclear_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem rtgsclear_kit_zero_owner_rejected (st : ContractState) :
    rtgsclear_kitAcceptOwner st 0 = none := by
  simp [rtgsclear_kitAcceptOwner]
end LeanVerify

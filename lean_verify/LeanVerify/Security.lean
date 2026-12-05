import LeanVerify.Invariants
namespace LeanVerify
theorem mirage_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mirage_kitMint st amt val = none := by
  simp [mirage_kitMint, hLock]

theorem mirage_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mirage_kitUnitCostWei) : mirage_kitMint st amt val = none := by
  unfold mirage_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem mirage_kit_zero_owner_rejected (st : ContractState) :
    mirage_kitAcceptOwner st 0 = none := by
  simp [mirage_kitAcceptOwner]
end LeanVerify

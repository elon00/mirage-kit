import LeanVerify.Correctness
namespace LeanVerify
def mirage_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mirage_kitMint mirage_kitInit 2 (2 * mirage_kitUnitCostWei)).isSome = true := by decide
example : mirage_kitMint { mirage_kitInit with locked := 2 } 1 mirage_kitUnitCostWei = none := by decide
example : mirage_kitAcceptOwner mirage_kitInit 0 = none := by decide
end LeanVerify

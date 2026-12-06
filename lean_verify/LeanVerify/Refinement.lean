import LeanVerify.Correctness
namespace LeanVerify
def aardvark_payload_snifferInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aardvark_payload_snifferMint aardvark_payload_snifferInit 2 (2 * aardvark_payload_snifferUnitCostWei)).isSome = true := by decide
example : aardvark_payload_snifferMint { aardvark_payload_snifferInit with locked := 2 } 1 aardvark_payload_snifferUnitCostWei = none := by decide
example : aardvark_payload_snifferAcceptOwner aardvark_payload_snifferInit 0 = none := by decide
end LeanVerify

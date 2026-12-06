import LeanVerify.Invariants
namespace LeanVerify
theorem aardvark_payload_sniffer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aardvark_payload_snifferMint st amt val = none := by
  simp [aardvark_payload_snifferMint, hLock]

theorem aardvark_payload_sniffer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aardvark_payload_snifferUnitCostWei) : aardvark_payload_snifferMint st amt val = none := by
  unfold aardvark_payload_snifferMint
  simp [Nat.not_le_of_lt hUnder]

theorem aardvark_payload_sniffer_zero_owner_rejected (st : ContractState) :
    aardvark_payload_snifferAcceptOwner st 0 = none := by
  simp [aardvark_payload_snifferAcceptOwner]
end LeanVerify

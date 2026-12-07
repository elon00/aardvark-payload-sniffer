import LeanVerify.State
namespace LeanVerify
def aardvark_payload_snifferMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * aardvark_payload_snifferUnitCostWei then none
  else if st.totalSupply + amount > aardvark_payload_snifferMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def aardvark_payload_snifferAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify

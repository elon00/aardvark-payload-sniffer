import LeanVerify.Security
namespace LeanVerify
theorem aardvark_payload_sniffer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : aardvark_payload_snifferMint st amt val = some st') :
    st'.totalSupply <= aardvark_payload_snifferMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold aardvark_payload_snifferMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem aardvark_payload_sniffer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : aardvark_payload_snifferMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold aardvark_payload_snifferMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

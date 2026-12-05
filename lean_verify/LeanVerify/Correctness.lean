import LeanVerify.Security
namespace LeanVerify
theorem algobharat_agent_identity_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : algobharat_agent_identity_aiMint st amt val = some st') :
    st'.totalSupply <= algobharat_agent_identity_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold algobharat_agent_identity_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem algobharat_agent_identity_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : algobharat_agent_identity_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold algobharat_agent_identity_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

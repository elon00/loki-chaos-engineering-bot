import LeanVerify.Security
namespace LeanVerify
theorem loki_chaos_engineering_bot_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : loki_chaos_engineering_botMint st amt val = some st') :
    st'.totalSupply <= loki_chaos_engineering_botMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold loki_chaos_engineering_botMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem loki_chaos_engineering_bot_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : loki_chaos_engineering_botMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold loki_chaos_engineering_botMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

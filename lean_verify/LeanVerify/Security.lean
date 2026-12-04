import LeanVerify.Invariants
namespace LeanVerify
theorem summitx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : summitxMint st amt val = none := by
  simp [summitxMint, hLock]

theorem summitx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * summitxUnitCostWei) : summitxMint st amt val = none := by
  unfold summitxMint
  simp [Nat.not_le_of_lt hUnder]

theorem summitx_zero_owner_rejected (st : ContractState) :
    summitxAcceptOwner st 0 = none := by
  simp [summitxAcceptOwner]
end LeanVerify

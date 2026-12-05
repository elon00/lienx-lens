import LeanVerify.Invariants
namespace LeanVerify
theorem lienx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lienx_lensMint st amt val = none := by
  simp [lienx_lensMint, hLock]

theorem lienx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lienx_lensUnitCostWei) : lienx_lensMint st amt val = none := by
  unfold lienx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem lienx_lens_zero_owner_rejected (st : ContractState) :
    lienx_lensAcceptOwner st 0 = none := by
  simp [lienx_lensAcceptOwner]
end LeanVerify

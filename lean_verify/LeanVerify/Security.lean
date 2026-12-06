import LeanVerify.Invariants
namespace LeanVerify
theorem zkhom_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkhom_lensMint st amt val = none := by
  simp [zkhom_lensMint, hLock]

theorem zkhom_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkhom_lensUnitCostWei) : zkhom_lensMint st amt val = none := by
  unfold zkhom_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkhom_lens_zero_owner_rejected (st : ContractState) :
    zkhom_lensAcceptOwner st 0 = none := by
  simp [zkhom_lensAcceptOwner]
end LeanVerify

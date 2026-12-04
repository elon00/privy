import LeanVerify.Invariants
namespace LeanVerify
theorem privy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privyMint st amt val = none := by
  simp [privyMint, hLock]

theorem privy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privyUnitCostWei) : privyMint st amt val = none := by
  unfold privyMint
  simp [Nat.not_le_of_lt hUnder]

theorem privy_zero_owner_rejected (st : ContractState) :
    privyAcceptOwner st 0 = none := by
  simp [privyAcceptOwner]
end LeanVerify

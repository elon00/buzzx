import LeanVerify.Invariants
namespace LeanVerify
theorem buzzx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : buzzxMint st amt val = none := by
  simp [buzzxMint, hLock]

theorem buzzx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * buzzxUnitCostWei) : buzzxMint st amt val = none := by
  unfold buzzxMint
  simp [Nat.not_le_of_lt hUnder]

theorem buzzx_zero_owner_rejected (st : ContractState) :
    buzzxAcceptOwner st 0 = none := by
  simp [buzzxAcceptOwner]
end LeanVerify

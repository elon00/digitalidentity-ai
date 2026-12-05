import LeanVerify.Invariants
namespace LeanVerify
theorem digitalidentity_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : digitalidentity_aiExecute st n c sig = none := by
  simp [digitalidentity_aiExecute, hP]

theorem digitalidentity_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    digitalidentity_aiExecute st n c false = none := by
  simp [digitalidentity_aiExecute]

theorem digitalidentity_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : digitalidentity_aiExecute st n c sig = none := by
  unfold digitalidentity_aiExecute
  rw [hSeen]
  simp
end LeanVerify

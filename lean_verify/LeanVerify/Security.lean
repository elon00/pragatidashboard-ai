import LeanVerify.Invariants
namespace LeanVerify
theorem pragatidashboard_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : pragatidashboard_aiExecute st n c sig = none := by
  simp [pragatidashboard_aiExecute, hP]

theorem pragatidashboard_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    pragatidashboard_aiExecute st n c false = none := by
  simp [pragatidashboard_aiExecute]

theorem pragatidashboard_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : pragatidashboard_aiExecute st n c sig = none := by
  unfold pragatidashboard_aiExecute
  rw [hSeen]
  simp
end LeanVerify

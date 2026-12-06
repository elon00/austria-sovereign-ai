import LeanVerify.Invariants
namespace LeanVerify
theorem austria_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : austria_sovereign_aiExecute st n c sig = none := by
  simp [austria_sovereign_aiExecute, hP]

theorem austria_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    austria_sovereign_aiExecute st n c false = none := by
  simp [austria_sovereign_aiExecute]

theorem austria_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : austria_sovereign_aiExecute st n c sig = none := by
  unfold austria_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

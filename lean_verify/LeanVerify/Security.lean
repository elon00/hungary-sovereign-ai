import LeanVerify.Invariants
namespace LeanVerify
theorem hungary_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : hungary_sovereign_aiExecute st n c sig = none := by
  simp [hungary_sovereign_aiExecute, hP]

theorem hungary_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    hungary_sovereign_aiExecute st n c false = none := by
  simp [hungary_sovereign_aiExecute]

theorem hungary_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : hungary_sovereign_aiExecute st n c sig = none := by
  unfold hungary_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

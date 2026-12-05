-- Grounded in digitalidentity-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def digitalidentity_aiQuotaCap : Nat := 10000
def digitalidentity_aiEpochUnit : Nat := 100000
inductive DigitalidentityAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify

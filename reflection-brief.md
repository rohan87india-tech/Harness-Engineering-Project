# Reflection Brief: Harness Engineering with Claude and Claude Code

> **Incomplete until populated from your own runs.** Copy the exact `reflection-brief-template.md` from the capstone folder here and answer every question. The prompts below are an evidence checklist, not a replacement for the course template.

## System 1: Agentic loop
- Run ID and `system1/runs/.../summary.md`:
- Specific routed/escalated claim and evidence:
- Trace showing `stop_reason=tool_use` followed by `end_turn`:
- File/function controlling termination and anti-pattern avoided:
- What the 30-test suite guarantees beyond this run:

## System 2: Context strategy
- Run ID and `system2/runs/.../budget.json`:
- Raw tokens, assembled tokens and calculated percentage reduction:
- `eval.jsonl` correct count (target >=5/6):
- `eval_control.jsonl` regression case:
- Summarized vs verbatim-preserved facts and position-aware rationale:
- What the 30-test suite guarantees beyond this run:

## System 3: Claude Code configuration
- `system3/validator.log` result and exit status:
- Root and nested CLAUDE.md and @path imports:
- Path-scoped glob rules, /review command and forked read-only skill:
- Why glob-scoped rules instead of directory-level CLAUDE.md:
- What the 35-test suite guarantees beyond validation:

## System 4: Layer 3 orchestration
- `system4/run.log` shift and filtered defects vs warm total:
- `system4/state-size.txt` bytes (target <~5 KB):
- `system4/shift_scratchpad.jsonl` entry:
- Resume-vs-fresh staleness threshold, named code location:
- Fork isolation and crash recovery, cited artifact:
- What the 33-test suite guarantees beyond this run:

## Cross-system synthesis
- Model vs harness vs orchestration: cite named files from the four solutions.
- Deterministic enforcement vs prompt guidance: give one actual example of each.
- Within-conversation token compression vs cross-shift state: cite token counts and hot-state bytes.
- Trade-offs, failure modes, and a domain adaptation (optional: utilities operations).

## Evidence verification
Record actual `pytest` pass/skip/fail counts from each `systemN/tests.log`. Do not claim success if a log failed or is absent.

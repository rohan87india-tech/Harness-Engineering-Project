#!/usr/bin/env bash
set -u
ROOT="${COURSE_ROOT:-/voc/work/py3.13-exercises-and-project}"
OUT="$(cd "$(dirname "$0")" && pwd)"
if [ -f /voc/data/py313-venv/bin/activate ]; then source /voc/data/py313-venv/bin/activate; fi
python --version > "$OUT/environment.txt" 2>&1
folders=(
"Build a Claims Intake Agent with a stop_reason-Driven Loop/exercises/03-dynamic-decomposition/solution"
"Engineer a Long-Conversation Context Strategy for a Retail Support Copilot/04-assemble-and-locate/solution"
"Configure Claude Code for a Multi-Surface Monorepo Team/04-plan-mode-and-explore-decision-doc/solution"
"Build a Multi-Shift Quality Monitoring System with Claude Orchestration/04-fork-scratchpad/solution"
)
for idx in 0 1 2 3; do
 n=$((idx+1)); d="$ROOT/${folders[$idx]}"; o="$OUT/system$n";mkdir -p "$o"
 if [ ! -d "$d" ]; then echo "Missing solution: $d" > "$o/STATUS.txt";continue;fi
 (cd "$d" && pytest tests/ -v) > "$o/tests.log" 2>&1;echo "pytest exit code: $?" > "$o/STATUS.txt"
done
s1="$ROOT/${folders[0]}";s2="$ROOT/${folders[1]}";s3="$ROOT/${folders[2]}";s4="$ROOT/${folders[3]}"
if [ -d "$s1" ]; then
 (cd "$s1" && python -m claims_intake.run --all) > "$OUT/system1/run.log" 2>&1;echo "run exit code: $?" >> "$OUT/system1/STATUS.txt"
 (cd "$s1" && find runs -type f \( -name 'summary.md' -o -name '*.jsonl' \) -print 2>/dev/null | sort | tail -30) > "$OUT/system1/run-file-index.txt"
 (cd "$s1" && find runs -name summary.md -type f -print0 2>/dev/null | xargs -0 -r -I{} cp --parents '{}' "$OUT/system1/")
 (cd "$s1" && find runs -path '*/traces/*' -type f -print -quit 2>/dev/null | while read -r f; do cp --parents "$f" "$OUT/system1/"; done)
fi
if [ -d "$s2" ]; then
 (cd "$s2" && python -m retail_context.run --all) > "$OUT/system2/run.log" 2>&1;echo "run exit code: $?" >> "$OUT/system2/STATUS.txt"
 (cd "$s2" && find runs -type f \( -name budget.json -o -name eval.jsonl -o -name eval_control.jsonl \) -print0 2>/dev/null | xargs -0 -r -I{} cp --parents '{}' "$OUT/system2/")
 (cd "$s2" && pytest tests/ -v) > "$OUT/system2/tests.log" 2>&1;echo "post-run pytest exit code: $?" >> "$OUT/system2/STATUS.txt"
fi
if [ -d "$s3" ]; then
 (cd "$s3" && python -m ecommerce_team_config .) > "$OUT/system3/validator.log" 2>&1;echo "validator exit code: $?" >> "$OUT/system3/STATUS.txt"
 (cd "$s3" && find . -name CLAUDE.md -o -path './.claude/rules/*' -o -path './.claude/commands/*' -o -path './.claude/skills/*' | sort) > "$OUT/system3/config-index.txt"
 (cd "$s3" && find . -name CLAUDE.md -type f -print0 | xargs -0 -r -I{} cp --parents '{}' "$OUT/system3/")
 (cd "$s3" && [ ! -d .claude ] || cp -R .claude "$OUT/system3/")
fi
if [ -d "$s4" ]; then
 (cd "$s4" && python -c "import json; from pathlib import Path; from shift_monitor.warm import WarmStore; w=WarmStore(Path('data/warm.sqlite')); w.initialize(); w.insert_many(json.load(open('fixtures/defects.json')))" ) > "$OUT/system4/seed.log" 2>&1;echo "seed exit code: $?" >> "$OUT/system4/STATUS.txt"
 (cd "$s4" && python -m shift_monitor run-shift --shift C --warm-db data/warm.sqlite --since 2026-04-01T00:00:00Z --recorded-response fixtures/recorded_responses/shift_C_2026-04-30.json) > "$OUT/system4/run.log" 2>&1;echo "shift exit code: $?" >> "$OUT/system4/STATUS.txt"
 (cd "$s4" && if [ -f data/hot_state.json ];then wc -c data/hot_state.json;cp data/hot_state.json "$OUT/system4/";fi; if [ -f data/shift_scratchpad.jsonl ];then cp data/shift_scratchpad.jsonl "$OUT/system4/";fi) > "$OUT/system4/state-size.txt"
fi
printf 'Evidence collection complete. Inspect STATUS.txt and logs; failures are not passing evidence.\n'

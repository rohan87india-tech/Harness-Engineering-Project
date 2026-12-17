# Harness Engineering with Claude and Claude Code: evidence package

This is an **execution and submission scaffold**, not a completed capstone. The reference solution directories and actual test/run evidence were not supplied and are not fabricated. Run the included collection script inside the Vocareum workspace. It reads the provided reference implementations without editing them and captures logs and artifacts in the four system folders.

## Steps
1. Extract this ZIP into a writable directory in the Vocareum workspace.
2. Activate the Python environment: `source /voc/data/py313-venv/bin/activate`.
3. Run: `bash collect_evidence.sh` from the extracted directory.
4. Review `system1/` to `system4/` and complete `reflection-brief.md` using the actual output. Replace it with the exact course reflection template if available.
5. Repackage only the four system folders and `reflection-brief.md` for submission. Never include keys.

The collector uses the course path `/voc/work/py3.13-exercises-and-project`. If the workspace uses another root, set `COURSE_ROOT` first. API-based runs may incur charges. The collector does not print secrets.

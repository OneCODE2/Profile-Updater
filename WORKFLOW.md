# WORKFLOW

Use this sequence for non-trivial tasks to keep code and architecture strong.

## 0) Preflight (always)

1. Read `instruction.md`.
2. Read `execution.md`.
3. Run `pnpm run verify:skills`.
4. Apply:
   - `.cursor/rules/karpathy-guidelines.mdc`
   - `.agents/skills/karpathy-guidelines/SKILL.md`
   - `.agents/skills/ponytail/SKILL.md` in full mode

## 1) Design and planning

1. Brainstorm and clarify requirements, constraints, and acceptance criteria.
2. Propose 2-3 implementation options with trade-offs.
3. Pick the smallest complete design that solves the real problem.
4. Write an implementation plan before substantial edits.

## 2) Implementation

1. For bug fixes, reproduce first with a failing check/test when practical.
2. Fix the root cause, not symptoms.
3. Make the smallest complete change.
4. Do not refactor unrelated code.
5. Reuse existing code and dependencies before adding anything new.

## 3) Verification

1. Run narrow tests first, then broader checks if needed.
2. Run lint/type/build checks relevant to touched files.
3. Confirm no unintended diff noise.
4. Report exact commands and actual outcomes only.

## 4) Quality gates before completion

1. Perform a focused code review for correctness, security, and maintainability.
2. Confirm architecture impact on callers, tests, fixtures, config, and exports.
3. End with:
   - what was skipped or not checked
   - remaining risk and assumptions

## Default execution style

- Root cause over symptom fixes.
- Smallest complete change only.
- Failing check/repro first if needed.
- No unrelated refactors.

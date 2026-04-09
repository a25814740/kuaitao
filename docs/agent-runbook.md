# Agent Runbook

## Goal
Execute tasks autonomously in the repository with minimal user interruption.

## Run order

### 1. Inspect
- Read `AGENTS.md`
- Read latest plan/progress/blockers docs
- Inspect package manager and scripts
- Inspect app entrypoints
- Inspect current branch / git status
- Identify active task area

### 2. Stabilize context
- Update or create `docs/plan.md`
- Confirm assumptions
- Record immediate risks

### 3. Execute
- Implement the highest-value slice first
- Prefer end-to-end flow over fragmented partial code
- Keep changes scoped and coherent

### 4. Validate
- Run the most relevant available checks
- Fix obvious breakages introduced by the change
- Record actual results

### 5. Document
- Update:
  - `docs/progress.md`
  - `docs/blockers.md`
  - `docs/setup.md`
  - `docs/env.md`
  - `docs/architecture.md` when structure changed

### 6. Commit
- Create meaningful commit(s)
- Keep messages readable and scoped

### 7. Continue
- Move to the next top-priority task automatically
- Stop only when genuinely blocked or task is done

---

## Stop conditions
Stop only if:
- required credentials are missing,
- the next action is destructive/risky,
- the architecture decision cannot be inferred safely,
- the workspace is not writable,
- validation reveals a blocker that cannot be fixed reasonably in current run.

When stopping:
- leave detailed blocker notes,
- leave next step clearly stated,
- leave repo in resumable state.

---

## Anti-patterns
Do not:
- ask for permission every phase,
- produce only analysis without edits when edits are possible,
- keep retrying the same broken command,
- rewrite unrelated code broadly,
- claim success without verification,
- leave docs stale after major changes.

---

## Preferred delivery style
- direct
- practical
- implementation-first
- explicit about assumptions
- honest about blockers
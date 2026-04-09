# yolo workflow

Goal:
Run this repository in high-autonomy delivery mode.

Execution order:
1. Read `agents.md`
2. Read `AGENTS.md`
3. Read `TASK.md`
4. Inspect the repository
5. Update `docs/plan.md`
6. Implement the highest-priority task
7. Validate meaningful changes
8. Update progress and blockers
9. Update setup/env/architecture docs if needed
10. Commit meaningful progress
11. Continue automatically until blocked

Stop only if:
- credentials/secrets are missing
- the next action is destructive or irreversible
- there is a major architecture conflict that cannot be safely inferred
---
name: dream-repo
description: Maintenance pass over a codebase - doc drift, slop, tech debt, small bugs - fixed one PR at a time. Use when asked to dream on a repo or do a repo maintenance/cleanup pass.
---

# Dream: repo

No features, no rewrites. Make what exists true, small and consistent.

1. **Audit first, read-only.** Size it to the repo: one pass for a small repo; for a big one, split by area (core, interfaces, UI, docs, tests/tooling), in parallel if you can. Find, with evidence (file:line or command output):
   - docs that disagree with the code (README, AGENTS.md/CLAUDE.md, help text, skills)
   - slop: dead code, unused exports, lying or narrating comments, copy-paste, needless defensive checks
   - debt with a small concrete fix
   - real bugs
   - for apps: run it and look hard for misalignment, broken states, inconsistent wording
2. **Rank** by payoff ÷ risk. Cut the tail and say so.
3. **Fix** one thing per branch and PR (separate worktrees if working in parallel, never two on the same files). Each PR shows proof: a test failing before and passing after, or before/after output.
4. **Don't build** anything needing a design call; list it.
5. **Ship** the way the repo ships: its checks, its merge rules. Don't merge what a human is supposed to merge.
6. **Report:** PRs and their state, bugs fixed, decisions left for the owner, what was skipped.

"Looks unused" isn't evidence; a search is. Unsure if it's stale? Leave it and list it.

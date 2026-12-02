---
name: dream
description: Maintenance ("dreaming") pass over agent memory or a codebase. Use when asked to dream, do a dreaming or maintenance pass, tidy memory, or sweep a repo for doc drift, slop and tech debt.
---

# Dream

A dream is an offline cleanup pass: no new features, only making what exists true, small and consistent. Pick the target from the request; with none named, do memory, then the current repo.

## Memory

Work in the agent's memory directory (for Claude Code, the `memory/` dir and its `MEMORY.md` index).

1. **Orient.** Read the index and every memory file. Note each one's date.
2. **Check against reality.** For anything that names a PR, branch, file, flag, version or "open/pending" state, check it (`gh pr view`, `git log`, `ls`). Merged or gone means it is history, not memory.
3. **Consolidate.**
   - Merge duplicates and near-duplicates into one file; keep the clearest wording.
   - Retire memories whose work is done; keep only the lasting lesson, folded into a related file.
   - Fix facts that changed; convert relative dates to absolute.
   - Delete what the repo, its docs or git history already record.
4. **Prune the index.** One line per file, every file listed, no dead entries, no broken `[[links]]`.
5. **Report.** Counts before and after, then one line per merge, retirement and correction.

Never invent a memory, and never delete user feedback (how they want you to work) unless it's superseded by newer feedback.

## Repo

1. **Audit first, read-only.** Split the repo by area (core, interfaces, UI, docs, tests/tooling). For each, list findings ranked by payoff ÷ risk:
   - docs that disagree with the code (README, AGENTS.md/CLAUDE.md, help text, skills)
   - slop: dead code, unused exports, stale comments, narrating comments, copy-paste, needless defensive checks
   - tech debt with a concrete, small fix
   - real bugs found along the way
   - for UIs, an adversarial look at the running app: misalignment, broken states, inconsistent wording
2. **Fix.** One fix per branch and PR, each in its own worktree; never bundle. Parallel agents split by file ownership, never two on the same files. Each fix shows the check that proves it (test, before/after output, screenshot).
3. **Skip** rewrites, new features, style churn and anything needing a design call; list those for the owner instead.
4. **Ship** the way the repo ships (its checks, its merge and release rules). Don't merge what the repo's rules say a human merges.
5. **Report.** PRs made and their state, bugs fixed, and the design calls left for the owner.

## Rules

- Findings must cite evidence (file:line, command output). "Looks unused" isn't evidence; a search is.
- When unsure whether something is stale, check; if still unsure, leave it and list it.
- Keep the pass bounded. Say what was skipped rather than silently truncating.

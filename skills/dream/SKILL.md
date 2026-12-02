---
name: dream
description: Cleanup pass ("dreaming") over a repo and the agent's memory - delete slop, simplify, fix doc drift, cheap CI wins - in small proven PRs. Use when asked to dream, or for a maintenance or cleanup pass.
---

# Dream

Clean up; don't build. The goal is less: less code, fewer moving parts, fewer stale words. Agents rarely delete, so lean hard toward deleting.

## Repo

1. **Hunt, read-only.** Every finding needs evidence (file:line, a search, command output). Look for:
   - **Slop:** dead code, unused exports and deps, lying or narrating comments, copy-paste, needless defensive checks, wrappers that add nothing.
   - **Simplifications:** a layer with one caller, a config nobody sets, three ways to do one thing, code a library or the platform already does.
   - **Doc drift:** README, AGENTS.md/CLAUDE.md, help text and skills that disagree with the code.
   - **Cheap CI wins:** missing caches, serial jobs that could run in parallel, steps that check nothing, flaky tests, slow tests that can be fast, a missing check that keeps biting.
   - **Test clutter:** unit tests that pin implementation details, mock everything, duplicate each other or never fail. Delete them, or replace a pile of them with one QA-style check of the real thing (smoke run, end-to-end flow, screenshot pass).
   - **Real bugs** you trip over.
2. **Pick ~10.** Rank by payoff ÷ risk; list the rest.
3. **Fix each in its own PR.** One change per PR, with proof the way QA would check it: run the real thing (the app, the CLI, the CI job) before and after and show it. Checks green, but a passing unit test alone isn't proof. Big repo: parallel agents in separate worktrees, never two on the same files, and heavy jobs (test suites, builds, hook-running pushes, screenshot runs) one at a time across all of them behind a shared lock.
4. **Skip** rewrites, features and anything needing a design call; list those for the owner.
5. **Ship** the way the repo ships. Don't merge what a human is meant to merge.

## Memory

If the agent keeps memory (e.g. Claude Code's `memory/` dir and `MEMORY.md`):
- Check every "open/pending/PR #" claim against reality; merged or gone means delete it, keeping only a lasting lesson.
- Merge duplicates, fix stale facts, use absolute dates, drop what the repo already records.
- Keep the index short: one line per memory, no dead entries.
- Never delete the user's feedback on how to work unless newer feedback replaces it.

## Report

PRs and their state, what got deleted (lines and files), bugs fixed, memory changes, and the list of decisions and skipped findings for the owner.

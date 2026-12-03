---
name: dream
description: Cleanup pass ("dreaming") over a repo and the agent's memory - delete, simplify, fix drift, cheap CI wins. Use when asked to dream or for a maintenance or cleanup pass.
---

# Dream

The goal is less: less code, fewer moving parts, fewer stale words. A pass that adds more lines than it removes failed. Bug hunting is not the job; fix a bug only if you trip over it.

## Repo

1. **Hunt.** For each candidate ask first "can this go?", then "can this be simpler?". Evidence for each (a search, file:line, output).
   - dead code, unused exports, deps, flags and configs
   - layers with one caller, several ways to do one thing, code the platform already does
   - comments and docs that lie, narrate or repeat the code
   - tests that pin implementation, mock everything, duplicate others or never fail
   - CI: no cache, serial jobs, steps that check nothing, flaky or slow tests
2. **Pick at most 10**, biggest removal for least risk first. If only removals that need the owner's call are left, stop and report them; a short pass is fine.
3. **One PR each.** Prove it by running the real thing (app, CLI, CI job) before and after. Add a test only for a real bug.
4. **Finish clean:** checks green on the main branch, shipped the way the repo ships.

Keep it to one agent unless asked. If you fan out, split by files and run heavy jobs (test suites, builds, pushes with hooks) one at a time.

## Memory

If the agent keeps memory: verify every "open/pending" claim and delete what's done, merge duplicates, fix stale facts, keep the index one line per entry. Keep the user's feedback on how to work unless newer feedback replaces it.

## Report

Net lines removed, PRs, memory changes, and at most 5 decisions for the owner, ranked.

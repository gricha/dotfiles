---
name: dream-memory
description: Clean up the agent's saved memory. Use when asked to dream, do a memory dreaming or maintenance pass, or tidy memory.
---

# Dream: memory

Find the memory store (Claude Code: `~/.claude/projects/<project>/memory/` with a `MEMORY.md` index; other agents: their memory file or dir, else ask).

1. **Read everything.** The index and every memory. Note dates.
2. **Check against reality.** Anything naming a PR, branch, file, flag, version or "open/pending" state: check it (`gh pr view`, `git log`, `ls`). Merged or gone means history, not memory.
3. **Consolidate.**
   - Merge duplicates into one file, clearest wording wins.
   - Retire finished work; fold any lasting lesson into a related memory.
   - Fix changed facts; make relative dates absolute.
   - Drop what the repo, its docs or git history already record.
4. **Fix the index.** One line per memory, nothing missing, no dead entries or broken links.
5. **Report.** Count before/after, one line per merge, retirement and fix, and what you left alone because you weren't sure.

Never invent memories. Never delete the user's feedback on how to work unless newer feedback replaces it.

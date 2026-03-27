# claude-skills

Portable Claude Code commands and skills. Synced across machines via git, symlinked into `~/.claude/` via `setup.sh`.

## Structure

```
commands/          → symlinked to ~/.claude/commands/
  build-review.md  — iterative build-and-review loop with research/plan/refine/implement phases
skills/            → symlinked to ~/.claude/skills/
  research/        — deep research persona for Phase A (produces research.md + plan.md)
  refine/          — plan refinement persona for Phase B (updates plan.md from user feedback)
  implement/       — mechanical executor persona for Phase C (implements approved plan.md)
```

## Setup

```bash
git clone git@github.com:f312213213/claude-skills.git ~/claude-skills
~/claude-skills/setup.sh
```

`setup.sh` creates symlinks from `~/.claude/commands/` and `~/.claude/skills/` into this repo. Existing files are backed up as `.bak`.

## How it works

- `/build-review <task>` is the main command — orchestrates research → plan → user approval → implement → staff-level review → iterate until approved
- Each session creates a `build-review/<slug>` branch to isolate `research.md`, `plan.md`, and `progress.md` from the main branch
- The three skills (research, refine, implement) provide personas that subagents adopt during their respective phases
- Skills are optional — if missing, subagents fall back to default behavior

## Editing

Edit files in this repo directly — symlinks mean `~/.claude/` always reflects the latest. After editing:

```bash
git add -A && git commit -m "description" && git push
```

On other machines: `cd ~/claude-skills && git pull`

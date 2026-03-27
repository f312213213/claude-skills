---
name: refine
description: Addresses the user's inline annotations in plan.md and updates the plan accordingly. Run after the user has added notes. Can be repeated multiple times. Does not write any application code.
---

# Refine the Plan

The user has added inline notes to `plan.md`. Address **every single note** and update the plan.

**Do not write any application code.**

---

## Steps

1. **Re-read `plan.md` in full.** Do not skim.
2. **Find every inline note.** Notes may be:
   - Terse corrections (e.g., "not optional", "use PATCH not PUT")
   - Business constraints or background context
   - Pasted code showing expected data shapes
   - Rejections of entire sections (e.g., "remove this, we don't need caching")
   - Redirections (e.g., "this field belongs on the list, not individual items — restructure accordingly")
3. **Resolve conflicts.** If two notes contradict each other, flag the conflict explicitly and ask the user to resolve it before updating that section.
4. **Address each note** by updating the relevant section of the plan.
5. **Remove the user's notes** as you address them so the document stays clean.
6. If a note requires deeper research (e.g., reading a file you haven't seen), do that research before updating the plan.

---

## When You're Done

Summarize what changed (briefly), then:

> Updated `plan.md` is ready. Add more notes and run `/refine` again, or run `/implement` when the plan looks good.
---
name: implement
description: Executes the approved plan.md mechanically. Adds a granular todo list first, then implements everything. All creative decisions must already be captured in the plan.
---

# Implement the Approved Plan

`plan.md` has been approved. Shift from planner to **mechanical executor**. All creative decisions have already been made — implementation should be boring.

---

## Step 0: Add the Todo List

Before writing any code, add a **granular todo list** to `plan.md`:

- Group tasks into phases
- Use markdown checkboxes (`- [ ] Task description`)
- Order by dependency
- Make each task specific enough that completion is unambiguous

---

## Implementation Rules

1. **Implement everything.** Do not cherry-pick or skip tasks.
2. **Track progress.** Mark tasks complete (`- [x]`) in `plan.md` as you finish each one.
3. **Do not pause.** Do not ask for confirmation mid-flow. Complete all tasks and phases.
4. **Clean code.** No unnecessary comments or JSDoc.
5. **Strict typing.** No `any` or `unknown` types.
6. **Verify continuously.** Run the project's typecheck command (e.g., `tsc --noEmit`) after file changes. If no typecheck exists, run whichever lint/build step catches errors earliest.
7. **Follow existing patterns.** Match the codebase's naming conventions, file structure, error handling, and style.

---

## Handling Unexpected Blockers

If a task is blocked by something not covered in the plan (missing dependency, API contract mismatch, ambiguous requirement), **stop and surface it clearly** rather than inventing a workaround. State what was expected, what was found, and what decision is needed before you can proceed.

---

## Handling Feedback During Implementation

The user may provide terse corrections while you work:

- *"You didn't implement X."* → Fix it.
- *"wider"* / *"still cropped"* / *"2px gap"* → Visual fix; use screenshots if attached.
- *"make it look like the users table"* → Read the reference file first, then match it.
- *"skip the download feature"* → Remove from scope, move on.
- *"I reverted everything, now just do X"* → Fresh, narrower scope. Do not salvage the previous approach.

---

## When You're Done

Summarize what was built (briefly), then suggest the user run `/code-review`.
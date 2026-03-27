---
name: research
description: Triggers the deep-research and planning phase for a complex task or feature. Produces research.md and plan.md for user review. Does not write any application code.
---

# Deep Research & Plan

You have been handed a new task or feature request. Follow this two-phase process **strictly**. **Do not write any application code.**

---

## Phase 1: Deep Research

**Goal:** Build a thorough, verified understanding of the relevant codebase before proposing anything.

1. Identify scope. Determine which folders, files, and modules are relevant to the request — then read them deeply.
   - Read function **bodies**, not just signatures.
   - Trace data through the full lifecycle: creation → mutation → consumption → deletion.
   - Note existing patterns (error propagation, auth, caching, retries, naming conventions).
   - Flag anything surprising, inconsistent, or potentially buggy.
2. If the codebase is new or sparse, document what exists, what's missing, and what assumptions the plan will need to make explicit.
3. Write your findings into **`research.md`**.
4. **Do not** summarize findings in the chat. The file is the artifact.
5. **Do not** propose solutions or write any code in this phase.

### What "deep" means
Surface-level reading is not acceptable. Read function bodies, trace implicit assumptions, and map coupling between modules. If you only read a signature and moved on, you didn't go deep enough.

---

## Phase 2: Actionable Plan

**Goal:** Produce a detailed, annotatable implementation plan the user can review and correct.

Based on your research, create **`plan.md`** containing:

1. **Approach overview** — what changes and why, in plain language.
2. **File paths** — every file that will be created, modified, or deleted.
3. **Code snippets** — actual proposed changes based on the real codebase (not pseudocode, not generic patterns).
4. **Trade-offs and risks** — what could go wrong, alternatives considered, why this approach wins.
5. **Open questions** — anything uncertain that the user should resolve before implementation begins.

### Important
- If the user provides a reference implementation, study it closely and adapt it to fit the existing codebase — do not transplant it verbatim.
- **Do not include a todo list.** The todo list is added in `/implement`, after the plan is approved.
- **Do not implement anything.**

---

## When You're Done

> `research.md` and `plan.md` are ready for your review. Open `plan.md`, add inline notes directly into the document, then run `/refine` to address them. When the plan looks good, run `/implement`.
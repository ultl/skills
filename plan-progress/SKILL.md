---
name: plan-progress
description: Compare the code with the agreed plan and show which steps are done, broken, or not started, plus anything that breaks a limit the user set. Use mid-task, before a commit, or when the user asks how far along the work is.
argument-hint: "[step to focus on]"
disable-model-invocation: true
---

# Plan progress

Show how far the code has come against the plan the user and you agreed on. The answer comes from the repo, not from memory: a step you remember finishing can be missing, broken, or since changed.

If the user named a step with the command, check only that one.

## Find the plan

Use the latest plan agreed in this conversation, along with the limits the user set, such as files not to touch or dependencies not to add. If the user points to a plan file, use that.

If the conversation was compacted and the plan has not been confirmed since, the summary may have it wrong. Say so in the first line and suggest `/where-are-we`, then check against the plan as you have it.

If there is no plan, say so and stop. Don't invent one from the code, because then everything would look on track.

## Check

Only look; don't fix anything or continue the task.

1. Run `git status` and `git log --oneline -10`, and read the diff of the work so far. `git diff` leaves out untracked files, so open those separately. Without git, open the files directly.
2. For each step, open the code that should fulfil it and confirm that it does what the step says.
3. Rerun the relevant tests when they are quick and have no outside effects. Otherwise, say they were not rerun.
4. Compare the changes with the user's limits, and look for changes that belong to no step.

## Report

Answer in the language the user is writing in, including the labels. Keep the plan's order and wording so the user recognizes it. Leave out sections that would be empty.

````
**Progress:** <✅ count>/<total> steps. <if you told the user something earlier that turned out wrong, correct it here>

- ✅ <step> (`path:line`, or the command that proves it)
- ⚠️ <step>: <what is wrong or missing> (`path:line`)
- ⬜ <step>

**Breaks a limit:** <which limit, and the change that breaks it>

**Outside the plan:** <changes that no step explains>

**Next:** <the one step to take now>
````

- ✅ means you saw it work or read the code that does it just now. Started but incomplete, failing, or impossible to check is ⚠️, with the reason.
- Code that works but ignores a decision, such as a limit of 100 when 60 was agreed, is ⚠️.
- A broken limit or an unexplained change may be the user's or a teammate's own edit. Report it and don't revert it.
- When one bug affects several steps, explain it on the step that causes it and just point there from the others.
- One line per step. The user will ask if they want the details.

Then stop and let the user decide what to do next.

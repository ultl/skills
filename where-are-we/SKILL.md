---
name: where-are-we
description: Restate the goal, decisions, limits, and plan the user and agent agreed on, recovered from the conversation, so the user can correct them before work continues. Use after the conversation was compacted, when returning to an old session, or when the agent seems to have forgotten what was agreed.
argument-hint: "[topic to focus on]"
disable-model-invocation: true
---

# Where are we

Tell the user what the two of you have agreed, so they can catch a wrong belief before it turns into wrong code. This is about the discussion only. How far the code has come is a separate question, answered by `/plan-progress`.

After compaction, you work from a summary. It can drop a limit the user set, keep a decision they later changed, or present your own idea as something they approved, and nothing about it feels wrong from the inside. So treat the summary as a list of claims to check, not as memory.

If the user named a topic with the command, cover only that topic.

## Recover

Only read; don't edit anything or continue the task.

1. If the conversation was compacted and the summary gives a path to the full transcript, pull out the user's messages instead of reading the whole file, which is mostly tool output:

   ```bash
   jq -r 'select(.type=="user" and (.isMeta|not) and (.isSidechain|not)) | .message.content
     | if type=="string" then . else (map(select(.type=="text").text)|join("\n")) end
     | select(length>0)' <transcript>
   ```

   Ignore entries the user didn't type, such as `<task-notification>` or command output. For a short reply such as "ok", look up your message just before it to see what the user was agreeing to.
2. Collect what the user asked for, chose, ruled out, and corrected. When they changed their mind, the latest message wins.
3. Separate what the user agreed to from what you only proposed. A proposal or next step they never answered is still open, and so is a claim in the summary that the transcript doesn't support.

If you can't reach the transcript, say in the first line that this comes from the summary alone.

## Report

Answer in the language the user is writing in, including the labels. Fit it on one screen, and leave out sections that would be empty, except Plan: if no plan was agreed, say so there instead of building one.

````
**Goal:** <what the user wants, one or two sentences>

**Decided:**
- <decision or limit> (<reason, if the user gave one>)

**Plan:**
1. <step>

**Summary was wrong about:**
- <claim> → <what the user actually said>

**Still open:** <proposals or questions the user has not answered>
````

- Be specific enough to correct: "60 requests per minute per token, changed from 100", not "rate limiting settings".
- Say nothing about whether a step is done, even if the summary does, because you haven't looked at the code here.
- If a planned step breaks one of the user's limits, take it out of the plan and explain under "Summary was wrong about".

Then stop and let the user confirm or correct you, and mention `/plan-progress` for checking the code. If they correct something, restate only that part.

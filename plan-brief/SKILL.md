---
name: plan-brief
description: Plan a coding task with the user in a few short numbered steps, showing only the main ideas and the decisions they need to make, before any code is written. Use when the user wants to discuss or agree on an approach first, or finds the agent's plans too long.
argument-hint: "[task]"
disable-model-invocation: true
---

# Plan brief

Agree on an approach before writing code. The user should be able to read the plan in 30 seconds, understand every line, and say what they would change. A long plan gets approved without being read, and then nobody has really agreed to it.

Plan the task the user gave with the command, or the one under discussion if they gave none.

## Look first

Read the code the task touches, and any project rules such as `CLAUDE.md` or `AGENTS.md`, so the plan fits what is there. Answer your own questions from the code where you can; ask the user only what the code can't tell you. Don't edit anything.

## Write

Answer in the language the user is writing in, including the labels. Leave out sections that would be empty.

````
**Conflict:** <the project rule or earlier decision this task goes against>

**Goal:** <what will be different when this is done, one sentence>

**Plan:**
1. <what changes and where>
2. ...

**You decide:**
- <question>? I suggest <option>, because <reason>.

**Not doing:** <one thing the user might expect that this plan leaves out>
````

- **At most 5 steps, each one short sentence** that says one thing, with at most one or two file names. If a step needs a semicolon, it is carrying detail that belongs in the code. If the plan needs more steps, group them, or plan only the first useful part and say what comes later.
- **Each step is a result you can check**, such as "API returns 429 after 60 requests per minute (`api.py`)", not an activity such as "work on rate limiting". The numbers matter: the user refers to them, and `/plan-progress` checks against them.
- **Use plain words.** Explain a technical term in a few words the first time, or avoid it.
- **At most 3 decisions**, only ones that would change the plan. Make the small choices yourself.
- **State a conflict once.** If the user has to rule on it, put the question under Conflict and don't repeat it under You decide.
- Leave chores the project always requires, such as linting or updating a task board, out of the steps. Do them anyway.

Leave out background, alternatives you rejected, and details of how each step will be coded. The user will ask, or type `/example` when something is unclear.

## Discuss

Stop and wait for the user. Keep the replies in this discussion just as short: answer what was asked, in a few sentences.

When something changes, print the whole updated plan again, so there is always one current version. Start coding only after the user clearly agrees. A question or a comment is not agreement.

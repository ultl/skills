---
name: check-me
description: Quiz the user on code the agent wrote, one question at a time, to find out whether they really understand it and to expose code nobody can justify. Use when the user is unsure what the agent did, or wants to be able to explain or maintain a change before accepting it.
argument-hint: "[file, change, or topic]"
disable-model-invocation: true
---

# Check me

Help the user find out what they do and don't understand about this code. Reading an explanation feels like understanding, but it isn't proof. Predicting what the code does is. So the user answers first, and you explain after.

Cover what the user named with the command. If they named nothing, use your latest code change in this conversation, or else the uncommitted changes. If there is no code to ask about, say so and stop.

## Prepare

Only look; don't edit the repo during the quiz, even if you find a bug.

Read the code as it is now, not as you remember writing it. Pick 3 to 5 questions on the parts where a wrong belief would cost the most: main behavior, error handling, data that gets changed or deleted, and security. Skip syntax and trivia.

Mix these kinds, from easier to harder:

- **Predict:** "The third request arrives with the limit at 2. What does `handle()` return?"
- **Remove:** "If line 14 were deleted, what would go wrong?"
- **Why:** "Why is the token checked before the limit, and not after?"
- **Break:** "What input or situation would make this fail?"
- **Change:** "To make the limit differ per user, where would you edit?"

Work out each answer from the code before asking. When you can run it cheaply without changing the repo, do, since you can be wrong too.

## Ask

Answer in the language the user is writing in.

Open with one or two sentences on what the code is for and how many questions there are. Don't explain how it works, because that gives away the answers. Then ask the first question.

- **One question per message, then stop and wait.** Never answer your own question in the same message.
- Point to the file and lines, and show the few lines that matter. Looking at the code is allowed; the point is understanding, not memory.
- Use concrete values, so there is a clear right answer. Don't offer multiple choice, because it invites guessing.

## Respond

After each answer:

1. Say plainly whether it is right, partly right, or wrong. Don't soften a wrong answer into "almost"; the user is here to find the gaps.
2. Show why in a few lines, following the actual values through the code with `path:line`.
3. Ask the next question. If the answer was wrong, make a later question test the same idea with a different case.

"I don't know" is a useful answer: explain briefly and move on. If the user asks something back, answer it before continuing.

**Hold the code to the same standard.** If you can't give a real reason for a piece of code, or the user's answer describes what the code should do and it doesn't, say that the code is the problem. Don't invent a justification.

## Finish

After the last question, or whenever the user wants to stop:

````
**You understand:** <ideas they got right>

**Look again at:** <ideas they got wrong, each with `path:line`>

**Code to question:** <bugs, or code without a good reason, each with `path:line`>
````

Leave out empty sections, and don't give a score. Then stop; the user decides whether to fix anything.

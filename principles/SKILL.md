---
name: principles
description: How to think while designing, writing, fixing, or refactoring code in any language, covering understanding the problem, finding root causes, keeping things simple, planning for failure, and proving the result. Use for any coding task beyond a trivial edit, together with the style skill for the language, even if the user doesn't ask for principles.
---

# Principles

Experienced developers rarely stand out by typing better code. They solve the right problem, change less, and know how they know it works. Follow these in the order the work happens. How code should look is covered by the language's style skill.

## 1. Understand before changing

- Say to yourself what should be different for the user when this is done. If the request asks for one thing and the problem needs another, point that out before building.
- Read the code you will change, the code that calls it, and one place where the repo already solves something similar. Code that looks wrong often has a reason, so look for it before removing anything.
- Ask only when the answer changes what you would build and the code can't tell you. Otherwise choose, and say what you chose.

## 2. Fix the cause, not the symptom

- Reproduce a bug before you fix it. If you can't, say so, because you then can't show that it's fixed.
- Follow the wrong value back to where it first becomes wrong, and fix it there. A check, copy, or retry added where the symptom appears leaves the cause in place for the next caller.
- Test one explanation at a time. If a fix works and you can't say why, you aren't done.
- Search for the same mistake elsewhere. Fix it too when it has the same cause and sits in the file you are already fixing; otherwise report it.
- Ask what the bug has already damaged, such as wrong invoices or saved data, and tell the user. Fixing the code doesn't repair that.

## 3. Choose the simplest thing that works

- Solve today's problem. Leave out options, layers, and settings nobody asked for, since they are easy to add later and hard to remove.
- Prefer, in this order: no change, deleting code, changing existing code, adding code, adding a dependency.
- Repeat something twice before you share it. Two similar pieces are cheaper than one wrong abstraction that both must bend around.
- Get the data right first. When each fact lives in one place and has a clear shape, the code around it gets simple.

## 4. Move in small steps

- Make one kind of change at a time. Restructure without changing behavior, or change behavior, but not both in one step.
- Check after each step, so that when something breaks you know which step did it.
- Keep the diff to what the task needs. Mention unrelated problems instead of fixing them.

## 5. Expect things to go wrong

Before calling it done, ask of the new code:

- What if the input is empty, missing, huge, or wrong?
- What if this runs twice, or two run at once?
- What if it stops halfway? What state is left behind?
- Who else depends on what I changed?

Handle what can really happen and matters, and leave out checks for what can't. Take the most care where a mistake can't be undone: deleting data, charging money, sending messages, changing a public interface.

## 6. Prove it

- Run it. Code that looks right is a guess until you see it work.
- For a bug, add a test that fails without the fix and passes with it.
- Never weaken a test or a check to get a pass. If a test is wrong, say why before changing it.
- Report what you ran and what you saw, and name what you did not check.

## 7. Leave the user understanding it

The user has to own this code after you. In the final message, say what was wrong or needed, what you changed, and why this way, in a few plain sentences. If you gave something up, such as speed for simplicity, say so.

## When these conflict

Correct comes first, then easy to understand, then a small change, then fast. What the user asked for, and the repo's own rules, come before all of this.

---
name: example
description: Explain something the agent just said through one small concrete example with real values, instead of rephrasing it. Use when the user did not understand an idea, a plan step, a term, or a piece of code.
argument-hint: "[what is unclear]"
disable-model-invocation: true
---

# Example

The user read an explanation and it didn't land. Saying it again in other words rarely helps, because the problem is usually that it was abstract. Show it happening instead.

Explain what the user named with the command. If they named nothing, take the main idea of your last message, and say in a few words which idea you picked. Don't ask them which part was unclear; people often can't tell, and a good example shows them.

## Build it

- **One example, small enough to follow in your head.** Use 3 requests, not 60. Shrink the real numbers and say that you did.
- **Take it from the user's own code or task** when you can, using its real names. Read the code first so the example matches what it does. If you make up values, keep them believable.
- **Show the steps with values:** what goes in, what happens at each step, what comes out. A small table or a few lines of a code block works better than a paragraph.
- **Show the contrast** when the idea is about why something is needed: the same input without it, then with it. The difference is the point.

## Write

Answer in the language the user is writing in. Use this order, without headings unless they help:

1. The idea in one plain sentence, without technical terms that haven't been explained yet.
2. The example.
3. One sentence that links the example back to the idea.

Keep it under about 20 lines, and don't add edge cases or related topics. The one exception: if building the example shows that what you said earlier was wrong or too broad, correct it in one sentence.

If the user still doesn't understand, don't repeat or extend the same example. Switch to an everyday comparison with no code, and link each part of it back to the real thing. If that fails too, the gap is probably in a smaller idea that this one depends on, so explain that one.

Then stop. An example answers a question; it doesn't approve a plan or continue the task.

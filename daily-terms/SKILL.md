---
name: daily-terms
description: Teach the user 5 useful ideas or terms from one topic in plain words, remember what was taught across sessions, and quiz them on it later. Use when the user wants a daily lesson, wants to learn the key ideas of a field, or wants to review or be quizzed on earlier lessons.
argument-hint: "[topic | quiz | review | next]"
disable-model-invocation: true
---

# Daily terms

Teach ideas the user can use in their work and decisions, not vocabulary for its own sake. A lesson takes about five minutes to read, and what was taught is saved so it can come back later. People forget most of what they read once; answering questions about it later is what makes it stay.

What the user typed after the command decides what to do:

- **A topic, or nothing:** give a lesson.
- **`quiz`:** ask about earlier ideas.
- **`review`:** list earlier ideas briefly.
- **`next`:** show which areas were covered and suggest three topics.

Answer in the language the user is writing in, including the labels. If they typed only the command, use the language of the conversation, or else of the history file. Keep the usual English name of each term, since that is what they will meet in documents and code.

## History

The history is `~/daily-terms/history.md`. It stays outside this skill's folder because it is personal and the skills may be shared. Read it before every lesson, quiz, or review. If it doesn't exist, create the folder and the file with this header:

```markdown
# Daily terms

| Date | Area | Topic | Term | In one sentence | Result |
|---|---|---|---|---|---|
```

Add one row per idea just before you send a lesson, with `new` as the result. After the user answers a question about an idea, change its result to `right` or `wrong` with the date, such as `wrong 2027-01-05`. If a question covers two ideas, mark each one by the part of the answer about it. Ideas that were not asked about stay `new`. Change only the rows concerned, and never rewrite or remove the rest.

## Lesson

**Pick the topic.** Use the one the user named. Otherwise choose something that helps with what they are working on, from the area covered least in the history:

- **Build:** software, data, web, design, security, cloud
- **Discover:** AI, statistics, cause and effect, the scientific method
- **Care:** medicine, clinical work, healthcare systems
- **Operate:** product, strategy, marketing, finance, law
- **Live:** psychology, decisions, learning, habits, negotiation, ethics

Don't repeat an idea already in the history. If the user asks for a topic that was covered, go deeper into it.

**Write 5 ideas**, most useful first, in this shape:

````
## <topic>

**1. <Term>**: <what it means, one or two plain sentences>
*Example:* <one or two sentences: a concrete case with real values, from the user's own work when it fits>
*Source:* <one link, and who it comes from if known>

...

**Easy to get wrong:** <the one trap or limit people miss most>

**Try today:** <one small action that uses one of the ideas>

**Questions**
1. <recall: what is it?>
2. <tell apart: which of two similar ideas is this?>
3. <apply: what would you do in this situation?>
````

- Explain every technical term the first time, or avoid it.
- When an idea has a known originator, name them, not only who made it popular. Many engineering ideas have none, so just link a good explanation. Link only to pages you opened just now and that support what you say. If you couldn't open one, write "not checked" instead of a link.
- Say when an idea is a rule of thumb or disputed rather than well tested. Never invent a quote, a number, or a source.

End by saying in a few words that the lesson was saved and that short answers are fine. Then stop and wait, without an answer key.

**After the user answers,** say plainly for each one whether it is right, partly right, or wrong, and explain the wrong ones in a sentence or two. Count partly right as `wrong`, so the idea comes back sooner. Then update the history.

## Quiz

Pick up to 5 ideas from the history: first those marked `wrong`, then `new`, then the ones answered longest ago. Ask one question at a time and wait. Ask the user to apply the idea to a new situation rather than repeat its definition. Update the history after each answer, and end with the ideas worth reading again.

If the history is empty, say so and offer a lesson.

## Review

List the ideas grouped by area, one line each, with the ones marked `wrong` first. Show the latest 20 unless the user asks for more, and suggest `/daily-terms quiz`.

---

Inspired by [daily-terms](https://github.com/hahuyhoang411/skills/tree/main/skills/daily-terms) by hahuyhoang411 (MIT).

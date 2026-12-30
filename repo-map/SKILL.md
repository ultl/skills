---
name: repo-map
description: Print a short annotated tree of a repository showing why each important file and folder exists. Use when entering an unfamiliar repo or when asked for its structure, layout, or a codebase overview.
argument-hint: "[path]"
disable-model-invocation: true
---

# Repo map

Give the reader a picture of this repo they can take in within a minute: what it is, where things live, and why each piece is there. Change nothing in the repo.

Map the path the user gave with the command, or the current repo if they gave none. For a subfolder, map only that folder and say in one line how it fits into the whole.

## Gather

1. List the files with `git ls-files --cached --others --exclude-standard`, which leaves out ignored files such as dependencies and build output. If this is not a git repo, use `find` and skip those folders yourself. In a big repo, count files per folder first instead of printing the full list.
2. Read the README, any architecture doc, the agent instructions (`CLAUDE.md`, `AGENTS.md`), and the manifest (`package.json`, `pyproject.toml`, `go.mod`, and so on). Skim long docs by their headings and tables; the map needs their outline, not every requirement.
3. Open the entry points. If the docs don't already explain the structure, follow the imports one level to see which folders do the work.
4. Before explaining any other file, look at enough of it to know its job. The top of the file, or a search for who imports it, is usually enough. For a folder you collapse into one line, sample two or three files. When a purpose is still unclear, `git log --follow --format='%s' -- <file>` often shows why the file was added.

Docs go stale, so when a doc and the code disagree, describe what the code does.

Never open files that hold secrets, such as `.env` or private keys. Their names are enough.

## Write

Answer in the language the user is writing in, including the labels in the template below. Keep paths and code names as they are. Use this shape:

````
**<name>**: <what it does and for whom, one sentence>
Stack: <language, framework, main services>

```
repo/
├── src/
│   ├── main.py        # starts the server; everything begins here
│   ├── routes/ (12)   # one file per API resource
│   └── db.py          # only place that talks to Postgres
├── migrations/ (31)   # schema history, applied in order on deploy
└── fly.toml           # deploy config for Fly.io
```

**Main flow:** request → `routes/` → `services/` → `db.py`

**Read first:** 1. `src/main.py` 2. ... 3. ...

**Worth noting:** <only if there is something>
````

- **Say why, not what.** The name already says what a file is. `config.py  # configuration` teaches nothing; `config.py  # reads env vars once so other modules don't` does. If you can only restate the name, look at the file again or drop the comment.
- **Keep the tree to 15 to 35 lines**, two or three levels deep. Collapse folders of similar files into one line with a count, such as `routes/ (12)`, counting every tracked file inside. Group routine files, such as lint configs, on one line. Leave out files that carry no meaning, such as `__init__.py` or an `index.ts` that only re-exports.
- **Order by importance** within a folder where it helps: entry points and core logic before tooling.
- **Keep comments under about 70 characters**, and line them up so they scan as a column.
- **Be careful with "only" and "never".** Search before claiming that a file is the only place something happens; this is the easiest claim to get wrong.
- **Mark guesses.** Put `(?)` after a reason you inferred from the name or location without confirming it. The reader will trust this map, so a confident wrong reason does more harm than an honest gap.
- **Main flow** is one line. Use a second line only if the repo has two separate flows, such as writing data and reading it.
- **Worth noting** is at most three things, each with its path. Put what would stop someone running the repo first, then what would lead them to break something when editing, such as generated files, then docs that contradict the code. Leave the section out if there are none.

Stop after the map. The user will ask about whatever part they want to go deeper on.

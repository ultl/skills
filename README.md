# Skills

Personal skills for [Claude Code](https://claude.com/claude-code). Each folder is one skill with one purpose.

## Skills

**You type these:**

| Command | Use it when |
|---|---|
| `/repo-map [path]` | You enter a repo and want an annotated tree of what is there and why |
| `/plan-brief <task>` | You want to agree on a short plan before any code is written |
| `/example [topic]` | You didn't understand something and want a concrete example |
| `/plan-progress [step]` | You want to see how far the code has come against the plan |
| `/where-are-we [topic]` | The conversation was compacted, or you returned to an old session |
| `/check-me [file or topic]` | You want to test whether you understand the code the agent wrote |
| `/daily-terms [topic, quiz, review, or next]` | You want a five-minute lesson, or a quiz on earlier ones. Progress is saved in `~/daily-terms/history.md` |

**Claude loads these by itself when it writes code:**

| Skill | What it does |
|---|---|
| `principles` | How to approach a coding task in any language |
| `python-style` | Python conventions, with ruff run on every change |
| `typescript-style` | TypeScript conventions, with ESLint and type checks run on every change |

`python-style` and `typescript-style` add ruff or ESLint to a project that has no linter. Review those changes before you commit them to a shared repo.

## Install

You need Claude Code, git, and macOS or Linux.

1. Clone the repo somewhere permanent. The installed skills link to this folder, so moving or deleting it breaks them.

   ```bash
   git clone https://github.com/ultl/skills.git ~/skills
   cd ~/skills
   ```

2. Link every skill into Claude Code's skills folder. A skill whose name is already taken there is skipped.

   ```bash
   mkdir -p ~/.claude/skills
   for dir in "$PWD"/*/; do
     name=$(basename "$dir")
     if [ -e ~/.claude/skills/"$name" ]; then
       echo "skipped $name: already exists"
     else
       ln -s "${dir%/}" ~/.claude/skills/"$name" && echo "installed $name"
     fi
   done
   ```

   To install only one skill:

   ```bash
   ln -s "$PWD/repo-map" ~/.claude/skills/repo-map
   ```

3. Start a new Claude Code session and type `/repo-map` to check that it works.

### Optional tools

- `jq`: `/where-are-we` uses it to find your earlier messages after a compaction.
- `python3`: `python-style` uses it to install ruff in `~/.cache/python-style` when the machine has neither ruff nor uv.

## Update

```bash
cd ~/skills && git pull
```

The links point to this folder, so installed skills update with it. Run the install loop again to add new skills.

## Uninstall

Remove the link, not the folder it points to:

```bash
rm ~/.claude/skills/repo-map
```

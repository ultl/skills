---
name: python-style
description: Write and edit Python the way this user wants it, with ruff set up and run on every change. Use whenever you create, edit, refactor, or review Python code (.py files, pyproject.toml lint settings), even if the user doesn't mention style or linting.
---

# Python style

Ruff checks what a tool can check. This file covers setting ruff up and the judgment it can't make for you. When the repo already does something differently and consistently, follow the repo.

## Ruff

Run it through `scripts/ruff.sh` in this skill's folder, from inside the repo. The script finds the version the repo pins and installs ruff privately if the machine has none, so a missing `ruff` or `uv` is never a reason to skip linting.

### Make sure the repo uses ruff

Look for ruff settings in `pyproject.toml`, `ruff.toml`, `.ruff.toml`, `.pre-commit-config.yaml`, and the CI files.

- **Ruff is configured:** use that setup unchanged. If CI passes a flag such as `--config ruff-strict.toml`, pass the same one, or your result won't match CI.
- **Another linter or formatter is configured** (flake8, black, pylint, isort): keep using it, and suggest moving to ruff once in your final message. Two formatters would undo each other's work.
- **Nothing is configured, and it is a project** (it has a `pyproject.toml`, a requirements file, or a package): set ruff up without asking.
  1. Add the settings below to `pyproject.toml`, or to a new `ruff.toml` without the `tool.ruff` prefix if there is no `pyproject.toml`.
  2. Add `ruff` where the repo lists its development tools. Use `uv add --dev ruff` or `poetry add --group dev ruff` when the repo uses that tool and it is installed. Otherwise edit the file by hand. If the repo lists no development tools yet, add `dev = ["ruff"]` under `[project.optional-dependencies]` in `pyproject.toml`, or a `requirements-dev.txt` if there is no `pyproject.toml`.
  3. Tell the user which files you changed for this.
- **A loose script outside any project:** just run ruff on it, and add no files.

```toml
[tool.ruff]
line-length = 100

[tool.ruff.lint]
# Defaults, plus import order (I), likely bugs (B), modern syntax (UP), and simplifications (SIM, C4)
select = ["E4", "E7", "E9", "F", "I", "B", "UP", "SIM", "C4"]
```

### Around each change

The goal is that your lines are clean and the diff shows only your work.

1. **Before editing an existing file**, run `ruff.sh check <file>` and `ruff.sh format --check <file>`, so you can tell old problems from yours afterwards.
2. **After editing:**
   - If the file is new, or was clean before, run `ruff.sh check --fix <file>`, then `ruff.sh format <file>`.
   - If it already had problems, don't use `--fix` or `format`, which would rewrite old code too. Read the output of `ruff.sh check <file>` and `ruff.sh format --diff <file>`, and fix by hand only what falls on your lines.
3. Run the tests that cover the change.

If older code has problems, give the count from `ruff.sh check --statistics`, name the most serious one, and let the user decide.

Silence a rule only when it is wrong for that line, with the rule's code and a reason: `# noqa: B008 - FastAPI reads this default`.

## What ruff can't check

**Structure**
- One function does one job. If you need "and" to describe it, split it. Don't split further just to make functions short, since a helper used once often hides more than it explains.
- Keep reading files, calling APIs, and querying databases apart from the calculations, so the calculations can be tested without them.
- Group values that travel together in a `dataclass` instead of a dict with agreed keys.
- Use the standard library before adding a dependency, and ask before adding one. Ruff is the exception.

**Names**
- Name things for what they mean, not their type: `orders_by_customer`, not `data_dict`.
- Don't repeat the module name: `audio.Core`, not `audio.AudioCore`.

**Types and data**
- Put type hints on every function you write. Use `list[str]` and `X | None` if the repo's Python version supports them.
- Use `pathlib.Path` for paths, and pass `encoding="utf-8"` when opening text files.
- Use `Decimal` or whole cents for money, not `float`.

**Errors**
- Catch the specific error you can handle, and let the others through. Returning `None` or an empty list on failure hides the problem from the caller.
- Say in the message which value was wrong: `ValueError(f"row 12: amount 'abc' is not a number")`.

**Comments and docstrings**
- Comment on why, not what. If a comment explains what the code does, try a better name first.
- Give public functions a one-line docstring that starts with a verb: `"""Return the total per customer."""`. Add more only when the behavior would surprise the caller.

**Tests**
- Use the test framework the repo already has.
- Test results, not internal calls. Name the test after the behavior: `test_rejects_negative_amount`.
- Cover the normal case, the edges, and the failure. Don't touch the real network or database.
- An unfinished test must fail or be skipped with a reason, never pass.

## Stay in scope

Apply these rules to the code you write or change. If you notice a problem elsewhere, mention it instead of fixing it.

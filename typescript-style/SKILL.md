---
name: typescript-style
description: Write and edit TypeScript the way this user wants it, with ESLint and the type checker set up and run on every change. Use whenever you create, edit, refactor, or review TypeScript or JavaScript code (.ts, .tsx, .js, .jsx, tsconfig.json, ESLint config), including React and Next.js, even if the user doesn't mention style or linting.
---

# TypeScript style

ESLint, the compiler, and the formatter check what tools can check. This file covers setting them up and the judgment they can't make for you. When the repo already does something differently and consistently, follow the repo.

## Tools

### Use what the repo has

Read the scripts in `package.json`, the ESLint and Prettier (or Biome) config, and the CI files. Run the repo's own versions through its package manager, which the lockfile tells you: `bun.lock` means bun, `pnpm-lock.yaml` pnpm, `yarn.lock` yarn, `package-lock.json` npm. Never add a second lockfile.

If `node` itself fails to start, that is a problem with the machine, not the repo. Tell the user, and if bun is installed, run the tools through it meanwhile: `bun --bun run <script>` for the repo's scripts, or `bun --bun node_modules/eslint/bin/eslint.js <files>` for single files. Without `--bun`, bun still starts the broken node. Never report lint or types as passing when the tool didn't run.

### Set up ESLint if the repo has no linter

If another linter such as Biome is configured, keep it. For a project (it has a `package.json`) with no linter, set ESLint up without asking:

1. Check that the repo's TypeScript version is inside the range that `typescript-eslint` supports: `curl -s https://registry.npmjs.org/typescript-eslint/latest | grep -o '"peerDependencies":{[^}]*}'`. `typescript-eslint` 8 refuses to run on TypeScript 7. If the version is outside the range, don't change the repo's TypeScript to fit: skip ESLint, rely on the type checker, and tell the user why.
2. Add `eslint`, `@eslint/js`, and `typescript-eslint` as development dependencies. For Next.js, add `eslint` and the `eslint-config-next` that matches the Next version, and follow Next's own config instead of the one below.
3. Create `eslint.config.mjs`, and add `"lint": "eslint ."` to the scripts.
4. Tell the user which files you changed for this.

```js
import js from "@eslint/js";
import { defineConfig, globalIgnores } from "eslint/config";
import tseslint from "typescript-eslint";

export default defineConfig([
  globalIgnores(["dist/**", "build/**", "coverage/**"]),
  {
    files: ["**/*.{ts,tsx,mts,cts}"],
    extends: [js.configs.recommended, tseslint.configs.recommendedTypeChecked],
    languageOptions: { parserOptions: { projectService: true } },
    rules: {
      eqeqeq: "error",
      curly: "error",
      "@typescript-eslint/switch-exhaustiveness-check": "error",
    },
  },
]);
```

These rules use type information, so every linted file must belong to a `tsconfig.json`. If tests or config files are left out of it, ESLint reports a parsing error for them.

If `strict` is off in `tsconfig.json`, don't turn it on as a side effect, because it can surface hundreds of errors. Suggest it. In a new project, turn it on.

### Around each change

The goal is that your lines are clean and the diff shows only your work.

1. **Before editing an existing file**, lint it (after setting ESLint up, if you had to), so you can tell old problems from yours afterwards.
2. **After editing:** if the file is new or was clean, run ESLint with `--fix` on it. If it already had problems, don't use `--fix`, and fix by hand only what falls on your lines.
3. **Format** with the repo's formatter if it has one, only files that are new or were already formatted. Don't add a formatter.
4. **Type-check the whole project** with its `typecheck` script or `tsc --noEmit`, since a change in one file can break another.
5. Run the tests that cover the change.

If older code has problems, give the count, name the most serious problem you saw, whether or not a tool caught it, and let the user decide.

Don't silence the tools to get a pass: no `any`, `as` casts, `!`, or `@ts-ignore` just to make an error go away. When a rule is truly wrong for a line, disable that one rule there, with a reason.

## What the tools can't check

**Types**
- Let TypeScript infer local variables. Write types on function parameters and on the return of exported functions.
- Use `unknown` for a value whose type you don't know yet, then narrow it.
- Use a union for a fixed set of values: `type Status = "open" | "done"`, not `string`.
- Make impossible states impossible to write: `{ status: "done"; result: R } | { status: "failed"; error: string }`, not one object with everything optional.
- Derive a type from the one that owns it, with `Pick`, `Omit`, or `z.infer`, so the two can't drift apart. When a derived type gets hard to read, write it out.
- In a `switch` over a union, list every case and leave out `default`, so adding a value makes the linter point at every place to update.

**Data from outside**
- Check anything from a request, URL, form, API response, file, `localStorage`, or environment variable where it enters, before using it. `as User` checks nothing at runtime. Use the validation library the repo already has, such as zod. If it has none, write a small type guard, and suggest a library only when there are many shapes to check.
- Checks in the browser are for the user's convenience. Repeat them on the server.

**Functions**
- One function does one job. Don't split it further just to make it short.
- Return early instead of nesting `if` blocks.
- With more than about three parameters, take one object. Avoid a bare Boolean argument: `save(true)` says nothing, so use two functions or a named option.
- Keep calculations free of network calls, storage, and the current time, so they can be tested alone.
- Return new objects and arrays instead of changing the ones passed in. In React, never change state or props in place.
- Use `map` and `filter` when they read clearly, and a `for...of` loop when the body is long, has several steps, or awaits.

**Errors and async**
- Throw `Error` objects whose message includes the value that was wrong. Pass the original as `cause` when wrapping one.
- Catch only where you can do something useful. An empty `catch` or a `console.log` hides the failure.
- `fetch` doesn't throw on a 404 or 500. Check `response.ok`.
- Run independent calls together with `Promise.all`, and dependent ones in order.

**Names and comments**
- Name things for what they mean: `isLegalDrinkingAge`, not `isOverEighteen`. Start Booleans with `is`, `has`, or `can`.
- Give a number or string with a meaning a name, such as `MAX_RETRIES`. Keep values that change between environments in the repo's config, not in the code.
- Comment on why, not what. Delete commented-out code.

**UI**
- Use the HTML element made for the job: `<a>` to navigate, `<button>` to act.

**Tests**
- Use the test framework the repo already has. Cover the normal case, the edges, and the failure, and test results rather than internal calls.

## Stay in scope

Apply these rules to the code you write or change. If you notice a problem elsewhere, mention it instead of fixing it. ESLint is the only dependency you may add without asking.

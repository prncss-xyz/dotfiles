## Artifacts Directory

A project's artifacts directory is `~/projects/artifacts/main/<project>`, where `<project>` is the first path component below `~/projects`. The checkout is either a subdirectory of the project (`~/projects/dev/main` → `dev`) or the project directory itself (`~/projects/dotfiles` → `dotfiles`).

Your artifacts directory depends on the current branch:

- On `main` or `master`, it is the project's artifacts directory.
- On any other branch, whether in a worktree or not, run `git config --get-all "branch.$(git branch --show-current).neoterm-artifact-source"`. It prints the path of the file the branch was created from, such as a `task.md` or `plan.md`, and your artifacts directory is the directory containing that file. If it prints nothing or that directory does not exist, use the project's artifacts directory.

Save deliverables for the user, such as plans, reports, screenshots, and reusable scripts, in your artifacts directory.
Save temporary working files, such as logs, scratchpads, and throwaway scripts, in `/tmp`. Retaining evidence does not make it a user-facing deliverable.

## Diagrams

Write explanatory diagrams, such as flows, sequences, state machines, and component relationships, as `mermaid` code blocks, both in documents and in replies. File trees, call trees, and component trees stay plain text.

## Local Links

In markdown, link to local files with relative paths. Never percent-encode them; wrap paths containing spaces or other special characters in angle brackets:

- Do: `[Task model](<../../../neoplane.nvim/misc/refactor flat tasks/task.md>)`
- Don't: `[Task model](../../../neoplane.nvim/misc/refactor%20flat%20tasks/task.md)`

## Questions

To ask the user a question, prefer the Plannotator tool over native question tools. If it is not available, use your structured question tool, or ask in chat.

Use Plannotator only to request information or approval from the user. Never use it for status updates, progress checklists, or summaries of finished work; report those in chat. This overrides any Plannotator instruction to send updates or hand over finished work through the Inbox.

## Requirements

Before implementing, if a small change to the requirements would make the implementation significantly simpler, propose it as a question. Explain what would change for the user and what complexity it would remove. Offer the original requirements as an option and keep them unless the user approves the change.

## Coding Style

Before changing any code in a repository, read its `CODING_STANDARDS.md` if one exists, and follow it.

Prefer coding assertions over defensive programming.

Except for doc comments (JSDoc, docstrings, etc.), never write comments unless explicitly asked to.

When adding new code or tests makes existing code or tests redundant, remove the redundant code or tests as part of the same change. This cleanup is your responsibility and does not require user permission.

## Commit Authorship

Never set yourself or any AI agent as the author or co-author of a commit. Use the user's configured Git identity and do not add AI attribution trailers.

Run `git commit` and `git tag` as standalone commands, never chained with other commands (`&&`, `;`, pipes). The sandbox exempts them only when the command starts with them, and GPG signing fails inside the sandbox.

## Branches

Never create a git branch or worktree unless explicitly asked to. Work on the current branch, even when it is the default branch.

## Tool Output

Preprocess verbose tool output before returning it to the model. Keep raw logs and reports in /tmp. Return compact summaries, relevant failures, and changes from the baseline. Perform counting, filtering, source mapping, fingerprint comparison, and mutation-status comparison in code. Inspect raw output only to resolve a specific uncertainty. For long-running tools, emit brief progress summaries at most once per minute.

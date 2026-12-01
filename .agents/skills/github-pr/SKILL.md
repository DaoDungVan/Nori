---
name: github-pr
description: Create and update pull requests for Nori with gh. Use after the git-commit skill, only when the repo owner asked for a PR.
---

# GitHub PR (gh)

Only with the owner's approval in chat. Branch and commits already follow `branch-and-document` and `git-commit`.

1. `git fetch origin` and confirm the branch contains the latest `main`.
2. Run `bun run verify`.
3. Map every acceptance criterion of the issue to code and a test.
4. Write the body to a temporary file following `.github/PULL_REQUEST_TEMPLATE.md`, with real command output.
5. `gh pr create --base main --head <branch> --title "<type>(<scope>): <description>" --body-file <file> --assignee "@me"`
6. Add labels that exist (`gh label list`): `enhancement` for feat, `bug` for fix, `documentation` for docs. Do not invent labels.

No AI attribution lines. Never merge. Report failing checks and wait before changing anything else.

---
name: verifying-monorepo-changes
description: Use before a commit or PR, or when local and CI disagree. The gate list is docs/ENGINEERING.md; this skill does not replace it and does not change CI.
---

# Verifying changes

```bash
bun run verify
```

Run the full command, not only the folder you edited: a shared contract change can break the API and the app.

While iterating: `bun run --cwd apps/api typecheck`, `bun test <file>`, and inside `apps/mobile` `flutter test <file>`.

- Report each gate as PASS, FAIL or UNVERIFIED with a reason.
- Never skip hooks with `--no-verify`.
- On Windows, do not pipe `flutter` output into `head`; write it to a file.
- If CI fails but local passes, compare Bun and Flutter versions before calling it flaky.
- `next build` may rewrite `apps/api/tsconfig.json`; review that diff before committing.

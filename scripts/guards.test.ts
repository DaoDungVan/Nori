import { afterAll, describe, expect, test } from 'bun:test'
import { mkdtempSync, rmSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join, resolve } from 'node:path'
import { decide } from '../.claude/hooks/guard.mjs'

const root = resolve(import.meta.dir, '..')
const shell = (command: string, branch = 'feat/x') =>
  decide({ tool: 'Bash', input: { command }, branch, root })
const edit = (file_path: string, branch: string) =>
  decide({ tool: 'Write', input: { file_path }, branch, root })

describe('Claude guard', () => {
  test('blocks edits inside the repo on main only', () => {
    expect(edit(join(root, 'README.md'), 'main')).toBeString()
    expect(edit(join(root, 'README.md'), 'feat/x')).toBeNull()
    expect(edit(join(tmpdir(), 'note.md'), 'main')).toBeNull()
  })

  test.each([
    'git commit --no-verify -m "x"',
    'git commit -n -m "x"',
    'LEFTHOOK=0 git commit -m "x"',
    'git config core.hooksPath /dev/null',
    'git push --force origin feat/x',
    'git push origin main',
    'git push origin HEAD:main',
    'git -C . push origin refs/heads/main',
    'git commit -m "x" -m "Co-Authored-By: Claude <a@b.c>"',
  ])('always blocks: %s', (command) => {
    expect(shell(command)).toBeString()
  })

  test.each([
    'git commit -m "fix: keep -n flag docs"',
    'git push -u origin feat/main-screen',
    'git push --force-with-lease origin feat/x',
    'git log main --oneline',
  ])('allows on a feature branch: %s', (command) => {
    expect(shell(command)).toBeNull()
  })

  test('blocks history writes on main', () => {
    expect(shell('git commit -m "x"', 'main')).toBeString()
    expect(shell('git -C . merge feat/x', 'main')).toBeString()
    expect(shell('git status', 'main')).toBeNull()
  })

  test('also covers PowerShell', () => {
    const input = { command: 'git push origin main' }
    expect(decide({ tool: 'PowerShell', input, branch: 'feat/x', root })).toBeString()
  })
})

describe('git hook scripts', () => {
  const temp = mkdtempSync(join(tmpdir(), 'nori-guard-'))
  afterAll(() => rmSync(temp, { recursive: true, force: true }))

  const run = (script: string, args: string[] = [], stdin = '', cwd = temp) =>
    Bun.spawnSync(['sh', join(root, 'scripts', script), ...args], {
      cwd,
      stdin: new TextEncoder().encode(stdin),
    }).exitCode

  const zero = '0'.repeat(40)
  const sha = 'a'.repeat(40)

  test('push: allows creating main and other branches, blocks updating main', () => {
    expect(run('guard-push.sh', [], `refs/heads/x ${sha} refs/heads/main ${zero}\n`)).toBe(0)
    expect(run('guard-push.sh', [], `refs/heads/x ${sha} refs/heads/x ${sha}\n`)).toBe(0)
    expect(run('guard-push.sh', [], `refs/heads/x ${sha} refs/heads/main ${sha}\n`)).toBe(1)
  })

  test('commit message: blocks AI attribution only', () => {
    const file = join(temp, 'msg.txt')
    writeFileSync(file, 'feat: x\n\nCo-Authored-By: Claude <noreply@example.com>\n')
    expect(run('guard-commit-msg.sh', [file])).toBe(1)
    writeFileSync(file, 'feat: x\n\nCo-Authored-By: A Person <person@example.com>\n')
    expect(run('guard-commit-msg.sh', [file])).toBe(0)
  })

  test('secrets: blocks env files and keys, allows the example', () => {
    const git = (...args: string[]) => Bun.spawnSync(['git', ...args], { cwd: temp })
    git('init', '-q')
    writeFileSync(join(temp, '.env.example'), 'A=\n')
    git('add', '.env.example')
    expect(run('guard-secrets.sh')).toBe(0)

    writeFileSync(join(temp, '.env'), 'A=1\n')
    git('add', '-f', '.env')
    expect(run('guard-secrets.sh')).toBe(1)
    git('rm', '-q', '--cached', '.env')

    // Assembled at runtime so that this file does not trip the guard itself.
    writeFileSync(join(temp, 'a.txt'), `${['-----BEGIN', 'PRIVATE KEY-----'].join(' ')}\n`)
    git('add', 'a.txt')
    expect(run('guard-secrets.sh')).toBe(1)
  })
})

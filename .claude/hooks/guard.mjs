// PreToolUse guard for Claude Code. An extra local layer only: git hooks
// (lefthook.yml), CI and GitHub branch protection bind every agent.
import { execFileSync } from 'node:child_process'
import { readFileSync } from 'node:fs'
import { isAbsolute, relative, resolve } from 'node:path'
import { pathToFileURL } from 'node:url'

const EDIT_TOOLS = new Set(['Edit', 'Write', 'NotebookEdit', 'MultiEdit'])
const SHELL_TOOLS = new Set(['Bash', 'PowerShell'])

// `git`, optionally followed by global options such as `-C <dir>` or `-c k=v`.
const GIT = String.raw`\bgit(?:\s+-[Cc]\s+(?:"[^"]*"|'[^']*'|\S+))*\s+`
const ARGS = String.raw`[^\n;&|]*`

const ALWAYS_BLOCKED = [
  [
    new RegExp(`${GIT}(?:commit|push|merge)${ARGS}\\s--no-verify\\b`),
    'Không dùng --no-verify để bỏ qua hook.',
  ],
  [
    new RegExp(`${GIT}commit(?:\\s+-[a-zA-Z]+)*\\s+-[a-zA-Z]*n[a-zA-Z]*(?=\\s|$)`),
    'Không dùng git commit -n.',
  ],
  [/\bLEFTHOOK(?:_EXCLUDE)?\s*=/, 'Không tắt lefthook.'],
  [new RegExp(`${GIT}config${ARGS}core\\.hooksPath`), 'Không đổi core.hooksPath.'],
  [new RegExp(`${GIT}push${ARGS}\\s(?:--force(?![-\\w])|-f(?=\\s|$))`), 'Không force push.'],
  [
    new RegExp(`${GIT}push${ARGS}(?:\\s|:|\\+)(?:refs/heads/)?main(?=\\s|$|["'])`),
    'Không push vào main. Mở PR từ nhánh riêng.',
  ],
]

const HISTORY_WRITE = new RegExp(`${GIT}(?:commit|merge|cherry-pick|revert|rebase|am)(?=\\s|$)`)
const PUBLISHES_TEXT = new RegExp(`${GIT}commit\\b|\\bgh\\s+pr\\s+(?:create|edit)\\b`)
const AI_ATTRIBUTION =
  /co-authored-by:[^\n]*(?:claude|anthropic|codex|openai|copilot|chatgpt|gemini|cursor|opencode)|generated with[^\n]*(?:claude|codex|copilot)/i

function isInside(root, path) {
  const rel = relative(root, resolve(root, path))
  return rel !== '' && !rel.startsWith('..') && !isAbsolute(rel)
}

/** Returns the reason for blocking a tool call, or null to allow it. */
export function decide({ tool, input = {}, branch, root }) {
  if (EDIT_TOOLS.has(tool)) {
    const path = input.file_path ?? input.notebook_path
    if (branch === 'main' && path && isInside(root, path)) {
      return 'Đang ở main: tạo nhánh trước (git switch -c <type>/<topic>).'
    }
    return null
  }
  if (!SHELL_TOOLS.has(tool)) return null

  const command = String(input.command ?? '')
  for (const [pattern, reason] of ALWAYS_BLOCKED) {
    if (pattern.test(command)) return reason
  }
  if (PUBLISHES_TEXT.test(command) && AI_ATTRIBUTION.test(command)) {
    return 'Không thêm dòng ghi nhận AI vào commit hoặc PR.'
  }
  if (branch === 'main' && HISTORY_WRITE.test(command)) {
    return 'Đang ở main: không chạy lệnh ghi lịch sử. Tạo nhánh trước.'
  }
  return null
}

function currentBranch(root) {
  try {
    return execFileSync('git', ['branch', '--show-current'], { cwd: root }).toString().trim()
  } catch {
    return ''
  }
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  const payload = JSON.parse(readFileSync(0, 'utf8') || '{}')
  const root = process.env.CLAUDE_PROJECT_DIR || process.cwd()
  const reason = decide({
    tool: payload.tool_name,
    input: payload.tool_input,
    branch: currentBranch(root),
    root,
  })
  if (reason) {
    console.error(reason)
    process.exit(2)
  }
}

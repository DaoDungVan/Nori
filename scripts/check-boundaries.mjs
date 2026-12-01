// Import direction between workspaces, plus the mechanical Dart rules from
// apps/mobile/AGENTS.md. Usage: bun scripts/check-boundaries.mjs
import { readdirSync, readFileSync } from 'node:fs'
import { join, posix, relative, resolve } from 'node:path'
import { pathToFileURL } from 'node:url'

const ALLOWED = {
  'apps/api': ['shared', 'db'],
  'apps/web': ['shared'],
  'packages/shared': [],
  'packages/db': [],
}
const SKIP = new Set(['node_modules', '.next', 'build', '.dart_tool', 'dist', 'drizzle', 'l10n'])
const IMPORT = /(?:\bfrom\s+|\bimport\s*\(\s*|\brequire\s*\(\s*|^\s*import\s+)['"]([^'"]+)['"]/gm
const DART_COLOR = /\bColor(?:\.from\w*)?\s*\(|\bColors\.(?!transparent\b)\w+/

/** `file` is repo-relative with forward slashes. Returns violation messages. */
export function checkSource(file, source) {
  if (file.endsWith('.dart')) return checkDart(file, source)

  const workspace = file.split('/').slice(0, 2).join('/')
  const allowed = ALLOWED[workspace]
  if (!allowed) return []

  const violations = []
  for (const [, specifier] of source.matchAll(IMPORT)) {
    const internal = specifier.match(/^@nori\/([^/]+)/)?.[1]
    if (internal && !allowed.includes(internal) && workspace.split('/')[1] !== internal) {
      violations.push(`${file}: ${workspace} must not import @nori/${internal}`)
    }
    if (specifier.startsWith('.')) {
      const target = posix.normalize(posix.join(posix.dirname(file), specifier))
      if (!target.startsWith(`${workspace}/`)) {
        violations.push(`${file}: relative import leaves ${workspace}: ${specifier}`)
      }
    }
  }
  return violations
}

function checkDart(file, source) {
  if (!file.startsWith('apps/mobile/lib/')) return []
  const code = source.replace(/\/\/.*$/gm, '')
  const violations = []
  if (code.includes('package:shared_preferences/') && !file.endsWith('_storage.dart')) {
    violations.push(`${file}: only *_storage.dart may import shared_preferences`)
  }
  if (!file.startsWith('apps/mobile/lib/theme/') && DART_COLOR.test(code)) {
    violations.push(`${file}: raw colour outside lib/theme/`)
  }
  return violations
}

function* walk(dir) {
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    if (SKIP.has(entry.name)) continue
    const path = join(dir, entry.name)
    if (entry.isDirectory()) yield* walk(path)
    else if (/\.(ts|tsx|js|jsx|mjs|cjs|dart)$/.test(entry.name)) yield path
  }
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  const root = resolve(import.meta.dirname, '..')
  const violations = []
  let count = 0
  for (const top of ['apps', 'packages']) {
    for (const path of walk(join(root, top))) {
      count += 1
      const file = relative(root, path).replaceAll('\\', '/')
      violations.push(...checkSource(file, readFileSync(path, 'utf8')))
    }
  }
  for (const violation of violations) console.error(violation)
  console.log(`boundary: ${count} files, ${violations.length} violations`)
  process.exit(violations.length === 0 ? 0 : 1)
}

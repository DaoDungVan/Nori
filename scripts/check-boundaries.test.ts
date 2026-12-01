import { describe, expect, test } from 'bun:test'
import { checkSource } from './check-boundaries.mjs'

describe('workspace imports', () => {
  test('api may use shared and db', () => {
    const source = "import { a } from '@nori/shared'\nimport { b } from '@nori/db'"
    expect(checkSource('apps/api/src/x.ts', source)).toEqual([])
  })

  test.each([
    ['apps/web/src/x.ts', "import { db } from '@nori/db'"],
    ['apps/api/src/x.ts', "import { x } from '@nori/web'"],
    ['packages/shared/src/x.ts', "const d = await import('@nori/db')"],
    ['apps/api/src/x.ts', "import { y } from '../../../packages/db/src'"],
  ])('rejects %s: %s', (file, source) => {
    expect(checkSource(file, source)).toHaveLength(1)
  })
})

describe('Dart rules', () => {
  const prefs = "import 'package:shared_preferences/shared_preferences.dart';"

  test('shared_preferences only in storage classes', () => {
    expect(checkSource('apps/mobile/lib/features/cart/cart_page.dart', prefs)).toHaveLength(1)
    expect(checkSource('apps/mobile/lib/features/cart/cart_storage.dart', prefs)).toEqual([])
  })

  test.each(['final c = Color(0xFF000000);', 'color: Colors.red,', 'Color.fromARGB(1, 2, 3, 4)'])(
    'rejects raw colour: %s',
    (source) => {
      expect(checkSource('apps/mobile/lib/app.dart', source)).toHaveLength(1)
    },
  )

  test('allows theme files, schemes and transparent', () => {
    expect(checkSource('apps/mobile/lib/theme/app_colors.dart', 'Color(0xFF000000)')).toEqual([])
    const source = 'ColorScheme.fromSeed(); Colors.transparent; Color? tint;'
    expect(checkSource('apps/mobile/lib/app.dart', source)).toEqual([])
  })
})

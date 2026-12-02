---
name: flutter-conventions
description: Nori conventions for apps/mobile — feature folders, storage classes, theme tokens, l10n, async safety and tests. Load before any Flutter work.
---

# Flutter conventions

Read `apps/mobile/AGENTS.md` first; it holds the hard rules. This file shows how to apply them.

## Feature folder

```
lib/features/favourites/
  models/exercise.dart
  storage/favourites_storage.dart
  widgets/favourite_button.dart
  favourites_page.dart
```

Create only the folders a feature needs.

## Storage class (course Lab 9)

```dart
class FavouritesStorage {
  static const _key = 'favourite_exercise_ids';

  Future<Set<int>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? []).map(int.parse).toSet();
  }

  Future<void> toggle(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = await load();
    if (!ids.remove(id)) ids.add(id);
    await prefs.setStringList(_key, ids.map((e) => '$e').toList());
  }
}
```

- One storage class per feature, keys as `static const`.
- Single values: `setString` or `setStringList`. Objects with two or more fields: `jsonEncode`.
- Handle missing or corrupt data; do not assume an ID still exists.

## Widgets

- Split a widget when `build` stops being readable; files stay under 200 lines.
- `const` constructors where possible. Dispose controllers.
- `if (!mounted) return;` after every `await` before `context` or `setState`.
- Screens that load data render loading, error (with retry), empty and content.

## Text and colour

Strings go to `lib/l10n/app_vi.arb`. Colours go to `lib/theme/app_colors.dart` and reach widgets through the theme. Check dark mode and large text.

## State

Use `setState` for local state. Add `provider` only when two screens must react to the same state (course chapter 10), in its own change.

## Tests

Storage: `SharedPreferences.setMockInitialValues({})`, then assert the saved value survives a new instance. Widgets: pump the screen and assert visible behaviour.

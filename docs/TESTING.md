# Testing

## Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed .
flutter analyze --no-fatal-infos
flutter test
```

On Linux install SQLite first: `sudo apt-get install libsqlite3-dev`

## Structure

| Folder | Covers |
| --- | --- |
| `test/model` | Database create, read, update, delete |
| `test/controller` | Dates, reminders, validation, status, conflicts, grades |
| `test/view` | Progress screen, week navigation |
| `test/integration` | Saving an event and reading it for its week |

Tests use an in-memory database and need no API key.

## Not covered yet

Chat screen, message input, confirmation card, AI agent and the full chat to planner flow are not in the repository yet.

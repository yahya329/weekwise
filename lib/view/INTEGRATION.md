# Weekwise Chat UI — Issue #4

## Quick start

Copy `lib/view/` from this delivery into the **real** Weekwise repository root.
No additional dependencies are required for the chat UI.

```powershell
flutter pub get
flutter analyze lib/view
flutter run -d chrome -t lib/view/chat_demo.dart
```

If Chrome is not configured in the local repository, generate only the web runner:
`flutter create --platforms=web .` (review generated files before committing).

**Do not overwrite `lib/main.dart`**: integration with the team navigation belongs to the project lead.

## Demo script

- Send `OS quiz next Monday at 11 PM` to see a proposal with Confirm / Cancel.
- Confirm. The card becomes read-only and a message explicitly states the event was NOT saved.
- Send `ML assignment tomorrow at 8 PM` and Cancel.
- Send `I have a quiz` to see a follow-up question for missing date/time.
- Send `simulate error` to trigger a visible error and a retry button.
- Resize Chrome to a phone-sized viewport to check the responsive layout.
- Press Enter to send. Empty messages cannot be sent. Sending is disabled while waiting.

## Contracts for AI team

`chat_models.dart` is the UI-only integration boundary.

`ChatGateway.sendMessage(String)` must return a `ChatReply` with final text and an optional `AcademicAction` preview.
`ChatGateway.confirmAction(AcademicAction)` is invoked **only** from Confirm.
`ChatGateway.cancelAction(AcademicAction)` is invoked from Cancel.

Build a concrete `ChatGateway` adapter in the agreed controller layer and inject it:

```dart
ChatScreen(gateway: realAgentAdapter)
```

For an action that modifies data, the adapter must validate the details and call the existing controller/service/repository integration **after** the user confirms. AI output is untrusted: do not write to the DB before confirmation. Cancellation must not mutate data.

## Ownership / scope

- UI files are fully self-contained under `lib/view`.
- No edits to the existing team-owned `main.dart`, `controller/`, `model/`, or `view/` root folders.
- The mock backend simulates results and does **not** call Gemini, SQLite, or notifications.
- No API key is used or required.
- `package:flutter/material.dart` is used for compatibility with the existing running project. Flutter 3.50 may emit a deprecation **info**. Coordinate any app-wide migration with the project lead.

## Notes for reviewers

The UI has responsive wide/narrow layouts, independent message bubbles, message input with validation, spinner dots, safe confirmation flow, error and retry states, and a testable gateway interface.
All suggested demo messages are deliberately simplistic and should not be mistaken for real NLP; the production agent must handle ambiguous dates and timezones.

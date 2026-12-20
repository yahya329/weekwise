/// UI contract shared by the Chat screen and the eventual AI-agent adapter.
/// This file intentionally has no database or Gemini dependency.
enum ChatRole { user, assistant }

enum ActionStatus { pending, confirmed, cancelled }

class AcademicAction {
  final String id;
  final String title;
  final String course;
  final String type;
  final String date;
  final String time;
  final ActionStatus status;

  const AcademicAction({
    required this.id,
    required this.title,
    required this.course,
    required this.type,
    required this.date,
    required this.time,
    this.status = ActionStatus.pending,
  });

  AcademicAction withStatus(ActionStatus next) => AcademicAction(
        id: id,
        title: title,
        course: course,
        type: type,
        date: date,
        time: time,
        status: next,
      );
}

class ChatMessage {
  final String id;
  final String text;
  final ChatRole role;
  final DateTime sentAt;
  final AcademicAction? proposedAction;
  final bool isError;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.role,
    required this.sentAt,
    this.proposedAction,
    this.isError = false,
  });

  ChatMessage withAction(AcademicAction next) => ChatMessage(
        id: id,
        text: text,
        role: role,
        sentAt: sentAt,
        proposedAction: next,
        isError: isError,
      );
}

class ChatReply {
  final String message;
  final AcademicAction? action;

  const ChatReply({required this.message, this.action});
}

/// Implement this interface with an adapter owned by the AI team.
/// Call [confirmAction] only after the user clicks Confirm.
abstract class ChatGateway {
  Future<ChatReply> sendMessage(String message);
  Future<String> confirmAction(AcademicAction action);
  Future<String> cancelAction(AcademicAction action);
}

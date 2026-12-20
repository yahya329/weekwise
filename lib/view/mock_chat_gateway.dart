import 'chat_models.dart';

/// Demo-only backend. It does not contact Gemini or persist events.
/// Supported demo messages: "OS quiz next Monday at 11 PM",
/// "ML assignment tomorrow at 8 PM", and "simulate error".
class MockChatGateway implements ChatGateway {
  @override
  Future<ChatReply> sendMessage(String message) async {
    await Future<void>.delayed(const Duration(milliseconds: 950));
    final input = message.toLowerCase();
    if (input.contains('simulate error')) {
      throw StateError('Mock connection failure');
    }
    final type = _eventType(input);
    if (type == null) {
      return const ChatReply(
        message: 'I can help you plan quizzes, exams, lectures and deadlines. '
            'Try: “OS quiz next Monday at 11 PM”.',
      );
    }
    final day = _resolveDay(input);
    final time = _resolveTime(input);
    if (day == null || time == null) {
      return ChatReply(
        message: 'Got it — a $type! What exact date and time should I use? '
            'Please send the complete request, for example: '
            '“OS quiz next Monday at 11 PM”.',
      );
    }
    final course =
        input.contains('operating systems') || RegExp(r'\bos\b').hasMatch(input)
            ? 'Operating Systems'
            : input.contains('mobile')
                ? 'Mobile Computing'
                : input.contains('machine learning') ||
                        RegExp(r'\bml\b').hasMatch(input)
                    ? 'Machine Learning'
                    : 'General';
    final action = AcademicAction(
      id: 'preview-${DateTime.now().microsecondsSinceEpoch}',
      title: '$course $type',
      course: course,
      type: type,
      date: _dateLabel(day),
      time: time,
    );
    return ChatReply(
      message: 'I prepared a $type for $course. Review the details below '
          'before confirming.',
      action: action,
    );
  }

  @override
  Future<String> confirmAction(AcademicAction action) async {
    await Future<void>.delayed(const Duration(milliseconds: 650));
    return 'Confirmed in demo mode. “${action.title}” was NOT saved '
        'to a database. The real AI Agent will handle this action after integration.';
  }

  @override
  Future<String> cancelAction(AcademicAction action) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return 'No changes made. I cancelled the proposed event.';
  }

  String? _eventType(String input) {
    if (input.contains('quiz')) return 'Quiz';
    if (input.contains('exam') || input.contains('midterm')) return 'Exam';
    if (input.contains('assignment')) return 'Assignment';
    if (input.contains('project')) return 'Project';
    if (input.contains('lecture') || input.contains('class')) return 'Lecture';
    return null;
  }

  DateTime? _resolveDay(String input) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (input.contains('tomorrow')) return today.add(const Duration(days: 1));
    if (RegExp(r'\btoday\b').hasMatch(input)) return today;
    const days = <String, int>{
      'monday': DateTime.monday,
      'tuesday': DateTime.tuesday,
      'wednesday': DateTime.wednesday,
      'thursday': DateTime.thursday,
      'friday': DateTime.friday,
      'saturday': DateTime.saturday,
      'sunday': DateTime.sunday,
    };
    for (final entry in days.entries) {
      if (input.contains('next ${entry.key}')) {
        var offset = (entry.value - today.weekday + 7) % 7;
        if (offset == 0) offset = 7;
        return today.add(Duration(days: offset));
      }
    }
    return null;
  }

  String? _resolveTime(String input) {
    final match =
        RegExp(r'\b(\d{1,2})(?::(\d{2}))?\s*(am|pm)\b').firstMatch(input);
    if (match == null) return null;
    final hour = int.tryParse(match.group(1)!);
    final minute = int.tryParse(match.group(2) ?? '0');
    if (hour == null ||
        minute == null ||
        hour < 1 ||
        hour > 12 ||
        minute > 59) {
      return null;
    }
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} ${match.group(3)!.toUpperCase()}';
  }

  String _dateLabel(DateTime d) {
    const week = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${week[d.weekday - 1]}, ${d.day} ${months[d.month - 1]} ${d.year}';
  }
}

import '../services/models.dart';
import '../services/date_resolver.dart';
import '../services/conflict_checker.dart';
import '../services/event_validator.dart';

enum AgentToolName { createEvent, updateEvent, deleteEvent, listEvents }

enum AgentProposalStatus { pending, confirmed, cancelled }

class AgentToolCall {
  final AgentToolName tool;
  final Map<String, dynamic> arguments;

  const AgentToolCall({required this.tool, required this.arguments});
}

class AgentProposal {
  final AgentToolCall toolCall;
  final String summary;
  final AgentProposalStatus status;

  const AgentProposal({
    required this.toolCall,
    required this.summary,
    this.status = AgentProposalStatus.pending,
  });

  AgentProposal withStatus(AgentProposalStatus next) => AgentProposal(
        toolCall: toolCall,
        summary: summary,
        status: next,
      );
}

class AgentResult {
  final String message;
  final AgentProposal? proposal;

  const AgentResult({required this.message, this.proposal});
}

class AcademicAgent {
  AgentProposal parseCreateEventRequest(String message) {
    final input = message.trim().toLowerCase();
    final eventType = _parseEventType(input);
    if (eventType == null) {
      throw const FormatException(
          'The message does not describe a supported event.');
    }

    final date = _parseDay(input);
    final time = _parseTime(input);
    if (date == null || time == null) {
      throw const FormatException('Please provide a clear date and time.');
    }

    final course = _parseCourse(input);
    final title = _buildTitle(course, eventType);
    final dateTime = DateResolver.resolveDateTime(
      '${date.toIso8601String().substring(0, 10)}T$time:00',
    );

    final toolCall = AgentToolCall(
      tool: AgentToolName.createEvent,
      arguments: {
        'title': title,
        'courseId': course,
        'eventType': eventType.name,
        'dateTime': dateTime,
      },
    );

    return AgentProposal(
      toolCall: toolCall,
      summary: '$title on ${dateTime.toLocal()}',
    );
  }

  AgentResult validateProposal(
    AgentProposal proposal,
    List<AcademicEvent> existingEvents,
  ) {
    if (proposal.status != AgentProposalStatus.pending) {
      return AgentResult(
        message: 'This proposal has already been ${proposal.status.name}.',
        proposal: proposal,
      );
    }

    final arguments = proposal.toolCall.arguments;
    final eventType = _parseEventTypeFromName(arguments['eventType'] as String);
    final dateTime = arguments['dateTime'] as DateTime;
    final event = AcademicEvent(
      id: 'agent-${DateTime.now().microsecondsSinceEpoch}',
      title: arguments['title'] as String,
      type: eventType,
      courseId: arguments['courseId'] as String,
      startTime: dateTime,
      endTime: eventType == EventType.lecture ||
              eventType == EventType.exam ||
              eventType == EventType.quiz
          ? dateTime.add(const Duration(hours: 1))
          : null,
      deadline:
          eventType == EventType.assignment || eventType == EventType.project
              ? dateTime
              : null,
    );

    final errors = EventValidator.validateEvent(event);
    if (errors.isNotEmpty) {
      return AgentResult(message: 'Validation failed: ${errors.join(', ')}');
    }

    final conflicts = ConflictChecker.checkConflicts(event, existingEvents);
    if (conflicts.isNotEmpty) {
      return AgentResult(message: conflicts.join('\n'));
    }

    return AgentResult(
      message: 'Validated. Please confirm before saving.',
      proposal: proposal,
    );
  }

  AgentProposal confirm(AgentProposal proposal) =>
      proposal.withStatus(AgentProposalStatus.confirmed);

  AgentProposal cancel(AgentProposal proposal) =>
      proposal.withStatus(AgentProposalStatus.cancelled);

  EventType? _parseEventType(String input) {
    if (input.contains('assignment')) return EventType.assignment;
    if (input.contains('project')) return EventType.project;
    if (input.contains('lecture') || input.contains('class')) {
      return EventType.lecture;
    }
    if (input.contains('exam') || input.contains('midterm')) {
      return EventType.exam;
    }
    if (input.contains('quiz')) return EventType.quiz;
    return null;
  }

  EventType _parseEventTypeFromName(String name) {
    return EventType.values.firstWhere(
      (value) => value.name == name,
      orElse: () => throw const FormatException('Unsupported event type.'),
    );
  }

  DateTime? _parseDay(String input) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (input.contains('tomorrow')) {
      return today.add(const Duration(days: 1));
    }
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
      if (input.contains('next ${entry.key}') || input.contains(entry.key)) {
        var offset = (entry.value - today.weekday + 7) % 7;
        if (input.contains('next ${entry.key}') && offset == 0) offset = 7;
        return today.add(Duration(days: offset));
      }
    }
    return null;
  }

  String? _parseTime(String input) {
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

    var resolvedHour = hour % 12;
    if (match.group(3) == 'pm') resolvedHour += 12;
    return '${resolvedHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  String _parseCourse(String input) {
    if (input.contains('operating systems') ||
        RegExp(r'\bos\b').hasMatch(input)) {
      return 'Operating Systems';
    }
    if (input.contains('mobile')) return 'Mobile Computing';
    if (input.contains('machine learning') ||
        RegExp(r'\bml\b').hasMatch(input)) {
      return 'Machine Learning';
    }
    return 'General';
  }

  String _buildTitle(String course, EventType type) {
    final label = type.name[0].toUpperCase() + type.name.substring(1);
    return '$course $label';
  }
}

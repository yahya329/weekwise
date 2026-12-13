import 'package:flutter/material.dart';
import '../../controller/notifications/notification_scheduler.dart';
import '../widgets/planner_mock_data.dart';

// shashet tafaseel el event w el ta3deel 3aleih aw taghyeer 7alto
class EventDetailScreen extends StatefulWidget {
  final AcademicEvent event;
  final ValueChanged<AcademicEvent> onEventUpdated;
  final ValueChanged<String> onEventDeleted;

  // callback ekhtiyary 3ashan member 3 yeb3at mawa3eed el reminder el gdeda lama el event yetghayar
  final List<DateTime> Function(AcademicEvent updatedEvent)? onGetReminderTimes;

  const EventDetailScreen({
    super.key,
    required this.event,
    required this.onEventUpdated,
    required this.onEventDeleted,
    this.onGetReminderTimes,
  });

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late TextEditingController _titleController;
  late TextEditingController _locationController;
  late TextEditingController _notesController;
  late DateTime _selectedDateTime;
  late EventStatus _selectedStatus;
  late EventType _selectedType;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.event.title);
    _locationController = TextEditingController(text: widget.event.location ?? '');
    _notesController = TextEditingController(text: widget.event.notes ?? '');
    _selectedDateTime = widget.event.dateTime;
    _selectedStatus = widget.event.status;
    _selectedType = widget.event.type;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  // ekhtyar tareekh w wa2t gedeed lel event
  Future<void> _pickDateTime() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );
    if (pickedTime == null) return;

    setState(() {
      _selectedDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  // 7efz el ta3deelat w ta7deeth el notifications
  Future<void> _saveChanges() async {
    final trimmedTitle = _titleController.text.trim();
    if (trimmedTitle.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Event title cannot be empty')),
      );
      return;
    }

    final updated = widget.event.copyWith(
      title: trimmedTitle,
      type: _selectedType,
      dateTime: _selectedDateTime,
      location: _locationController.text.trim().isEmpty
          ? null
          : _locationController.text.trim(),
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      status: _selectedStatus,
    );

    // law el event khelis aw fat benelghy el notifications beta3to, gheir keda ben3mel reschedule
    if (updated.status == EventStatus.completed ||
        updated.status == EventStatus.missed) {
      await NotificationScheduler.instance.cancelEventReminders(
        eventId: updated.id,
      );
    } else if (widget.onGetReminderTimes != null) {
      final newTimes = widget.onGetReminderTimes!(updated);
      await NotificationScheduler.instance.rescheduleEventReminders(
        eventId: updated.id,
        updatedTitle: updated.title,
        courseName: updated.courseName,
        updatedReminderTimes: newTimes,
      );
    }

    widget.onEventUpdated(updated);
    if (!mounted) return;
    setState(() => _isEditing = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Event updated successfully')),
    );
  }

  // taghyeer 7alet el event bsor3a (completed aw missed)
  Future<void> _markStatus(EventStatus newStatus) async {
    setState(() => _selectedStatus = newStatus);
    await _saveChanges();
  }

  // mas7 el event w elgha2 kol el reminders beta3to
  Future<void> _deleteEvent() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Event'),
        content: const Text('Are you sure you want to delete this event?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await NotificationScheduler.instance.cancelEventReminders(
      eventId: widget.event.id,
    );
    widget.onEventDeleted(widget.event.id);
    if (mounted) Navigator.pop(context);
  }

  String _formatDateTime(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '${dt.day}/${dt.month}/${dt.year} at $hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Event' : 'Event Details'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.close : Icons.edit_outlined),
            tooltip: _isEditing ? 'Cancel Edit' : 'Edit Event',
            onPressed: () => setState(() => _isEditing = !_isEditing),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            tooltip: 'Delete Event',
            onPressed: _deleteEvent,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // esm el madda
          Text(
            widget.event.courseName,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // title el event
          if (_isEditing)
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Event Title',
                border: OutlineInputBorder(),
              ),
            )
          else
            Text(
              _titleController.text,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

          const SizedBox(height: 16),

          // no3 el event
          if (_isEditing)
            DropdownButtonFormField<EventType>(
              value: _selectedType,
              decoration: const InputDecoration(
                labelText: 'Event Type',
                border: OutlineInputBorder(),
              ),
              items: EventType.values
                  .map((t) => DropdownMenuItem(
                        value: t,
                        child: Text(t.name.toUpperCase()),
                      ))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedType = val);
              },
            )
          else
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.category_outlined),
              title: const Text('Type'),
              subtitle: Text(_selectedType.name.toUpperCase()),
            ),

          // el tareekh w el wa2t
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_today_outlined),
            title: const Text('Date & Time'),
            subtitle: Text(_formatDateTime(_selectedDateTime)),
            trailing: _isEditing
                ? TextButton(
                    onPressed: _pickDateTime,
                    child: const Text('Change'),
                  )
                : null,
          ),

          // el makan
          if (_isEditing) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location / Link',
                border: OutlineInputBorder(),
              ),
            ),
          ] else if (_locationController.text.isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('Location'),
              subtitle: Text(_locationController.text),
            ),

          // el notes
          if (_isEditing) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
              ),
            ),
          ] else if (_notesController.text.isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.notes_outlined),
              title: const Text('Notes'),
              subtitle: Text(_notesController.text),
            ),

          const Divider(height: 32),

          // 7alet el event w azrar el ta7deeth el saree3
          Text(
            'Status: ${_selectedStatus.name.toUpperCase()}',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          if (_isEditing)
            FilledButton.icon(
              onPressed: _saveChanges,
              icon: const Icon(Icons.save),
              label: const Text('Save Changes'),
            )
          else
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _selectedStatus == EventStatus.completed
                        ? null
                        : () => _markStatus(EventStatus.completed),
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Mark Completed'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _selectedStatus == EventStatus.missed
                        ? null
                        : () => _markStatus(EventStatus.missed),
                    icon: const Icon(Icons.cancel_outlined, color: Colors.red),
                    label: const Text(
                      'Mark Missed',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
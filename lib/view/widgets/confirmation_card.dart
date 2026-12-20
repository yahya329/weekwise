import 'package:flutter/material.dart';
import '../chat_models.dart';

class ConfirmationCard extends StatelessWidget {
  final AcademicAction action;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;
  final bool isBusy;

  const ConfirmationCard({
    super.key,
    required this.action,
    required this.onConfirm,
    required this.onCancel,
    this.isBusy = false,
  });

  @override
  Widget build(BuildContext context) {
    final pending = action.status == ActionStatus.pending;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        key: Key('confirmation_${action.id}'),
        constraints: const BoxConstraints(maxWidth: 510),
        margin: const EdgeInsets.fromLTRB(41, 5, 0, 15),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF172A34),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFF376A71)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(Icons.event_available_rounded,
                    color: Color(0xFF79E0C2), size: 23),
                const SizedBox(width: 9),
                const Expanded(
                  child: Text('Proposed academic event',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 14)),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: const Color(0xFF264448),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Text('PREVIEW',
                        style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 0.9,
                            color: Color(0xFF99EAD4),
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(action.title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            _Detail(icon: Icons.menu_book_outlined, value: action.course),
            const SizedBox(height: 8),
            _Detail(icon: Icons.category_outlined, value: action.type),
            const SizedBox(height: 8),
            _Detail(icon: Icons.calendar_month_outlined, value: action.date),
            const SizedBox(height: 8),
            _Detail(icon: Icons.schedule_rounded, value: action.time),
            const SizedBox(height: 17),
            if (pending)
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      key: const Key('confirm_event_button'),
                      onPressed: isBusy ? null : onConfirm,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF65D5B0),
                        foregroundColor: const Color(0xFF092A26),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: isBusy
                          ? const SizedBox.square(
                              dimension: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check_rounded, size: 18),
                      label: const Text('Confirm'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('cancel_event_button'),
                      onPressed: isBusy ? null : onCancel,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFC9D5E8),
                        side: const BorderSide(color: Color(0xFF536878)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.close_rounded, size: 18),
                      label: const Text('Cancel'),
                    ),
                  ),
                ],
              )
            else
              Row(
                children: [
                  Icon(
                    action.status == ActionStatus.confirmed
                        ? Icons.check_circle_outline
                        : Icons.cancel_outlined,
                    color: const Color(0xFF9DE6D0),
                    size: 17,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    action.status == ActionStatus.confirmed
                        ? 'Confirmed (demo only)'
                        : 'Cancelled',
                    style: const TextStyle(color: Color(0xFFBEE7DC)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  final IconData icon;
  final String value;

  const _Detail({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, size: 17, color: const Color(0xFF92B9BA)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    color: Color(0xFFD2E3E6), fontSize: 13)),
          ),
        ],
      );
}

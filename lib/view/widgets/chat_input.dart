import 'package:flutter/material.dart';

class ChatInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final bool isBusy;

  const ChatInput({
    super.key,
    required this.controller,
    required this.onSend,
    required this.isBusy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 9),
      decoration: const BoxDecoration(
        color: Color(0xFF10192B),
        border: Border(top: BorderSide(color: Color(0xFF283650))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF1A263D),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF354460)),
            ),
            child: Row(
              children: [
                const Icon(Icons.edit_note_rounded,
                    color: Color(0xFF8B9AB5), size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    key: const Key('chat_input_field'),
                    controller: controller,
                    enabled: !isBusy,
                    minLines: 1,
                    maxLines: 4,
                    maxLength: 600,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) {
                      if (!isBusy) onSend();
                    },
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: const InputDecoration(
                      hintText: 'Ask about quizzes, assignments, deadlines…',
                      hintStyle: TextStyle(color: Color(0xFF8491AA)),
                      border: InputBorder.none,
                      counterText: '',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller,
                  builder: (context, value, _) {
                    final enabled = !isBusy && value.text.trim().isNotEmpty;
                    return Tooltip(
                      message: 'Send message',
                      child: IconButton.filled(
                        key: const Key('chat_send_button'),
                        onPressed: enabled ? onSend : null,
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF5B6CF0),
                          disabledBackgroundColor: const Color(0xFF313B53),
                          foregroundColor: Colors.white,
                          disabledForegroundColor: const Color(0xFF76829A),
                        ),
                        icon: const Icon(Icons.arrow_upward_rounded),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Weekwise AI · Demo mode · No changes are saved',
            style: TextStyle(fontSize: 10, color: Color(0xFF8995AC)),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../chat_models.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final fromUser = message.role == ChatRole.user;
    final time = TimeOfDay.fromDateTime(message.sentAt).format(context);
    final bubbleColor = fromUser
        ? const Color(0xFF4556D7)
        : message.isError
            ? const Color(0xFF3B2533)
            : const Color(0xFF1D2840);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        mainAxisAlignment:
            fromUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!fromUser) ...[
            const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF263E43),
              child: Icon(Icons.auto_awesome_rounded,
                  size: 16, color: Color(0xFF7CE0C1)),
            ),
            const SizedBox(width: 9),
          ],
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 510),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: bubbleColor,
                  border: Border.all(
                    color: fromUser
                        ? const Color(0xFF6C7CF0)
                        : message.isError
                            ? const Color(0xFF9C536D)
                            : const Color(0xFF334360),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(18),
                    topRight: const Radius.circular(18),
                    bottomLeft: Radius.circular(fromUser ? 18 : 5),
                    bottomRight: Radius.circular(fromUser ? 5 : 18),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(15, 12, 15, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SelectableText(
                        message.text,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFFF4F6FE),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          time,
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.white.withValues(alpha: 0.58),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (fromUser) const SizedBox(width: 9),
        ],
      ),
    );
  }
}
